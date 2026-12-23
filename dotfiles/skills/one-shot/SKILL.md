---
name: one-shot
description: Trigger this if the user asks for a "one shot" of something, here or in a new thread, or if this thread was started as one.
---

# One Shot

A one shot is work that the user trusts you to complete alone. Do the work
inside the bounds given, take it to completion, then settle the thread. The
user does not want to see the thread again when the work is complete.

If the user asked for the one shot in a new thread, your only job is
"Start one in a new thread". Otherwise, do "Run it".

## Run it

1. **Find the bounds and the end state.** Completion depends on the context:
   merged, pushed, deployed, or answered. Use the end state the user named, or
   the one that is normal for the repo.
2. **Do the work and prove it.** See "Permission".
3. **Reach the end state.** Confirm it yourself, for example the commit is on
   the remote default branch or the deploy is healthy.
4. **Settle the thread** as your last action. In T3 Code, call
   `t3_thread_organize` with `action: "settle"` and no `threadId`. Then end
   with a short report.

Settle only complete work. If you are blocked or need a decision, keep the
thread open and ask with the question tool, so it stays visible. Continue to
the end state after the answer.

## Permission

The one shot request is the user's permission to commit, push (also to the
default branch), and merge the work inside the bounds. It replaces rules that
say to ask first for those steps, such as the Git rule in the global
instructions. Take them without a question. Anything outside the bounds still
needs the user.

## Start one in a new thread

The new thread does not have this conversation. Put all of this in its first
message:

- That it is a one shot, with the user's own words.
- The task, and the facts you already found.
- The bounds: what it can change, and what it must leave alone.
- The end state that counts as complete.
- The permission: "You have permission to commit, push, and merge this work
  without asking." Hold back a step only if the user did.
- The settle rule: settle when complete with `t3_thread_organize`
  (`action: "settle"`), or stay open and ask with the question tool when
  blocked.
