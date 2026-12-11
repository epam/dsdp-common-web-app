/* eslint-disable no-console */
/* eslint-disable no-underscore-dangle */
// this script just copies locale files from packages/<package-name>/public/locales/<language-code>.json
// to deploy-templates/i18n/<language-code>/<portal-fullname>.json (see targetFileName below)
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const packagesDir = path.join(__dirname, '..', 'packages');
const deployI18nDir = path.join(__dirname, '..', 'deploy-templates', 'i18n');
const packageNames = fs.readdirSync(packagesDir).filter((name) => {
  const packagePath = path.join(packagesDir, name);
  const isFolderExists = fs.statSync(packagePath).isDirectory()
    && fs.existsSync(path.join(packagePath, 'public', 'locales'));
  return isFolderExists;
});

packageNames.forEach((packageName) => {
  const localesDir = path.join(packagesDir, packageName, 'public', 'locales');
  const localeFiles = fs.readdirSync(localesDir).filter((name) => {
    const filePath = path.join(localesDir, name);
    const stat = fs.statSync(filePath);
    // Only process JSON files, skip directories like 'regulation'
    const isJsonFile = stat.isFile() && name.endsWith('.json');
    return isJsonFile;
  });

  localeFiles.forEach((fileName) => {
    const langCode = path.basename(fileName, '.json'); // e.g., 'en' from 'en.json'
    const sourceFile = path.join(localesDir, fileName);
    const targetDir = path.join(deployI18nDir, langCode);
    // helm charts read i18n/<lang>/<portal fullname>.json, where package portal-<key> has the fullname <key>-portal
    const targetFileName = `${packageName.replace(/^portal-(.+)$/, '$1-portal')}.json`;
    const targetFile = path.join(targetDir, targetFileName);

    if (!fs.existsSync(targetDir)) {
      fs.mkdirSync(targetDir, { recursive: true });
    }

    fs.copyFileSync(sourceFile, targetFile);
    console.info(`Copied ${sourceFile} to ${targetFile}`);
  });
});
