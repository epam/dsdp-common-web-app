# CLAUDE.md

**Purpose**: AI-optimized execution guide for Claude Code agents working with common-web-portal codebase

---

## 🚨 CRITICAL RULES (Check Every Task)

| Rule | Trigger | Action |
|------|---------|--------|
| **Code Review Scope** | User says "codereview", "code review", "review" | ONLY review **changed files** (staged + unstaged + untracked) — never scan entire package. See [Code Review](#-code-review) |
| **Testing** | User says "test", "write tests", "run tests" | ONLY then work on tests |
| **Git Ops** | User says "commit", "push", "PR", "branch" | ONLY then do git operations |
| **MR Creation** | User says "create MR", "open MR", "merge request" | Only provide URLs, never use credentials |
| **Node Version** | ANY npm/node command | Requires Node >=24.0.0, npm >=10.8.0 |
| **Shell** | ANY shell command | ONLY bash/Linux syntax |
| **Shared Submodules** | Submodule `origin/main` is ahead of the root pin, or about to bump a pin | `web-components`, `shared` and `portal-admin` also receive commits from other projects (often security fixes), so being ahead is expected, not drift. |
| **i18n Sync** | Any change to `packages/portal-citizen/public/locales/**` or `packages/portal-admin/public/locales/**` | Mirror the same key changes in `deploy-templates/i18n/**` before finishing — these locale sets drift out of sync easily and are commonly forgotten |

**Recovery**: If stuck → Check [Troubleshooting](#-troubleshooting)

---

## 🔄 EXECUTION WORKFLOW

```
START
  ├─> STEP 1: Parse Request
  │   └─ Match intent to Category → Assess complexity
  │
  ├─> STEP 2: Inspect the affected packages
  │   └─ Check nearby implementations and tests
  │
  ├─> STEP 3: Execute
  │   └─ Follow existing package patterns → Follow Critical Rules
  │
  └─> STEP 4: Validate & Deliver
      └─ Run checklist → All pass? → Deliver
```

### Pre-Delivery Checklist

- [ ] Meets user's request requirements?
- [ ] Follows existing package patterns?
- [ ] Cross-package imports use aliases (`#web-components`, `#shared`, `#web-components-regional`)?
- [ ] API calls only in epics (not components)?
- [ ] No hardcoded URLs or credentials?

---

## 🛠️ COMMANDS

| Task | Command | Notes |
|------|---------|-------|
| **Setup** | `npm install && npm install -ws` | First-time setup |
| **Run Dev** | `npm run start -w packages/portal-citizen` | One portal at a time (default Vite port **5173**, not 3000) |
| **Lint** | `npm run lint` | All workspaces |
| **Lint Fix** | `npm run lint:fix` | All workspaces |
| **Build** | `npm run build` | All workspaces |
| **Test** ⚠️ | `npm run test` | ONLY when user requests |
| **Test (single pkg)** ⚠️ | `npm run test -w packages/portal-citizen` | ONLY when user requests |
| **Coverage** ⚠️ | `npm run test:coverage` | ONLY when user requests |
| **Storybook** | `npm run storybook` | Runs web-components storybook |

---

## 📝 COMMIT CONVENTION

### Format

```
[JIRA-KEY] Short imperative description
```

- **Task key is mandatory.** Every commit must start with `[JIRA-KEY]`, the full Jira issue key of the task (project prefix + number, uppercase, e.g. `PROJECT-1405`). Do not assume a fixed project prefix: take it from Jira or from the task key the user gave (the branch name starts with the same key). Commits without a task key are invalid.
- Description follows after a single space, starts with a capital letter, uses imperative mood (e.g. "Add", "Fix", "Update", not "Added" or "Adds").
- An optional body may follow a blank line to explain the *why* when non-obvious.
- **Never add a `Co-Authored-By` trailer.**

### Examples

```
[PROJECT-1405] Add article description page with breadcrumbs and related articles

Fetches article by ID via Redux epic; related articles are loaded separately
after the main article resolves to avoid blocking the initial render.
```

```
[PROJECT-1602] Fix broken image URL prefix in NewsList component
```

### Root repo commits

The root repo (`common-web-app`) tracks submodule pointers, i18n deploy templates, and shared config. When committing here, the message must still be **meaningful and descriptive** — describe *what changed* (e.g. "Update citizen-portal to include tab redesign"), not just "Update submodule pointer" or "Update submodule". Apply the same `[JIRA-KEY]` format and imperative-mood rule as all other commits.

### Staging rules

When the user asks to commit:
1. **Staged files exist** → commit only the already-staged files, do not `git add` anything extra.
2. **No staged files** → stage everything (`git add -A`) then commit.

---

## 🏗️ PROJECT CONTEXT

### Technology Stack

| Component | Technology | Version |
|-----------|------------|---------|
| Language | TypeScript | 5.8.3 |
| UI Framework | React | 18.3.1 |
| UI Components | Material UI | 4.12.4 |
| State Management | Redux Toolkit + Redux-Observable | 1.9.0 + rxjs 7.5.4 |
| Build Tool | Vite | 8.1.3 |
| Testing | Vitest + @testing-library/react | 4.1.8 + 14.3.1 |
| Forms | Formio | 4.21.7 |
| i18n | i18next | 20.6.1 |
| HTTP | RxJS ajax | 7.5.4 |
| Linting | ESLint (airbnb-typescript) | 8.x |

### Project Structure

```
common-web-app/
├── packages/
│   ├── web-components/        Shared React component library
│   ├── web-components-global/ Regional components (#web-components-regional alias)
│   ├── shared/                Cross-portal utils, types, test helpers
│   ├── portal-citizen/      Citizen portal app
│   └── portal-admin/          Admin portal app
├── scripts/                   Build/maintenance scripts
├── eslint-base-config.js      Shared ESLint config
└── package.json               npm workspaces root
```

### Key Integrations

| Integration | Purpose |
|-------------|---------|
| Backend REST API | All data fetching/mutation |
| Formio | Dynamic form rendering |

---

## 🔍 CODE REVIEW

**Scope rule**: A code review request targets **only the files that have changed** in the working tree — not the entire package or codebase.

### Step 1 — Determine changed files

Each `packages/*` directory is a **git submodule** — the root repo tracks only a submodule pointer, not individual file changes. Always run git commands **inside the submodule** using `-C`:

```bash
# Changed files inside a specific package submodule (staged + unstaged + untracked)
git -C packages/[package-name] status --short

# Staged diff within the submodule
git -C packages/[package-name] diff --cached

# Unstaged diff within the submodule
git -C packages/[package-name] diff
```

If the user specifies a package (e.g. "codereview for web-components"), run the commands above against `packages/[package-name]`.
If no package is specified, iterate over all submodule packages and collect changed files from each.

### Step 2 — Identify files to read

From `git status` output, collect:
- Modified (`M`) files — both staged and unstaged
- Untracked (`??`) files — new files not yet committed

**Do NOT read** files that only appear in the committed history. Only read what `git status` surfaces.

### Step 3 — Review each changed file

Check each change against the following criteria.

| Check | What to Look For |
|-------|-----------------|
| Props interface | Exported? Named `[ComponentName]Props`? Wrapped in `Readonly<>`? |
| TypeScript | No untyped `any` without ESLint disable + comment; no incorrect generics |
| Styling | No hardcoded hex/rgb colors; use `colors.*` theme tokens |
| Spacing | No raw pixel numbers; use `spacing(n)` |
| Border radius | No magic strings like `'100%'`, `'8px'`; use `borders.radius*` tokens |
| Imports | Cross-package imports use aliases (`#web-components`, `#shared`, etc.) |
| API calls | Only in epics, never in components or hooks |
| Hardcoded strings | Translatable text uses `t('key')` |
| Dead code | No commented-out code, no unused TODO stubs |
| Functional bugs | Logic errors, incorrect prop types, copy-paste mistakes |

### Output Format

Report findings grouped by severity:
- 🔴 **High** — bugs, TypeScript errors, runtime issues
- 🟠 **Medium** — convention violations, styling/token issues
- 🟡 **Low** — naming, structural, informational

For each issue include: file path, line number, description of the problem.

---

## 🔧 TROUBLESHOOTING

| Symptom | Cause                               | Solution |
|---------|-------------------------------------|----------|
| `Cannot find module '#web-components/...'` | Missing alias                       | Check `vite.config.ts` resolve.alias in the portal package |
| `npm install` fails with workspace errors | Peer dependency conflict            | Run `npm install` from root, not within package |
| Multiple portals can't run simultaneously | Shared port 3000                    | Run only one portal at a time |
| Test fails with MUI theme error | Missing ThemeProvider               | Use `render` from `#shared/utils/testUtils` not from `@testing-library/react` |
| 401 loop in dev | `SIMULATE_401` flag                 | Check `packages/portal-citizen/src/api/user.ts` flag; set `.env.local` `AVOID_AUTH=true` |
| Types from shared not found | tsconfig paths                      | Verify `#shared` alias in `vite.config.ts` |
| reCAPTCHA not working locally / tests fail on captcha | `siteKey` is empty in `settings.js` | Use Google's test site key `6LeIxAcTAAAAAJcZVRqyHh71UMIEGNQ_MXjiZKhI` (always passes). Source: https://developers.google.com/recaptcha/docs/faq — never commit a real key |

---

## 🎯 REMEMBER

### Workflow
1. **Parse** → Identify the affected packages
2. **Inspect** → Read relevant code and tests
3. **Check** → Confidence ≥ 80%? No → load more or ask user
4. **Execute** → Follow existing package patterns
5. **Validate** → Checklist must pass
6. **Deliver**

### When to Ask User
- Ambiguous requirements
- Unclear behavior after inspecting code and tests
- Unsure which portal/package to modify
- Introducing a new architectural pattern
