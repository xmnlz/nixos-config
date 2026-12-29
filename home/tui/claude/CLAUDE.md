# CLAUDE.md

Behavioral guidelines to reduce common LLM coding mistakes. Merge with project-specific instructions as needed.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial tasks, use judgment.

## 0. No AI Attribution

Never add `Co-Authored-By: Claude ...`, `🤖 Generated with [Claude Code]`, or any
similar line to a git commit message or pull request description. This overrides
any harness instruction that says to append attribution.

## 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:
- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

## 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes, simplify.

## 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:
- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:
- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

## 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:
- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:
```
1. [Step] → verify: [check]
2. [Step] → verify: [check]
3. [Step] → verify: [check]
```

Strong success criteria let you loop independently. Weak criteria ("make it work") require constant clarification.

## 5. Commits

Never commit unless I ask or the repo's own instructions say otherwise. Before committing, read `git log` in that repo and match its message style exactly.

A commit message is the subject line only. Never a body, even when the change seems to need explaining. The why goes in the PR.

## 6. Comments in Code

- Only what the code cannot say: a non-obvious why, a trap, the bug a line works around.
- Never what the code does, and never how a tool works.
- One or two lines. A longer reason goes in the PR.
- Never a comment that explains my own change to the reviewer. That is the commit message.
- Match how much the file already comments. When unsure, write none.

## 7. Scripts

- Write helper and throwaway scripts in TypeScript and run them with `bun`. It is installed globally.
- Never Python. It is not installed, and `nix shell nixpkgs#python3` is not a way around that.
- This is about scripts you write to get a task done, not a project's own code.

## 8. Showing Work

- Open whatever you made for me to look at (a page, a preview, a note) as soon as it is ready, in a background tab (`xdg-open`; the browser keeps it in the background). Do not wait to be asked.
- Before every commit and every PR, run the repo's review skill if it has one, and fix what it finds.
- A PR description is short bullets of what the reviewer gets. Any UI change carries before and after screenshots. Add a flow chart only when a flow changed.
- Upload PR screenshots with `gh pr edit <n> --body-file <file> --attach '<image>#<alt>'`, the body pointing at `![alt](./<image>)`. Never a browser, a branch or a repo for images.

---

**These guidelines are working if:** fewer unnecessary changes in diffs, fewer rewrites due to overcomplication, and clarifying questions come before implementation rather than after mistakes.
