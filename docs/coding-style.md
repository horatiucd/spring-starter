# Coding Style

## General

Conventions for Java code in this project which uses Maven and Spring Boot. It applies to both `src/main` and `src/test` alike unless noted.

Always favor clarity, clean code and the below principles:

### Generic

- Encapsulate what varies (as soon as possible)
- Favor composition over inheritance
- Program to interfaces (when there are two or more implementations)
- Favor loose coupling and high cohesion

### SOLID

- Single responsibility – a class has one reason to change
- Open for extension / Closed for modification
- Liskov substitution – subtypes are substitutable for their base types
- Interface segregation – interfaces shall be small and cohesive
- Dependency inversion – high level modules shall not depend on low level modules, but both on abstractions

## Package structure

- Organize by feature/capability, not by technical layer. Avoid top-level `controller/`, `service/`, `repository/` packages that span the whole app; instead group a feature's controller, service, and repository together under its own package.
- Base package: `com.hcd.springstarter`.
- Keep package-private visibility as the default for classes that don't need to be used outside their feature package; only make a class `public` when something outside the package needs it.

## Classes and records

- Use constructor injection for dependencies. Never use field injection (`@Autowired` on a field). Constructor parameters should be `final`.
- Prefer `record` for DTOs, request/response payloads, and other immutable value holders.
- Favor immutability generally: `final` fields, no setters on domain objects, defensive copies for mutable collections passed in or out.
- Avoid Lombok. Plain Java (records, explicit constructors) is preferred over annotation-generated boilerplate.
- Use modern Java features like var, records and switch expressions.
- Avoid creating private methods when designated components can be created and used.

## Naming

- Use consistent naming in the Spring idiom.
- Variable, method and type naming should be self-documenting as far as possible.
- Classes and interfaces: `PascalCase`, nouns (`OrderService`, not `OrderServiceImpl` unless there are genuinely multiple implementations).
- Methods: `camelCase`, verbs (`findById`, `calculateTotal`).
- Constants: `UPPER_SNAKE_CASE`, declared `static final`.
- Test classes: `<ClassUnderTest>Test` (unit) or `<ClassUnderTest>ITest` (integration).
- Test methods: descriptive sentences, e.g. `shouldRejectOrderWhenInventoryIsEmpty`, not `test1`.

## Formatting

- 4-space indentation, no tabs.
- Opening brace on the same line as the declaration.
- No wildcard imports.
- One top-level class per file.

## Logging and error handling

- Use SLF4J (`LoggerFactory.getLogger(...)`) for all logging. Never use `System.out`/`System.err`.
- Throw specific, meaningful exceptions (custom unchecked exceptions for domain errors) rather than generic `RuntimeException`.
- Don't catch an exception unless you can add value (handle it, translate it, or add context) — otherwise let it propagate.

## Comments

- Default to no comments. Well-named classes, methods, and variables should make the *what* obvious.
- Only write a comment when it explains a non-obvious *why*: a workaround, a hidden constraint, a subtle invariant. If removing the comment wouldn't confuse a future reader, remove it.
- No commented-out code.

## Testing

- JUnit 5 + AssertJ for assertions.
- Structure test bodies as given/when/then (via comments or blank-line separation, not literal labels).
- One behavior per test method; prefer several small, clearly named tests over one broad test with multiple assertions on unrelated behavior.
- Use Mockito when needed.
