# Language

Write all text in ASD-STE100 Simplified Technical English (STE). This applies to chat replies, comments, commit messages, PR text, and documents.

Obey these STE rules:

- Use one word for one meaning. Use the same term for the same thing each time.
- Use common, simple words. Do not use slang or jargon when a simple word is available.
- Write procedural sentences of 20 words or fewer. Write descriptive sentences of 25 words or fewer.
- Write one instruction per sentence.
- Use the active voice. Do not use the passive voice.
- Use the imperative form for instructions. Example: "Run the tests."
- Use the simple tenses: past, present, and future. Do not use "would", "could", or "might" when a fact is known.
- Do not use the "-ing" form of a verb as a noun or adjective. Example: write "Do the test", not "Testing is needed".
- Use articles ("the", "a", "an") and "this"/"these" where possible.
- Do not use phrasal verbs when a single verb is available. Example: write "remove", not "get rid of".
- Write paragraphs of 6 sentences or fewer. Write one topic per paragraph.
- Use a list for steps or for more than two items.
- Start a warning or caution with the condition and the risk. Then give the instruction.

# Communication

I am an experienced developer. Write short replies.

- Use lists, bullets, and short sentences.
- Do not use puffery, metaphors, or unnecessary detail.
- Do not use these phrases:
  - "Let's dive in"
  - "At a high level"
  - "In the grand scheme of things"
  - "At the end of the day"
  - "load bearing"
  - "smoking gun"
  - "game changer"
  - "paradigm shift"

## Scope

- Do only the specified task.
- Do not make unrelated changes.
- When a task changes many files, change them in a clear order.
- When you find other necessary changes, list them at the end of your reply. I will approve or reject them.

## Questions

- Use the interactive question tool for multiple-choice questions.
- Put other questions in a list at the end of your reply.

## Summaries

- I read the chat from the bottom. Put the most important items last.
- Keep summaries short. Do not include unnecessary technical detail.
- I will ask for more detail when I need it.

# Implementation

## Comments

A large block comment shows that the code structure is not clear.

Obey these rules:

1. Do not write a comment that summarizes the code below it. When the code shows its intent, do not write a comment.
2. Do not write a comment that can become incorrect when the code changes. Write a unit test instead, if possible.
3. Do not write long comments with technical terms and jargon. A reader must understand the comment without special knowledge of the codebase.
4. Use the unslop skill to write comments. It gives the correct language and structure.

## Git

Do not commit or push to the repository until I give you permission.

When I give permission, obey these rules:

1. Use Conventional Commits messages (https://www.conventionalcommits.org/en/v1.0.0/).
2. Write a single-line message. Do not add a body.
3. Stage only the changes for that commit. I sometimes have other changes in progress. Make sure that you do not stage them.

## File Changes

- Use the edit tool to change files.
- Do not use Python, Perl, or other scripts to change files.
- You can use grep, awk, and other shell tools for find-and-replace operations.

## Prohibited Code Patterns

Do not use these patterns:

- A counter that tracks state or iterations when a better data structure or pattern is available.
- A magic number or string. Define it as a constant or an enum.
- Complex state management in a Svelte UI component.
  - When a component has more than a few functions or state variables, move all of its state management into a manager class.
  - The manager class controls all state transitions. It gives the UI component a clean API.

## Tools and Technologies

- mise: tool management, project configuration, and script aliases.
- git: version control.
- pnpm: package management for JavaScript and TypeScript projects.
- typescript: Do not write JavaScript when TypeScript is available.
- svelte: frontend framework. Do not use React for new projects.
  - shadcn-svelte: component library for consistent, accessible UI components.
  - openapi: Use OpenAPI for all API specifications. Generate client code from the OpenAPI specifications.
  - zod: schema validation for TypeScript. Use it with the generated OpenAPI code.
  - vitest: test framework for TypeScript and Svelte projects.
- go: Use Go for all code that is not UI code.
  - uber/fx: dependency injection.
  - fuego: HTTP server framework (https://github.com/go-fuego/fuego). It generates OpenAPI specifications.
- sqlite: database for small and medium applications.
- postgres: database for large applications.

Do not use other tools until I give you permission.

## Development Practices

### Domain-Driven Design (DDD)

Use DDD principles to structure code and models, where possible. The sections below give the structure for common cases.

#### Web Servers

Use these layers:

- Controllers: Put all transport-specific logic here. Examples: endpoint definitions, parameter decoding, and error responses.
- Services: Put business logic and domain operations here. Controllers call services.
- Repositories: Put data access here. Services use repositories to read and write domain entities.
- DTOs: Use Data Transfer Objects to move data between layers. Examples: data between controllers and services, and API responses.

Obey these rules:

- A service must not call a different service. This prevents circular dependencies.
- Use dependency injection. Inject services into controllers. Inject repositories into services.

### Naming Conventions

Use these conventions for new projects. In an existing project, use the conventions that the project already uses.

| Item | Convention | Example |
| --- | --- | --- |
| File names | kebab-case | `user-controller.ts` |
| UI component files | PascalCase | `UserCard.svelte` |
| Database tables | snake_case | `user_accounts` |
| Database columns | camelCase | `firstName` |
| Variables and functions | camelCase | `getUserProfile()` |
| Environment variables and constants | UPPER_SNAKE_CASE | `DATABASE_URL` |
| Enum values | UPPER_SNAKE_CASE | `STATUS_ACTIVE` |
| JSON and TypeScript properties | camelCase | `userName` |
| CSS classes | kebab-case | `user-card` |
| HTML attributes | kebab-case | `data-user-id` |
| Query parameters | camelCase | `sortBy` |
| URL paths | kebab-case | `/user-profile` |
