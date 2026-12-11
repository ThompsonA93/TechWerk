# Repository Instructions for Coding Agents

## Project overview

TechWerk is a local-first Java application with a browser UI. It is intended to support hands-on software engineering and database exercises using local services.

Before changing code, inspect the repository structure, `pom.xml`, existing tests, and current implementation. Treat the codebase as the source of truth: the specification may describe planned functionality that is not implemented yet.


## Workflow

- Inspect the relevant code, project structure, Git branch, and working tree.
- Identify the layer or adapter that should own the change.
- Make the smallest coherent change that follows the existing conventions.
- Add or update tests.
- Run tests and coverage checks; review the final diff. Aim to achieve a test coverage of 60%.
- Summarize the change, checks run, coverage result, and any remaining limitations.


## Architecture: Hexagonal style

Keep the application organized around ports and adapters:

- **Domain:** Core concepts and business rules. Keep this independent of Spring, HTTP, databases, Docker, and other infrastructure.
- **Application:** Use cases and orchestration. Depend on domain concepts and ports, not concrete infrastructure implementations.
- **Ports:** Interfaces that define what the application needs or exposes. Put them on the application/domain side according to the existing project conventions.
- **Adapters:** Infrastructure integrations, such as Spring MVC controllers, PostgreSQL/JDBC implementations, filesystem access, process execution, and external tools.

Rules:

- Dependencies should point inward: adapters may depend on application/domain code; domain code must not depend on adapters.
- Do not put business logic in controllers, persistence classes, or framework configuration.
- Avoid introducing a framework dependency into the domain layer.
- Keep adapter-specific details behind ports. Prefer constructor injection and small, focused interfaces.
- Follow the repository’s existing package and naming conventions. Do not reorganize unrelated code just to impose a new structure.
- If a change crosses architectural boundaries, explain the boundary and add tests for the affected behavior.

## Java and Spring conventions

- Target Java 21 or newer, as configured by the project.
- Use the Spring Boot version and dependency management already declared in `pom.xml`. Do not upgrade or add dependencies without a clear need.
- Prefer clear, small classes and explicit error handling over broad catch blocks or hidden fallback behavior.
- Do not log passwords, tokens, connection strings containing credentials, or other secrets.
- Keep local-only behavior explicit. Do not expose a server or database to external network interfaces unless the task specifically requires it.
- Do not run destructive database, filesystem, or Git operations without explicit authorization.

## Tests and coverage

- Add or update tests for every behavior change, including relevant error cases.
- Prefer unit tests for domain and application logic; use integration tests for adapter behavior and real framework/database wiring where appropriate.
- The test suite must maintain **at least 60% code coverage**.
- Before finishing, run the project’s tests and coverage checks. Use the configured Maven Wrapper:
  ```powershell
  .\mvnw.cmd clean verify
  ```
- Confirm the coverage report and its measurement scope. If coverage tooling or a 60% verification gate is not configured, do not claim the threshold is met. Report that gap and propose the smallest appropriate build configuration change.
- Do not lower coverage thresholds, exclude production code, or weaken tests just to make the build pass.
- Report the commands run and whether they passed. If a test or coverage check could not be run, say why.

## Git and branches 

- Never push to main. Pushes to main are forbidden.
- Before making changes, inspect the current branch and working tree.
- Make changes on a separate topic branch. If currently on main, create and switch to a new branch before editing or committing.
- Before every push, verify the current branch name. Push only the topic branch, for example:
    ```powershell
    git branch --show-current
    git push -u origin <topic-branch>
    ```
- Never use git push origin main, push a ref to main, or otherwise update the remote main branch.
- Never force-push. No exceptions will be made, ever.
- Do not discard, overwrite, or include unrelated user changes. Inspect git status before staging and committing. 
- Do not commit or push unless asked to do so. If asked to push, push only the current non-main branch. 
