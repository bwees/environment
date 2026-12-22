---
name: review-loop
description: Loop a code review through a second model. The reviewer reviews the changes, you verify each finding, fix the real ones, and send it back. Stops when the reviewer approves or after 3 rounds. Use when the user asks for a review loop or a second opinion on code changes.
---

# Review loop

The reviewer is a different model, set in `TARGET`. It reviews and never edits code. You verify and fix.

## Constants

- `MAX_ROUNDS`: 3
- `TARGET`: `{ providerInstanceId: "codex", model: "gpt-6.3-astra", options: { reasoningEffort: "medium" } }`
- Approval line: `VERDICT: APPROVED`
- Rejection line: `VERDICT: CHANGES_REQUESTED`

## 1. Pick the scope

Use the scope the user named. If they named none:

- Uncommitted changes exist → review `git diff HEAD` plus untracked files.
- Clean tree on a feature branch → review `git diff <default-branch>...HEAD`.
- Clean tree on the default branch → ask the user for a ref.

Write down the base ref. Every round reviews from the same base, so the reviewer sees your fixes on top of the original change.

## 2. Send the review

Call `orchestrator_capabilities` once per thread before the first delegate. If the `TARGET` model is not listed, tell the user and stop. Do not swap models.

Call `delegate_task`:

- `target`: `TARGET`
- `role`: `review`
- `isolation`: `shared`, so the reviewer sees uncommitted work
- `title`: `Review round <n>`

Each round is a new `delegate_task`. Never reuse a thread with `t3_thread_send`. Follow the returned `next` to get the result; don't poll.

Task body:

```
Review the code changes in this checkout. Do not edit, stage, or commit anything.

Scope: <base ref and the exact git command to see the diff>
Goal of the change: <one or two lines from the user or the commits>
Round: <n> of 3

<rounds 2+ only>
Previous findings and what happened to each:
- [fixed] <finding>: <what changed, file:line>
- [rejected] <finding>: <why, with evidence>
Check the fixes. If you still think a rejected finding is real, say why with new evidence. Otherwise drop it.
</rounds 2+ only>

Look for bugs, missed edge cases, broken error handling, races, security issues, and code that does not do what the goal says. Skip style nits unless they hide a bug.

For each finding, give:
- Severity: bug | shortcoming | nit
- Location: file:line
- Problem: what goes wrong
- Trigger: concrete input or state that causes it
- Fix: the change you suggest

End with exactly one line:
VERDICT: APPROVED      (no bugs or shortcomings left)
VERDICT: CHANGES_REQUESTED
```

## 3. Verify every finding

The reviewer can be wrong. Before changing code, check each finding yourself:

- Read the code at the location and its callers.
- Reproduce it when you can: a failing test, a script, or a trace through the code with the stated trigger.
- Mark it **confirmed** or **rejected**. A rejection needs evidence: a line that guards the case, a test that passes, a caller that can't reach it.

Skip nits unless the fix is trivial and inside the change's scope.

## 4. Fix confirmed findings

- Keep each fix to what the finding needs. No drive-by changes.
- Add a test for a confirmed bug when the project has tests.
- Run the project's tests, type check, and lint. Fix what you broke.
- Do not commit unless the user said to.

## 5. Loop

Go back to step 2 with the next round number when:

- The reviewer returned `VERDICT: CHANGES_REQUESTED`, and
- the round number is below `MAX_ROUNDS`.

Send rejected findings back with your evidence, so the reviewer can concede or argue.

Stop when the reviewer returns `VERDICT: APPROVED`, or after round 3.

## 6. Report

Keep it short, bullets only:

- Rounds run and final verdict
- Fixed: one line per finding, with file:line
- Rejected: one line per finding, with the reason
- Still open after round 3: anything the reviewer still flags that you didn't resolve
