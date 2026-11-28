#!/usr/bin/env node
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const at = p => path.join(root, p);
const failures=[];
const warnings=[];
function check(condition, message){if(!condition)failures.push(message);}
function csvParse(raw) {
  const rows=[]; let row=[], cell='', quoted=false;
  for(let i=0;i<raw.length;i++){
    const c=raw[i];
    if(c==='"') {if(quoted && raw[i+1]==='"'){cell+='"';i++;}else quoted=!quoted;}
    else if(c===',' && !quoted){row.push(cell);cell='';}
    else if((c==='\r'||c==='\n') && !quoted){
      if(c==='\r'&&raw[i+1]==='\n')i++;
      row.push(cell);cell='';if(row.some(Boolean))rows.push(row);row=[];
    } else cell+=c;
  }
  if(quoted)throw Error('Unterminated CSV quoted cell');
  if(cell||row.length){row.push(cell);rows.push(row);}
  const headers=rows.shift();
  return rows.map((cells,i)=>{
    if(cells.length!==headers.length)throw Error(`Row ${i+2}: ${cells.length} columns instead of ${headers.length}`);
    return Object.fromEntries(headers.map((k,j)=>[k,cells[j]]));
  });
}
const csv=csvParse(fs.readFileSync(at('docs/manual-retest/execution-log.csv'),'utf8').replace(/^\uFEFF/,''));
check(csv.length===15,`Need 15 retest rows, found ${csv.length}`);
const seen=new Set();
let pass=0;
for(const row of csv){
 const id=row.ID;
 check(/^TC-MAN-(0[1-9]|1[0-5])$/.test(id),`Unexpected test ID: ${id}`);
 check(!seen.has(id),`Duplicate test ID: ${id}`); seen.add(id);
 const date=row['Execution date (YYYY-MM-DD)'];
 check(/^2026-11-10$/.test(date),`${id}: uploaded run date must be 2026-11-10`);
 check(row['Status (PASS/FAIL/BLOCKED)']==='PASS',`${id}: status is ${row['Status (PASS/FAIL/BLOCKED)']}, not PASS`);
 if(row['Status (PASS/FAIL/BLOCKED)']==='PASS')pass++;
 check(Boolean(row['Observed result']),`${id}: no observation text`);
 const img=row['Evidence screenshot path'];
 check(img===`docs/manual-retest/evidence/${id}_${date.replace(/-/g,'')}.png`,`${id}: unexpected screenshot reference ${img}`);
 check(fs.existsSync(at(img||'missing')),`${id}: screenshot missing: ${img}`);
 if(fs.existsSync(at(img||'missing'))){
   const header=fs.readFileSync(at(img));
   check(header.subarray(0,8).equals(Buffer.from([137,80,78,71,13,10,26,10])),`${id}: evidence is not PNG`);
   check(header.length>1000,`${id}: screenshot abnormally small`);
 }
 const doc=at(`docs/manual-test-cases/${id}.md`);
 check(fs.existsSync(doc),`${id}: original test document missing`);
 if(fs.existsSync(doc)){
  const txt=fs.readFileSync(doc,'utf8');
  check(txt.includes('## Separate manual re-execution (2026-11-10)'),`${id}: no appended dated run section`);
  check(txt.includes(path.basename(img||'')),`${id}: screenshot not linked in case document`);
  check(txt.includes('**Execution Date:** Not recorded'),`${id}: historical date should stay explicitly unknown`);
 }
}
check(seen.size===15,'Not all 15 unique manual cases are present');
const ui=fs.readdirSync(at('e2e')).filter(f=>f.endsWith('.spec.ts'));
check(ui.length===10,`Need exactly 10 E2E files, found ${ui.length}`);
const src=ui.map(f=>fs.readFileSync(at('e2e/'+f),'utf8'));
const smoke=src.filter(s=>s.includes('@smoke')).length;
const regression=src.filter(s=>s.includes('@regression')).length;
check(smoke===5 && regression===5,`Tag mismatch: smoke=${smoke}, regression=${regression}`);
const browserConfig=fs.readFileSync(at('playwright.config.ts'),'utf8');
check(browserConfig.includes("name: 'chromium'")&&browserConfig.includes("name: 'firefox'"),'Browser matrix missing Chromium and/or Firefox');
const api=fs.readFileSync(at('api/github.spec.ts'),'utf8');
check((api.match(/test\('API-\d+/g)||[]).length>=8,'Fewer than 8 GitHub API tests');
check(fs.existsSync(at('.env.example')),'Missing .env.example');
check(fs.existsSync(at('docs/test-strategy.md')),'Missing test strategy');
check(fs.existsSync(at('docs/regression-suite.md')),'Missing regression suite');
check(fs.existsSync(at('bugs/targeted-exploration-plan.md')),'Missing targeted exploration plan');
warnings.push('TC-MAN-07 screenshot shows expected alert but Search page in background; homepage-state step requires separate check.');
warnings.push('Fresh live UI/API/PHP execution, screenshot content and SUT Docker rebuild are not proven by this offline audit.');
warnings.push('No confirmed nopCommerce defects; five bugs cannot be truthfully reported without reproduction.');
warnings.push('GitHub API test repository is private and SUT Compose/Dockerfile is outside this repo; reproduction setup needs attention.');
console.log(`Manual retest: ${pass}/15 tester-recorded PASS; PNG references and contents present`);
console.log(`E2E source: ${smoke} smoke + ${regression} regression; configured 2 browsers`);
console.log(`API source: ${(api.match(/test\('API-\d+/g)||[]).length} test declarations`);
for(const w of warnings)console.log('REVIEW: '+w);
for(const f of failures)console.error('ERROR: '+f);
console.log(failures.length? 'OFFLINE EVIDENCE AUDIT FAILED':'OFFLINE EVIDENCE STRUCTURE CHECK PASSED (NOT LIVE APP VALIDATION)');
process.exitCode=failures.length?2:0;
