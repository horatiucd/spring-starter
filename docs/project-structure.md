# Project Structure

## Layout

```
src/main/java/com/hcd/springstarter/   Application code, organized by feature (see docs/coding-style.md)
src/main/resources/                    Configuration (application.properties, etc.)
src/test/java/com/hcd/springstarter/   Tests, mirroring the main package structure
docs/                                  Project documentation
```

## Current state

Only the application entry point (`SpringStarterApplication`) exists so far. As features are added, each should live in its own package under the base package, containing whatever it needs (controller, service, model, etc.) rather than being split across shared `controller`/`service`/`repository` packages.
