---
name: rereview
description: Re-review a PR already reviewed by the user, checking whether each review comment was resolved, with code consultation on the PR branch and an informative 0-10 score per comment resolution (only the criteria that apply)
argument-hint: <project> <pr>
arguments: [project, pr]
disable-model-invocation: true
allowed-tools: Read Grep Glob Edit Bash(git status*) Bash(git branch*) Bash(git worktree list*) Bash(git fetch*) Bash(git diff*) Bash(git log*) Bash(git show*) Bash(git grep*) Bash(git ls-tree*) Bash(git rev-parse*) Bash(git rev-list*) Bash(git checkout *) Bash(gh pr view*) Bash(gh pr diff*) Bash(gh api *)
---

**Arguments:** `$ARGUMENTS`

Read `~/.claude/skills/_review-common/criteria.md` before starting and follow it. It says when to also read `api.md` and `front.md`, in the same folder. If you cannot read a required file, stop and say so.

## Steps

**1. Identify the project and the PR**
- The format is `<project> <pr>`. A number is the PR; the other word is the project. Resolve the project as in "Projeto e stack" in the common rules.
- A PR number is required. If it is missing, ask for it and wait.
- Run `gh pr view <pr> --json headRefName,baseRefName,state,title` and `gh pr diff <pr>`.

**2. Set the stack and choose the flow**
As in "Projeto e stack" and "Fonte do código" in the common rules. Ask for the stack confirmation (only when the project is missing or unknown) and, when needed, the questions in "Fonte do código". Wait for the answer when you ask. Read `api.md`, `front.md` or both, according to the stack.

**3. Collect the review comments**
- Inline review comments: `gh api repos/{owner}/{repo}/pulls/<pr>/comments --paginate`
- General reviews and issue comments: `gh api repos/{owner}/{repo}/pulls/<pr>/reviews` and `.../issues/<pr>/comments`
- Thread resolved state when available.
- `gh api` is for reads only.

**4. Check resolution**
- Read the code as in "Fonte do código".
- For each comment, classify as **resolvido**, **parcial**, **não resolvido** or **respondido sem mudança**, with `arquivo:linha` and one sentence of evidence.
- On the code touched to address each comment, and only there, apply: from `criteria.md`, bugs and regressions, framework patterns, layers, comments, test names and tests (T1 to T4); from `api.md` and `front.md`, the stack rules, except the sections marked as `review` only. The migration count applies when a fix added a migration, counting all migrations in the PR.

**5. Score per comment (informative, 0-10)**
Score the change that resolves each comment, not the whole PR. Only the code touched to address that comment.
Criteria: limpeza do código, organização, responsabilidades, nomenclatura (variáveis, métodos, classes), code smells, clareza, nome de teste (only when the change creates or renames a test, judged by "Nome de teste" in `criteria.md` and in the stack file).
- Apply only the criteria that make sense for that specific change, whatever the type of change. A criterion that does not apply is omitted, not scored. Example: a rename is scored only on nomenclatura and/or clareza; a log or message change would not be scored on responsabilidades or organização. Decide case by case, never from a fixed list.
- The target is 9 on every applicable criterion. When a score is below 9, the "Por quê" column must say what is missing to reach 9, so the user can ask for the fix.
- A comment with no code change (**respondido sem mudança**) or not resolved gets no score.
- Every score comes with the reason (`arquivo:linha`).
- No average, no threshold, no approval or blocking verdict.

**6. Report (in Portuguese)**
1. One single table, one row per comment: # | Comentário | Status | Evidência (`arquivo:linha`, one sentence) | Notas (only the applicable criteria, e.g. `nomenclatura 8`) | Por quê (reason for each score).
   - The `#` column numbers the rows 1, 2, 3... in a single sequence so the user can refer to an item by its number alone ("ajusta o 4"). Never restart the numbering inside the report.
2. Pending items, regressions and other findings from the review rules in the touched code. Number them in the same sequence, continuing after the last table row, so every item in the report has a unique number.
3. Out-of-scope issues seen in the diff, listed as notes, not as comments to resolve. Keep numbering them in the same sequence.
   - In later replies in the session, keep the numbers already given; a new item gets the next free number. When the user refers to a number, act on that item only.

**7. Afterwards**
Stay available for questions about the PR implementation. When the user asks for a fix, follow "Segurança de execução" and "Fonte do código", keep the style of the touched file, and say exactly what changed.
