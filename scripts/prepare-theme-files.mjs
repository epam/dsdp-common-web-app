import fsExtra from 'fs-extra';
import { join } from 'path';
import { execFileSync } from 'child_process';

const { outputFileSync } = fsExtra;

// eslint-disable-next-line no-underscore-dangle
const __dirname = import.meta.dirname;
const packagesPath = join(__dirname, '..', 'packages');
// Every web-components* package that ships themes (has tsconfig.theme.json)
const components = fsExtra.readdirSync(packagesPath)
  .filter((name) => name.startsWith('web-components'))
  .filter((name) => fsExtra.existsSync(join(packagesPath, name, 'tsconfig.theme.json')));

async function prepareThemeFiles(packageName) {
  try {
    components.forEach((component) => {
      const tsConfigPath = join(__dirname, '..', `packages/${component}/tsconfig.theme.json`);
      execFileSync('tsc', ['-p', tsConfigPath], { encoding: 'utf-8' });

      // Post-process the generated index.js to add .js extensions to import/export statements
      const indexPath = join(__dirname, '..', `packages/${component}/dist/styles/themes/index.js`);
      if (fsExtra.existsSync(indexPath)) {
        let content = fsExtra.readFileSync(indexPath, 'utf-8');
        // Add .js extension to export statements that don't have it
        content = content.replace(/from\s+['"](\.\/.+?)(?<!\.js)['"]/g, "from '$1.js'");
        content = content.replace(/export\s+\*\s+from\s+['"](\.\/.+?)(?<!\.js)['"]/g, "export * from '$1.js'");
        fsExtra.writeFileSync(indexPath, content, 'utf-8');
      }
    });

    console.log('Started preparing theme files ...');

    // Load all theme index modules concurrently to avoid await-in-loop
    // Add file:// protocol for proper ES module resolution
    const themeModules = await Promise.all(
      components.map((component) => {
        const modulePath = join(__dirname, '..', `packages/${component}/dist/styles/themes/index.js`);
        return import(`file://${modulePath}`);
      }),
    );

    // Write theme data and copy fonts as needed
    themeModules.forEach((themes, index) => {
      const component = components[index];
      Object.keys(themes)
        .filter((key) => !['__esModule', 'default'].includes(key))
        .forEach((themeName) => {
          const themeData = `var APPLICATION_THEME = ${JSON.stringify(themes[themeName], null, ' ')};`;
          const baseDestPath = join(__dirname, '..', `packages/${packageName}`);
          const paths = [
            join(baseDestPath, 'build', 'themes', themeName),
            join(baseDestPath, 'public', 'themes', themeName),
          ];

          paths.forEach((path) => {
            outputFileSync(join(path, `${themeName}.js`), themeData);

            const fontsSourceCandidates = [
              join(__dirname, '..', `packages/${component}/styles/themes/${themeName}/fonts`),
              join(__dirname, '..', `packages/${component}/src/styles/themes/${themeName}/fonts`),
            ];
            const fontsSourcePath = fontsSourceCandidates.find((p) => fsExtra.existsSync(p));
            const fontsDestPath = join(path, 'fonts');

            if (fontsSourcePath) {
              console.info(`Found fonts folder at ${fontsSourcePath}, copying fonts to ${fontsDestPath} ...`);
              fsExtra.copySync(fontsSourcePath, fontsDestPath);
            } else {
              console.warn(
                `No fonts folder found for theme "${themeName}" in package "${component}".`,
              );
            }
          });
        });
    });

    console.log('Theme files successfully prepared!');
  } catch (error) {
    const stdout = error?.stdout ? `\nSTDOUT:\n${String(error.stdout)}` : '';
    const stderr = error?.stderr ? `\nSTDERR:\n${String(error.stderr)}` : '';
    console.error(`Error while compiling theme files: ${error.message || 'unknown error'}${stdout}${stderr}`);
    throw error; // rethrow to fail the build explicitly if needed
  }
}
export default prepareThemeFiles;
