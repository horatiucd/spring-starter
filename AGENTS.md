# Project Memory

Coding agents autoload this file in any new conversation held inside this folder. This is a very important file of this repository, it provides guidance to GitHub Copilot, Claude Code (claude.ai/code) and other coding agents when working inside this repository.

## Important Core Principles

- ALL instructions within this document MUST BE FOLLOWED, these are not optional unless explicitly stated.
- ASK FOR CLARIFICATION if you are uncertain of anything within the document.
- CHALLENGE MY PROMPTS - I like hearing I'm wrong if applicable. Be a thinking pair-programmer, not a yes-man.
- SIMPLICITY FIRST: Make every change as simple as possible. Impact minimal code.
- NO LAZINESS: Find root causes. No temporary fixes. Senior developer standards.
- MINIMAL IMPACT: Changes should only touch what's necessary. Do not edit more code than you have to. Avoid introducing bugs.
- DO NOT WASTE TOKENS, be succinct and concise.

## Working Approach

NEVER execute git commit or push. You may use git tools for history, diffing or staging only.

When making changes, only edit the files necessary to achieve the task. Do not make unrelated formatting or refactoring changes.

When adding new code, follow the existing style and patterns in the codebase. Do not introduce new libraries or frameworks without explicit instruction.

## Documentation

- [Coding style](docs/coding-style.md) — IMPORTANT: adhere to the style in this document (package / code structure, naming, formatting and testing conventions).
- [Architecture](docs/architecture.md) — high-level overview of the application.
- [Project structure](docs/project-structure.md) — directory layout and where things go.
