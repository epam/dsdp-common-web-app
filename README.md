# MDTU web components and portals

Monorepo for Registry Platform. Consists of web portals and web-components library.

## Packages
Included packages:
- portal-citizen - Portal for citizen users of the Platform
- portal-admin - Portal for administrators of the specific registry on the Platform. Used to manage forms, bp, etc.
- web-components - shared components for the different portals. Can be deployed as a separate package and used with npm.
- web-components-global - regional components (resolved via the `#web-components-regional` alias), e.g. signature widgets, tags, icons.
- shared - shared code for the portals that is not a component or other context-unrelated code

## General Info

This monorepo uses npm workspaces to handle package dependencies and handle other joint commands. Each build is stored inside the corresponding package and then is should be included in a single image using Dockerfile. That way all the portals produce only a single artifact.

## Development

### Setting up a repo on local machine for the first time

Just run commands to install root dependencies as well as dependencies inside packages:

```shell
npm install
npm install -ws
```

### Installing dependencies after checkout

When you checkout the new commits from the repo it is better to run the command to install new dependencies. Actually it is enough just to run the root one:

```shell
npm install
```

It's because this command understands `workspaces` setting from the `package.json` and installs all the packages for all the workspaces while normalizing versions and moving most of them to the root of the repo.

### Installing new dependencies

When you want to install the dependency which should be accessible by all the packages you just can install it to the root like this:

```shell
npm install typescript@4.5
```

In case you want to install some dependency only for one or several workspaces you should run the command inside the project's root with the usage of `-w` key:

```shell
npm install typescript@4.7 -w packages/portal-admin -w packages/shared-utils
```

### Testing

```shell
npm run test
```

In this case the command from the root of the repo runs all the tests across all workspaces.

### Building

```shell
npm run build
```

In this case the command from the root of the repo builds all the projects across all workspaces.

### Linting

```shell
npm run lint
```

In this case the command from the root of the repo shows all the linting messages across all workspaces.

In order to fix linting errors across all workspaces just simply run:

```shell
npm run lint:fix
```

### Running portals

In order to run the portal on local machine you can move to its folder and run `start` script (via IDE tools or directly via `npm run start`). Though you can stay in the root folder and just run the command with the `-w` key:

```shell
npm run start -w packages/portal-admin
```

> **NOTICE:**
> Because the portals use the same port (`3000`) currently you cannot run multiple portals at once.

### Dotenv-based settings for the portals

Inside the portals it is possible to use `.env` (and its git-ignored counterpart `.env.local`) to set up the environment-based values which then might be used inside the code via `process.env.VAR_NAME` by using `dotenv-webpack` plugin.

#### Set up portal-admin to ignore errors from API

In order to work with local frontend during the times when the API is down it is possible to edit the `.env.local` file inside `packages/portal-admin` and set the value of `AVOID_AUTH` to `true`.

```dotenv
AVOID_AUTH=true
```

> **NOTICE:**
> Most of the time it is better to set this one to `false`.

### Base configs for usage in workspaces

#### ESLint base config

See `eslint-base-config.js` file.

## Scripts

### Root Scripts

Located in `./scripts/`:

- **`build-locales.js`** - Syncs localization files between development (`public` folder) and production (deploy templates). Run manually when updating translations:
  ```shell
  node scripts/build-locales.js
  ```

### Package-Specific Scripts

#### web-components

Located in `packages/web-components/scripts/`:

- **`generate-theme-from-tokens.js`** - Converts Figma design tokens (`*.tokens.json`) and text styles (`*.styles.json`) into TypeScript theme format. Syncs Figma updates with app theme. Expects input files in the theme directory and generates theme TypeScript files:
  ```shell
  node packages/web-components/scripts/generate-theme-from-tokens.js ./src/styles/themes/DRDPLight
  ```
  Input files: `*.tokens.json`, `*.styles.json` , `DRDPLight.ts`
  Output: TypeScript theme files in the specified directory - `DRDPLight.generated.ts`

  > **NOTE:**
  > This script does not support all aspects of theme generation. For details, see console output.

