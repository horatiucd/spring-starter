---
name: new-spring-starter-project
description: Create a new, independent project from this repository, with the same structure, build setup and md files, renamed to the new project's identity. Use when asked to replicate, clone, copy or scaffold a new project from this starter.
---

# New project

Creates a renamed copy of this repository in its own folder, with a fresh git repository: no shared history, no remote.

## 1. Gather the inputs

| Input | Rule | Default |
|---|---|---|
| Artifact id | kebab-case, e.g. `order-service` | none, ask if not given |
| Group id | e.g. `com.acme` | the template's `com.hcd` |
| Base package | e.g. `com.acme.orders` | group id + artifact id without hyphens |
| Target directory | must not exist or be empty, outside this repository | sibling of this repository, named after the artifact id |

Ask only for the artifact id if it is missing. State the defaults used for the others.

## 2. Run the script

From this repository's root (on Windows use Git Bash, with forward slashes in paths):

```
bash .claude/skills/new-spring-starter-project/scripts/new-spring-starter-project.sh <artifact-id> [group-id] [base-package] [target-dir]
```

It copies the files committed at `HEAD`, without this skill, then renames the artifact, group, packages and classes. Uncommitted changes are not copied; if the script warns about them, tell the user.

If it fails, report the error. Do not delete or overwrite an existing target directory to make it pass.

## 3. Review the new project

- Re-align the columns of the layout block in `docs/project-structure.md`, as path lengths have changed.
- If the user described the project's purpose, reflect it in the `README.md` introduction, the `pom.xml` `<description>` and the overview in `docs/architecture.md`. Otherwise leave them as they are; do not invent content.
- Leave `AGENTS.md`, `CLAUDE.md` and the conventions in `docs/coding-style.md` unchanged.

## 4. Verify

From the new project's root (the context test needs an OpenAI key to be present, a dummy one is enough):

```
SPRING_AI_OPENAI_API_KEY=dummy bash ./mvnw clean verify
```

## 5. Report

Give the location, the identity used and the build result. Mention that the `pom.xml` `<developers>` entry was carried over. Do not commit, add a remote or push; list these as next steps for the user:

```
git add .
git commit -m "Initial commit"
git remote add origin <new-repository-url>
git push -u origin HEAD
```
