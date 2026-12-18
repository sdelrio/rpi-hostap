# CI

## Dependabot

Config lives in `.github/dependabot.yaml` and runs weekly on Mondays:

| Ecosystem | Grouping | Cooldown |
|-----------|----------|----------|
| `github-actions` | one PR for all action bumps | 7 days |
| `docker` | minor/patch grouped, majors ungrouped | 7 days |
| `npm` (`/docs-site`) | `astro` group, then minor/patch catch-all | 2d patch / 7d minor / 14d major |

Alpine patch updates are auto-merged by `.github/workflows/dependabot-auto-merge.yml`
once the required `build` check passes. It matches on Dependabot PR metadata
rather than the PR title, because grouped PRs are titled
"bump the docker-minor-patch group ..." and not "bump alpine ...". It also
refreshes stale `apk add` pins in the same PR before enabling auto-merge.

### `apk add` pins

Dependabot's `docker` ecosystem only updates the `FROM` image reference; it
never edits `apk add name=version` lines in `Dockerfile`. Those pins are
enforced by `make apk-pins-check` (`scripts/check-apk-pins.sh`), which reads the
Alpine branch from `FROM` and compares every pin with the published `main` and
`community` `APKINDEX`. It runs in the `build` job of `pr.yml`. When it fails,
`make apk-pins-update` (`scripts/check-apk-pins.sh --fix`) rewrites the stale
pins in place.

Pin drift repairs itself without manual edits:

- On Docker/Alpine Dependabot PRs, `dependabot-auto-merge.yml` reads the PR's
  `Dockerfile` as data, runs `scripts/check-apk-pins.sh --fix` from the trusted
  base branch, commits the updated pins back to the Dependabot branch, and
  dispatches `pr.yml`. The dispatch is required because a push made with
  `GITHUB_TOKEN` does not trigger normal PR workflows.
- The weekly `apk-pins.yml` workflow runs `make apk-pins-update`; when drift is
  found, `peter-evans/create-pull-request` (pinned to a full commit SHA) opens or
  updates an automated PR on `chore/apk-pins-drift`, then the workflow
  dispatches `pr.yml` and enables auto-merge.
- Locally, run `make apk-pins-update` to refresh the pins by hand.

### `pull_request_target` policy

GitHub blocks `pull_request_target` on public repositories by default, so the
auto-merge workflow only runs when a repository Actions policy allows the event
for that workflow path. The policy is scoped to
`.github/workflows/dependabot-auto-merge.yml` and allows only that event:

```bash
gh api -X POST repos/sdelrio/rpi-hostap/actions/policies --input tmp/actions-policy-prt.json
```

The workflow never executes PR code. It checks out the trusted base branch to
run `scripts/check-apk-pins.sh --fix`, reads the PR's `Dockerfile` as data
through the GitHub API, commits updated pins back to the Dependabot branch, and
runs `gh pr merge --auto --squash`. Dispatching `pr.yml` uses
`workflow_dispatch`, which `GITHUB_TOKEN` is allowed to trigger.

## Docs Validation

`make docs-check` must validate the same site that gets deployed. Two traps:

- `docs-site/.npmrc` sets `ignore-scripts=true`, so npm does not run the implicit
  `prebuild` hook. `docs-build` therefore calls `npm run prebuild` explicitly to
  copy `docs/*.md` into the site. Without it CI builds only the two site-local
  pages and links to generated pages look broken.
- `docs/*.md` is also browsed on GitHub, where relative links are correct, so
  `starlightLinksValidator` runs with `errorOnRelativeLinks: false`. Only
  site-absolute `/rpi-hostap/...` links are validated.

## Release Please Workflow

The workflow lives in `.github/workflows/release-please.yml`.

### How It Works

1. Push [conventional commits](https://www.conventionalcommits.org/) (`fix:`, `feat:`, `BREAKING CHANGE:`) to `master`
2. Release Please automatically creates/updates a **Release PR** with:
   - Version bump in `.release-please-manifest.json`
   - Changelog entries from commit messages
3. Review and merge the Release PR
4. Merging creates a **GitHub Release** with a version tag
5. The Publish workflow triggers and builds/pushes Docker images to DockerHub and GHCR

```
fix: foo       ─┐
feat: bar      ─┼─▶ push to master ─▶ Release PR created ─▶ merge PR ─▶ GitHub Release ─▶ publish images
feat!: baz     ─┘
```

### Making a Release

Releases are made by merging the Release PR. No manual tagging required.

### Upgrading to v1.0.0

To jump from a pre-1.0 version (e.g., `0.31.0`) to `1.0.0`:

1. Update `.release-please-manifest.json`:
   ```json
   {
     ".": "1.0.0"
   }
   ```

2. Open a Pull Request with the change (never push to `master` directly) and merge it:
   ```bash
   git checkout -b chore/release-v1.0.0
   git add .release-please-manifest.json
   git commit -m "chore: release v1.0.0"
   git push -u origin chore/release-v1.0.0
   gh pr create --title "chore: release v1.0.0" --fill
   ```

## Release Please Version Bumping

### `bump-minor-pre-major: false` / `bump-patch-for-minor-pre-major: false` (current)

| Commit type | Version bump | Example |
|-------------|-------------|---------|
| `fix:` | patch | 0.5.0 → 0.5.1 |
| `feat:` | minor | 0.5.0 → 0.6.0 |
| `BREAKING CHANGE:` | major | 0.5.0 → 1.0.0 |

### `bump-minor-pre-major: true` / `bump-patch-for-minor-pre-major: true`

Not currently enabled; shown for reference only.

| Commit type | Version bump | Example |
|-------------|-------------|---------|
| `fix:` | patch | 0.5.0 → 0.5.1 |
| `feat:` | patch | 0.5.0 → 0.5.1 |
| `BREAKING CHANGE:` | minor | 0.5.0 → 0.6.0 |

### Changelog Visibility

Per `.release-please-config.json`, only `feat`, `fix`, `refactor` and `perf` commits appear in release notes. `docs`, `chore`, `test`, `build` and `ci` commits are hidden from the changelog (and do not trigger a version bump).
