# claude-review-skills

Claude Code skills for reviewing pull requests:

- `/review <project> <pr>`: analyzes a PR for bugs, inconsistencies, code smells and framework patterns.
- `/rereview <project> <pr>`: checks whether each review comment was resolved and scores the fix.

Both read the shared rules in `skills/_review-common/` (`criteria.md`, `api.md`, `front.md`). Output is in Portuguese.

## Install

Requires Windows PowerShell, `git` and the `gh` CLI (for the PR commands).

```powershell
git clone https://github.com/bmbueno/claude-review-skills
cd claude-review-skills
./scripts/install.ps1
```

This links each folder in `skills/` into `~/.claude/skills` (junctions). A skill folder that already exists there is moved to `<name>.bak-<timestamp>`, not deleted.

## Update

```powershell
./scripts/update.ps1
```

Because the skills are linked, `git pull` is enough; restart Claude Code to reload them.

## Release (maintainer)

Edit the files in this repo (or through `~/.claude/skills`, which points here), then:

```powershell
./scripts/release.ps1 v1.1.0 "what changed"
```

It commits, tags and pushes.

## Adapting

The project table in `skills/_review-common/criteria.md` maps project names to repositories and stacks. Edit it for your own projects.
