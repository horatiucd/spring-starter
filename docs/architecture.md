# Architecture

## Overview

A Spring Boot application built on Java 25, exposing web endpoints via Spring MVC and using Spring AI (OpenAI) for AI-powered functionality. Actuator is enabled for operational endpoints.

## Current state

No application-specific modules exist yet — this section will grow as features are added.

## AI model provider

Business code depends only on Spring AI's `ChatModel`/`ChatClient` abstractions — never on
provider-specific classes (e.g. anything under `org.springframework.ai.openai`). The concrete
provider is selected entirely by which `spring-ai-starter-model-*` dependency is on the
classpath and its connection properties; Spring Boot autoconfigures the matching `ChatModel`
bean.

Currently on OpenAI. Switching provider means swapping that one dependency plus its
`application.properties` entries — no code changes, as long as the rule above is followed.

## Future topics

- How features/modules are organized and how they communicate.
- Where AI calls (Spring AI) fit relative to the rest of the request flow.
- External dependencies and integrations.
- Configuration and profiles.
