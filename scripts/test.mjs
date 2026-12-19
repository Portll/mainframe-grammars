import { spawnSync } from 'node:child_process';
import { createRequire } from 'node:module';

const require = createRequire(import.meta.url);
const tester = require.resolve('vscode-tmgrammar-test/dist/unit.js');
const suites = ['cics-csd', 'tso-clist', 'easytrieve', 'idcams', 'dfsort'];

const failed = suites.filter((name) => {
  const run = spawnSync(
    process.execPath,
    [tester, '-g', `grammars/${name}.tmLanguage.json`, `test/${name}/*`],
    { stdio: 'inherit' },
  );
  return run.status !== 0;
});

if (failed.length) {
  console.error(`failed: ${failed.join(', ')}`);
  process.exit(1);
}
