---
name: catch-up
description: Trigger this if the user says 'catch up' or 'catch me up'.
---

# Catch Up

Get the user back into flow on an old thread with minimal cognitive load, or
clear it out if the work is no longer needed.

Use `leaving-pr-comments` for every GitHub comment. Never merge or close a
teammate's PR.

## Permissions

A "catch up" request gives you permission to:

- Rebase this thread's own branch and force-push it with `--force-with-lease`.
  This replaces the "do not push" rule in the user's instructions for this
  task.
- Clean up task-started resources.
- Settle the thread after a DROP.

It does not give permission to close a PR or post a comment. Get the user's
confirmation first. See "Confirm" in 2A.

## 1. Check if the work is still needed

Fetch latest `origin` and verify against live GitHub and the current default
branch:

- Was our PR already merged or closed?
- Does the problem still exist on the default branch (not fixed, removed, or
  obsoleted by newer architecture)?
- Is a core teammate already further along (merged fix or further-along open
  PR)?
- Is it still significant enough to deserve the user's attention?

Choose **DROP** only when the evidence is clear. Choose **CONTINUE** when the
work is still needed or when dropping is a borderline call.

## 2A. DROP — confirm, close, notify, clean up, settle

1. **Confirm:** Before you close any PR or issue, or post any comment, ask the
   user with the harness's question tool (`AskUserQuestion` in Claude Code).
   Put the PR link, the evidence for DROP, and the planned closes and comments
   in the question. Make "Drop" the recommended option and "Continue" the
   other. If the user picks Continue, go to 2B. If no question tool is
   available, close nothing and ask in your final message.
2. **Close:** Close this thread's open PR(s) and obsolete issues we opened,
   with a one-line reason. If closing in favor of a teammate's *open* PR, leave
   the shared bug/feature issue open for their PR to close.
3. **Notify:** If closed in favor of a teammate's open PR, comment on their PR
   saying ours (link it) was closed in favor of theirs and asking them to let
   the user know directly if theirs won't merge.
4. **Clean up:** Stop task-started processes and resources (dev servers,
   watchers, tunnels, preview processes, temp databases/branches) strictly by
   recorded handle (task ID, PID after checking its command line, DB/branch
   name) — never by port, process name, or pattern. Leave shared data,
   unhandled items, and user-owned dirty worktree files untouched and note
   them. In T3 Code, call `unwatch_pull_request` if watching.
5. **Settle:** If every close and comment succeeded, call `t3_thread_organize`
   with `settle` as your last tool call when in T3 Code, then post a brief
   receipt. On any failure, report the blocker and leave the thread unsettled.

## 2B. CONTINUE — modernize and ELI5

1. **Modernize:**
   - Check base-branch changes since divergence for conceptual conflicts
     (changed APIs, invariants, or deleted/moved paths) — a clean rebase does
     not prove the implementation still fits.
   - If the goal still holds but the implementation no longer fits, stop before
     pushing and note the smallest credible rewrite in the ELI5.
   - Otherwise rebase onto the freshly fetched base (use a disposable worktree
     if the active one has uncommitted user edits), verify intent with
     `git range-diff`, run focused checks for the touched area, and push with
     `--force-with-lease` against the pre-rebase head SHA.
   - With no PR yet, rebase a clean local branch onto latest base and leave
     dirty edits untouched.
2. **Review comments:** Find the review comments that nobody has answered or
   resolved, including Kritika findings. Count them for the ELI5. Do not
   answer them here.
3. **ELI5:** Leave the thread unsettled and summarize in plain English so the
   user can scan it in 15 seconds (no commit logs or diff play-by-play):
   - **What this is:** one sentence on the problem and why it still matters.
   - **Where it's at:** PR/issue link, what's built, rebase/rework status, and
     live CI/review state.
   - **What's left:** 1–3 bullets on actual blockers or remaining work. Include
     the number of unhandled review comments.
4. **Next step:** Give one concrete action or single decision as a question
   with the harness's question tool, recommendation first. If there are
   unhandled review comments, recommend the `review-triage` skill.
