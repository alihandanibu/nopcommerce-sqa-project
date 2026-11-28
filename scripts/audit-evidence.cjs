#!/usr/bin/env node
'use strict';
const fs = require('node:fs');
const path = require('node:path');
const root = path.resolve(__dirname, '..');
const exists = (p) => fs.existsSync(path.join(root, p));
const files = (p, ext) => fs.readdirSync(path.join(root, p)).filter(x => x.endsWith(ext));
const errors = [];
const warnings = [];
const check = (test, msg) => { if (!test) errors.push(msg); };
const manual = files('docs/manual-test-cases', '.md');
const negative = files('docs/negative-test-cases', '.md');
const ui = files('e2e', '.spec.ts');
const apiCode = fs.readFileSync(path.join(root, 'api/github.spec.ts'), 'utf8');
check(manual.length === 15, `Expected 15 manual cases; found ${manual.length}`);
check(negative.length === 4, `Expected 4 additional negative cases; found ${negative.length}`);
check(ui.length === 10, `Expected 10 main Playwright cases; found ${ui.length}`);
check((apiCode.match(/test\('API-\d+/g) || []).length === 10, 'Expected 10 GitHub API tests');
let undated = 0;
for (const f of manual) {
  const text = fs.readFileSync(path.join(root, 'docs/manual-test-cases', f), 'utf8');
  if (/\*\*Execution Date:\*\*\s*Not recorded/i.test(text)) undated++;
  check(text.includes('## Expected Result') && text.includes('Actual Result'), `Incomplete manual case: ${f}`);
}
if (undated) {
  // Historical dates are unknown; check SEPARATE new execution evidence rather than backdating.
  const csvPath = path.join(root, 'docs/manual-retest/execution-log.csv');
  const csv = fs.existsSync(csvPath) ? fs.readFileSync(csvPath, 'utf8') : '';
  let retestComplete = true;
  for (let i = 1; i <= 15; i++) {
    const id = `TC-MAN-${String(i).padStart(2, '0')}`;
    const prefix = new RegExp(`^"${id}","[^"]*","(\\d{4}-\\d{2}-\\d{2})"`, 'm');
    const m = csv.match(prefix);
    const screenshot = m && `docs/manual-retest/evidence/${id}_${m[1].replace(/-/g, '')}.png`;
    const md = fs.readFileSync(path.join(root, 'docs/manual-test-cases', `${id}.md`), 'utf8');
    if (!m || !screenshot || !exists(screenshot) || !md.includes('## Separate manual re-execution (2026-11-10)')) {
      retestComplete = false;
      warnings.push(`${id}: missing new dated execution record, linked section or screenshot`);
    }
  }
  if (retestComplete) console.log('Historical dates remain unknown; new 15-case dated manual execution and screenshots exist separately.');
  else warnings.push('New manual re-execution is incomplete; historical unknown dates were not overwritten.');
}
for (const run of ['20261103-192630','20261105-162926']) {
  const dir = `bugs/evidence/${run}`;
  const jsons = files(dir, '.json');
  const pngs = files(dir, '.png');
  check(jsons.length === 20 && pngs.length === 20, `${run}: expected 20 JSON + 20 PNG; got ${jsons.length} + ${pngs.length}`);
  const counts = {};
  for (const f of jsons) {
    const record = JSON.parse(fs.readFileSync(path.join(root, dir, f), 'utf8'));
    counts[record.verdict] = (counts[record.verdict] || 0) + 1;
    check(exists(`${dir}/${f.replace(/\.json$/, '.png')}`), `Missing screenshot for ${f}`);
  }
  check(counts.PASS === 18 && counts.OBSERVED === 2, `${run}: unexpected outcome counts ${JSON.stringify(counts)}`);
  console.log(`${run}: PASS ${counts.PASS || 0}, OBSERVED ${counts.OBSERVED || 0}`);
}
const sorting = JSON.parse(fs.readFileSync(path.join(root,'bugs/diagnostics/2026-11-05T15-07-37-514Z/summary.json'),'utf8'));
check(sorting.length === 4 && sorting.every(x => x.properlyOrdered === true && x.valid === true), 'Four independent sorting checks failed validation');
check(exists('docs/manual-retest/execution-log.csv'),'New manual verification worksheet missing');
console.log(`Manual case files: ${manual.length}; negative cases: ${negative.length}; main UI tests: ${ui.length}; GitHub API tests: 10`);
console.log('Saved four sorting diagnostics:', sorting.map(x=>`${x.browser}-${x.direction}=${x.properlyOrdered}`).join(', '));
for (const w of warnings) console.log('PENDING: '+w);
for (const e of errors) console.error('ERROR: '+e);
console.log('NOTE: Offline evidence audit only; does not execute nopCommerce, Playwright or PHPUnit.');
if (errors.length || (process.argv.includes('--strict') && warnings.length)) process.exitCode = 2;
