const cp = require('child_process');

const pkg = require('../package.json');

const { version } = pkg;
const cwd = process.cwd();

console.log('Setting version for workspaces ...');
cp.spawnSync('npm', ['version', version, '--workspaces'], {
  cwd,
  shell: false,
  stdio: 'inherit',
});
console.log('Versions for workspaces are set!');
