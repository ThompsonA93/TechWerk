# Contributing to TechWerk

Thanks for helping out. This guide covers how to set up the project, how we work with Git, and what a change needs before it can be merged.

If you use an AI coding agent, it follows the rules in [AGENTS.md](AGENTS.md).

## Prerequisites

- Git
- JDK 21 or newer
- Docker Desktop (for the PostgreSQL container and the full stack)
- Any IDE of your choice. Maintainer uses IntelliJ and VSCode, so support can be given for these.

You do not need a local Maven install; use the Maven Wrapper (`mvnw` / `mvnw.cmd`).

## Repository layout

```
TechWerk/                 <- repository root
├── compose.yaml          <- app + PostgreSQL stack
├── .env                  <- local credentials (never committed)
├── Documentation/        <- Concept and notes
└── TechWerk/             <- the Maven project (pom.xml, Dockerfile, src/)
```

Run Maven commands from the inner `TechWerk/` folder and Docker Compose commands from the repository root.

## Getting started

1. Create a `.env` file next to `compose.yaml`:

   ```
   DB_NAME=techwerk
   DB_USERNAME=techwerk
   DB_PASSWORD=change-me
   ```

2. Start the stack:

   ```powershell
   docker compose up --build
   ```

3. Open <http://localhost:8080>.

To run the tests without Docker:

```powershell
cd TechWerk
.\mvnw.cmd clean verify
```

> `docker compose down -v` deletes the database volume and all its data. Use it only when you want a clean slate.

## Workflow

1. **Never work on `main`.** Create a topic branch from an up-to-date `main`:

   ```powershell
   git switch main
   git pull
   git switch -c feature/short-description
   ```

   Suggested prefixes: `feature/`, `fix/`, `docs/`, `refactor/`, `test/`.

2. Make small, focused commits. Write messages in the imperative mood, for example `Add exercise import use case`.
3. Do not mix unrelated changes in one branch.
4. Before pushing, check which branch you are on:

   ```powershell
   git branch --show-current
   git push -u origin <topic-branch>
   ```

5. Open a pull request into `main`. Direct pushes to `main` and force-pushes are not allowed.

## Architecture

TechWerk uses a hexagonal (ports and adapters) structure:

- **Domain**: core concepts and rules, with no Spring, HTTP or database code.
- **Application**: use cases that depend on domain code and ports.
- **Adapters**: Spring MVC controllers, JDBC/PostgreSQL, filesystem and other infrastructure.

Dependencies point inward only. Business logic does not belong in controllers, persistence classes or configuration. See [AGENTS.md](AGENTS.md) for the full rules.

## Tests and coverage

- Every behavior change comes with tests, including error cases.
- Unit-test domain and application logic; use integration tests for adapters and real wiring.
- `.\mvnw.cmd clean verify` must pass, and overall coverage must stay at or above **60%**.
- Do not lower thresholds or exclude production code to get a build through.

## Configuration and secrets

- Database settings come from the environment or command-line arguments (`--db.host`, `--db.port`, `--db.name`, `--db.username`, `--db.password`), never from committed files.
- Never commit `.env`, passwords, tokens or connection strings containing credentials, and never log them.
- Keep the app and database local-only. Do not publish additional ports unless a change requires it.

## Pull request checklist

- [ ] Branch is a topic branch, not `main`
- [ ] Change is small and focused
- [ ] Tests added or updated
- [ ] `.\mvnw.cmd clean verify` passes locally
- [ ] Coverage is at least 60%
- [ ] No secrets or unrelated files included
- [ ] Docs updated if behavior or setup changed

## Questions

Open an issue or ask in the pull request.