# Contributing to TestRepo

Short-lived **feature branch -> Pull Request -> squash-merge** workflow.
The default branch (`master` in this repo) stays releasable and is only updated through pull requests.

> This repository's default branch is `master`, not `main`.
> If it is ever renamed, substitute the new name in every command below.

## 1. One-time setup

```powershell
git config --global user.name  "Your Name"
git config --global user.email "you@example.com"   # this repo already uses a GitHub noreply address
git config --global init.defaultBranch master
git config --global pull.ff only                   # refuse surprise merge commits on pull
git config --global core.autocrlf true             # Windows line endings
```

## 2. Always start from an up-to-date default branch

```powershell
cd D:\Code\TestRepo
git switch master
git pull --ff-only
```

## 3. Create a short-lived branch (one branch per change)

Format: `<type>/<short-slug>`. Delete the branch after it is merged.

| Type      | Use for                    | Example                        |
|-----------|----------------------------|--------------------------------|
| `feature/`| new functionality          | `feature/tweet-search-endpoint`|
| `fix/`    | bug fix                    | `fix/leap-year-century-rule`   |
| `docs/`   | documentation only         | `docs/branching-workflow`      |
| `chore/`  | tooling, deps, CI          | `chore/add-gitignore`          |
| `hotfix/` | urgent production fix      | `hotfix/broken-search-api`     |

```powershell
git switch -c feature/tweet-search-endpoint
```

## 4. Commit small and often (Conventional Commits)

```
<type>(<optional scope>): <imperative summary>

<optional body: what changed and why, wrapped at ~72 characters>
```

Allowed types: `feat`, `fix`, `docs`, `style`, `refactor`, `test`, `chore`, `perf`, `build`, `ci`.

- Stage deliberately with `git add -p` instead of blindly running `git add .`
- One logical change per commit; every commit should build and pass tests
- The body explains **why**, the summary describes **what**
- Review your own diff before committing

```powershell
git --no-pager diff --staged
git commit -m "feat(search): add tweet search endpoint"
git --no-pager log --oneline --graph --decorate -10
```

## 5. Push the branch (first push sets the upstream)

```powershell
git push -u origin feature/tweet-search-endpoint
```

## 6. Open the Pull Request

- Browser: use the "Compare & pull request" banner, or
  https://github.com/DareMagare/TestRepo/compare/master...feature/tweet-search-endpoint?expand=1
- Title: same Conventional Commit format as the change
- Description: what changed, why, how it was tested, screenshots for UI changes
- Reference issues: `Closes #12`
- Keep PRs small (roughly under 400 changed lines) so review stays fast
- `gh` CLI is not installed on this machine yet; if you install it:
  `gh pr create --fill --base master`

## 7. Review, then merge

- At least one approving review and all status checks green
- Use **Squash and merge** so one PR becomes one commit on `master`
- Address review comments by pushing extra commits to the same branch
  (no force-pushing while a review is in progress unless the reviewer asks)

## 8. Clean up

```powershell
git switch master
git pull --ff-only
git branch -d feature/tweet-search-endpoint
```

Also click **Delete branch** on the PR page (or `git push origin --delete <branch>`).

## 9. Keep your branch current / resolve conflicts

```powershell
git fetch origin
git rebase origin/master
# resolve conflicts, then:
git add <file>
git rebase --continue
git push --force-with-lease
```

Use `--force-with-lease`, never plain `--force`, and never rebase a branch
someone else is actively working on.

## Do / Don't

- Do branch from an up-to-date `master` and keep branches alive for days, not weeks
- Do open the PR early (draft is fine) to get feedback sooner
- Do keep generated output (`node_modules/`, `.next/`, `.env`) out of git
- Don't commit directly to `master` (this repo has history like `PR thingy`; PRs are preferred)
- Don't mix unrelated changes or "while I was here" refactors into one PR
- Don't commit secrets; use `.env` files that are git-ignored

## Recommended GitHub settings (Settings -> Rules/Rulesets)

1. Protect `master`: require a pull request, require 1 approval, require status
   checks, block force pushes, block deletions.
2. Enable **Automatically delete head branches** so merged branches are pruned.
3. `.gitignore` already excludes `node_modules/`, `.next/`, `dist/` and `.env` -
   commit `.env.example` templates instead of real environment files.
