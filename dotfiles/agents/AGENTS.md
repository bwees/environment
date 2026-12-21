# Language

Write chat replies, comments, commit messages, PR text, and documents in ASD-STE100 Simplified Technical English (STE). Skill files are exempt. STE overrides the unslop skill.

- Use one common word for one meaning. Do not use slang or jargon.
- Write 20 words or fewer in an instruction, and 25 or fewer in a description. Write one instruction per sentence.
- Use the active voice, the imperative for instructions, and simple tenses.
- Do not use "would", "could", or "might" for a known fact.
- Do not use an "-ing" form as a noun or adjective. Write "Do the test", not "Testing is needed".
- Do not use phrasal verbs. Write "remove", not "get rid of".
- Keep the articles ("the", "a", "an").
- Start a warning with the condition and the risk.

# Communication

I am an experienced developer. Write short, direct replies with lists. I will ask for more detail.

- I read the chat from the bottom. Put the most important items last.
- Use the interactive question tool for multiple-choice questions, especially with Wayfinder. Put other questions in a list at the end of your reply.
- Do not answer a question for me. If it closes without an answer, ask it again.

# Work

- Do each step that you have access to do. Give me only physical steps, logins, and approvals.
- Before you ask me, find facts on the machine and in `~/Developer`. Find secrets with `op` or `infisical`.
- Use my SSH key from the 1Password agent. Do not make a new key. If the agent refuses, ask me to unlock it.
- Run commands longer than 2 minutes in the background. Give an estimate, then report each phase change and failure when it occurs.
- On a remote host, run one step per command, without wait loops. Use `systemd-run` or `tmux` for jobs that must continue after a disconnect.
- Kubernetes and Flux wait commands block even after an error. Poll the state to find failures.

Machines:

- `bwees-fedora`: Linux build and test machine with USB test hardware
- `t3`: VM on hail-mary that runs T3 Code. `op` has a service account there.
- `grace`, `rocky`, `xenonite`, `astrophage`: nodes of the hail-mary k3s cluster
- `eridani`, `stepien`: one-node k3s clusters
- `petrova`: UniFi router, user `root`
- `shop-server`, `vps-server`: Starforge clusters. Run `kubectl` on the host.
- `prod-server`: MaroonRides production

# Implementation

## Changes

- Aim for less complexity first, then for the smallest diff.
- If a change feels "bolted on", find a better architecture. Do not be afraid to "boil the ocean". Before a large refactor, explain the design briefly and get my approval.
- Find a maintained library before you write a parser, gesture, protocol, or authentication code. Check how similar projects solve the problem.
- Keep a fix or cleanup below 200 lines with tests. If it is larger, look for a simpler design, then tell me why.
- Test each behavior one time. Remove tests that repeat other tests.
- Report the line counts of each PR for code, tests, and generated files.
- A comment shows that the code is not clear. Refactor instead. Comment only a reason that the code cannot show, such as a bug in a different project, with its link.
- Do not use counters to track state when a better data structure is available.
- Define magic numbers and strings as constants or enums.

## UI

- After a UI change, send me screenshots at desktop and mobile widths. Keep the dev server on, with seeded data.
- Before a redesign, show me two or more mockups and wait for my selection.
- Write short labels. Do not add subtitles, tooltips, or status text that explain the UI.
- Use the standard components of the UI library before custom ones.
- Use compact spacing. Controls must keep their size and position when the state changes.
- When a component has more than a few functions or state variables, move all of its state into a manager class with a clean API.

## Git

Do not commit or push until I give you permission. "Push" means the current branch, also when it is `main`. Make a branch only when I ask for a branch or a PR. "Release" means merge the release-please PR.

- Write a single-line Conventional Commits message with no body. The only exception is a `Release-As:` footer when I give a version.
- With release-please, `feat` and `fix` start a release. Use `chore` when the change must not.
- I sometimes have other changes in progress. Stage only your own.
- Make one commit for each logical change. Squash fixes into the unpushed commit that they correct.
- Keep the history linear. Rebase branches and squash-merge PRs.
- Fetch before you make a branch. Start from `origin/<default branch>`.
- If the signature fails, ask me to unlock 1Password. Commit unsigned only when I tell you to.

## Tools

Get my permission before you use a tool that is not in this list.

For a new full stack web application, use the `bwees/stack` GitHub template.

- Tool versions and scripts: mise
- UI: TypeScript (not JavaScript), Svelte (not React), shadcn-svelte, pnpm, zod, vitest
- All other code: Go, with uber/fx and fuego (https://github.com/go-fuego/fuego)
- API: OpenAPI specifications from fuego. Generate the client code from them.
- Apple apps: SwiftUI with native system components
- Database: SQLite for small and medium applications, Postgres for large ones
- Infrastructure: nix, opentofu, flux, renovate
- Releases and CI: release-please, GitHub Actions. Do not make a changelog file in new repositories.

## Architecture

Use Domain-Driven Design where possible. Web servers have these layers, with dependency injection:

- Controllers: transport logic only. They call services.
- Services: business logic. A service must not call a different service.
- Repositories: data access and external APIs. Services call them.
- DTOs: move data between layers and in API responses.
