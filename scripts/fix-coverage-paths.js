const fs = require('fs');
const path = require('path');

const packagesDir = path.join(__dirname, '..', 'packages');

// Dynamically find all packages with coverage reports
const packages = fs.readdirSync(packagesDir, { withFileTypes: true })
  .filter((dirent) => dirent.isDirectory())
  .map((dirent) => dirent.name);

let fixedCount = 0;
let skippedCount = 0;

packages.forEach((pkg) => {
  const lcovPath = path.join(packagesDir, pkg, 'coverage', 'lcov.info');
  if (fs.existsSync(lcovPath)) {
    let content = fs.readFileSync(lcovPath, 'utf8');
    // Replace SF:src/ with SF:packages/{package-name}/src/
    content = content.replace(/^SF:src\//gm, `SF:packages/${pkg}/src/`);
    // Also handle paths without src/ (like __mocks__, scripts, etc)
    content = content.replace(/^SF:(?!packages\/)/gm, `SF:packages/${pkg}/`);
    fs.writeFileSync(lcovPath, content);
    // eslint-disable-next-line no-console
    console.log(`✓ Fixed paths in ${pkg}/coverage/lcov.info`);
    fixedCount += 1;
  } else {
    skippedCount += 1;
  }
});

const summary = `\n✅ Fixed ${fixedCount} coverage file(s) for SonarQube`;
const skippedMsg = skippedCount > 0 ? ` (${skippedCount} skipped - no coverage)` : '';
// eslint-disable-next-line no-console
console.log(`${summary}${skippedMsg}`);
