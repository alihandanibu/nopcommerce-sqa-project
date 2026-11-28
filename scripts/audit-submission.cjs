#!/usr/bin/env node
'use strict';
const fs=require('node:fs');
const path=require('node:path');
const root=path.resolve(__dirname,'..');
const exists=p=>fs.existsSync(path.join(root,p));
const errors=[], warnings=[];
for(const p of ['README.md','INSTALL.md','.env.example','docs/sut-setup.md','docs/test-strategy.md','docs/regression-suite.md','docs/defect-reports/defect-summary.md','bugs/BUG-TEMPLATE.md']) if(!exists(p))errors.push(`Required file missing: ${p}`);
for(let i=1;i<=15;i++){
 const id=`TC-MAN-${String(i).padStart(2,'0')}`;
 if(!exists(`docs/manual-test-cases/${id}.md`))errors.push(`Missing manual case: ${id}`);
 if(!exists(`docs/manual-retest/evidence/${id}_20261110.png`))errors.push(`Missing screenshot: ${id}`);
}
const csv=fs.readFileSync(path.join(root,'bugs/targeted-exploration-log.csv'),'utf8').replace(/^\uFEFF/,'');
// CSV paths are extracted from the quoted 'Screenshot path' column, using a real CSV parser rather than splitting on commas.
function readCSV(t){ const rows=[];let row=[],cell='',inQ=false;for(let i=0;i<t.length;i++){const ch=t[i]; if(ch==='"'){if(inQ&&t[i+1]==='"'){cell+='"';i++}else inQ=!inQ;} else if(ch===','&&!inQ){row.push(cell);cell='';} else if((ch==='\n'||ch==='\r')&&!inQ){if(ch==='\r'&&t[i+1]==='\n')i++;row.push(cell);if(row.some(Boolean))rows.push(row);row=[];cell='';}else cell+=ch;}if(row.length||cell){row.push(cell);rows.push(row);}if(inQ)errors.push('Unclosed CSV quote');return rows; }
const rows=readCSV(csv);const header=rows.shift()||[];const keys=['ID','Screenshot path','Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)'];
for(const key of keys)if(!header.includes(key))errors.push(`CSV column absent: ${key}`);
for(const values of rows){const v=Object.fromEntries(header.map((k,i)=>[k,values[i]||'']));if(!/^BH-(0[6-9]|10)$/.test(v.ID))continue; if(v['Verdict (PASS/OBSERVED/CANDIDATE/BLOCKED)']!=='PASS')warnings.push(`${v.ID} is not recorded PASS`);const paths=v['Screenshot path'].split(';').map(x=>x.trim()).filter(Boolean);if(!paths.length)errors.push(`${v.ID} has no screenshots`);for(const p of paths)if(!exists(p))errors.push(`${v.ID} missing evidence path: ${p}`);}
const t=fs.readFileSync(path.join(root,'api/github.spec.ts'),'utf8');if((t.match(/test\('API-\d+/g)||[]).length<8)errors.push('API suite declares fewer than 8 tests');
const specs=fs.readdirSync(path.join(root,'e2e')).filter(x=>x.endsWith('.spec.ts'));if(specs.length!==10)errors.push(`Expected 10 E2E spec files; saw ${specs.length}`);
const ui=specs.map(x=>fs.readFileSync(path.join(root,'e2e',x),'utf8'));
if(ui.filter(s=>s.includes('@smoke')).length!==5||ui.filter(s=>s.includes('@regression')).length!==5)errors.push('E2E tags not 5 smoke/5 regression');
console.log('Offline check: manual screenshots=15, exploration BH-06..10 and required file paths checked.');
for(const w of warnings)console.warn('REVIEW: '+w);
for(const e of errors)console.error('FAIL: '+e);
console.log(errors.length?'OFFLINE CHECK FAILED':'OFFLINE CHECK PASSED (NOT A LIVE TEST)');
process.exitCode=errors.length?1:0;
