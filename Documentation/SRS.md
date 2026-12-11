- [TechWerk — Software Specification](#techwerk--software-specification)
  - [Purpose \& Scope](#purpose--scope)
    - [Core Objectives](#core-objectives)
  - [System Architecture](#system-architecture)
  - [Functional Requirements](#functional-requirements)
    - [Exercise Pack \& Task Management](#exercise-pack--task-management)
    - [Task Runners](#task-runners)
    - [Exercise Data Contract](#exercise-data-contract)
    - [API \& Web Contract](#api--web-contract)
  - [Non-Functional Requirements](#non-functional-requirements)


# TechWerk — Software Specification

Document Path: `/doc/specification.md`  
Version: 0.1.0-draft  
Last Updated: December 11, 2026  
Target Artifact: Local-first Java workstation application (`localhost`)

## Purpose & Scope
Codelab-DSE is a local-first, interactive learning and lab execution environment built in Java and accessed via a browser at `http://127.0.0.1:<port>`. It bridges live classroom instruction with self-paced, hands-on engineering exercises across Software Engineering, Database Systems (PostgreSQL), Java, Virtualization & Containerization, and Local AI Engineering.

### Core Objectives
- Zero Cloud Hosting Cost: Run entirely on the learner's local machine with zero server hosting fees, account signups, or external cloud database quotas.
- Authentic Execution: Execute real SQL queries against PostgreSQL, compile and test real Java solutions, verify local container/infrastructure states, and interact with local LLMs rather than relying on mocked outputs.
- Curriculum Alignment & Autonomy: Support live lectures and apprentice cohorts while allowing alumni and independent learners to continue practicing offline with versioned exercise packs.
- Modular Extensibility: Separate the core HTTP/UI runner and progress store from pluggable task runners and external content packs.


## System Architecture
Codelab-DSE follows a modular monolith architecture packaged as a runnable Java application with an embedded HTTP server and static web UI.

- Loopback-Only Network Binding: The embedded web server binds strictly to 127.0.0.1 (default port 8080, automatically incrementing or configurable via --port / CODELAB_PORT on collision).
- Process Isolation for Student Code: Student Java code and test harnesses execute in a separate child JVM process with strict wall-clock timeouts and heap limits (-Xmx), preventing infinite loops or System.exit() calls from terminating the Codelab server.
- Ephemeral / Transactional Database State: SQL tasks run inside isolated schemas or rolled-back transactions (or disposable Testcontainers/local Postgres databases) seeded per task run so exercises remain deterministic and repeatable.
- Content-Engine Decoupling: Exercise definitions live outside the compiled application binary inside structured Exercise Packs, allowing new courses and modules to be added without recompiling Java sources.


## Functional Requirements

### Exercise Pack & Task Management
- Pack Discovery: On startup, the application scans configured pack directories (./packs by default) and indexes valid exercise packs and tasks.
- Task Metadata: Each task defines an ID, module/topic, difficulty, title, Markdown instructions, starter artifacts, hints, and runner configuration.
- Progress Persistence: Learner attempts, submission timestamps, pass/fail status, and saved drafts persist locally in a lightweight embedded database (e.g., SQLite or H2 file store) under ~/.codelab-dse/progress.db.
- Export & Reset: Learners can reset individual task state or export a portable JSON progress report if they choose to share completion status with an instructor.

### Task Runners
- mcq: Single-choice, multi-select, and ordered-step questions with immediate per-option rationale feedback.
- sql-postgres: Loads DDL/seed scripts into an isolated PostgreSQL schema, executes learner SQL, and compares result sets, row counts, ordering, or schema constraints against expected assertions.
- java-junit: Writes learner source files to a temporary workspace, compiles via javac/build tool, and runs JUnit 5 test suites in a timed child process, returning structured compiler diagnostics and test pass/fail output.
- infra-container: Verifies local container/virtualization tasks (e.g., running Docker containers, exposed ports, network reachability, or compose service health).
- local-llm: Connects to a configurable local inference endpoint (e.g., http://127.0.0.1:11434) to evaluate prompt-engineering tasks, structured JSON outputs, or provide Socratic hints without external cloud APIs.

### Exercise Data Contract
```
packs/
└── dse-foundations-2026/
    ├── pack.json
    └── tasks/
        ├── 01-acid-isolation/
        │   ├── task.json
        │   └── prompt.md
        ├── 02-postgres-window-functions/
        │   ├── task.json
        │   ├── prompt.md
        │   ├── seed.sql
        │   └── verify.sql
        └── 03-java-repository-pattern/
            ├── task.json
            ├── prompt.md
            ├── starter/UserRepository.java
            └── tests/UserRepositoryTest.java
```
`task.json` Layout:
```json
{
  "id": "dse-02-window-functions",
  "title": "Ranking Top Telemetry Readings per Sensor",
  "category": "Database Systems",
  "runner": "sql-postgres",
  "difficulty": "intermediate",
  "estimatedMinutes": 15,
  "tags": ["postgresql", "window-functions", "cte"],
  "promptFile": "prompt.md",
  "config": {
    "seedFile": "seed.sql",
    "verifyFile": "verify.sql",
    "orderSensitive": true,
    "timeoutSeconds": 5
  },
  "hints": [
    "Consider partitioning by sensor_id before ordering by recorded_at descending.",
    "DENSE_RANK() and ROW_NUMBER() behave differently when timestamps tie."
  ]
}
```

### API & Web Contract
- GET /api/health — Reports server status, active port, and detected local capabilities (JDK version, PostgreSQL connectivity, Docker availability, local LLM reachability).
- GET /api/packs — Lists available exercise packs with learner completion counts.
- GET /api/tasks/{taskId} — Returns task prompt, starter code/SQL, hints, and last saved draft.
- POST /api/tasks/{taskId}/run — Executes a dry run (e.g., runs learner SQL query and returns result table preview, or compiles Java without grading).
- POST /api/tasks/{taskId}/submit — Runs full verification assertions, records outcome in progress.db, and returns structured diagnostics.
- POST /api/tasks/{taskId}/reset — Restores starter files and clears task draft state.

## Non-Functional Requirements
- Startup Time: Embedded HTTP server ready and browser-accessible within < 2 seconds on a standard developer laptop.
- Execution Safety & Stability:
    - Default execution timeout of 5s for SQL queries and 10s for Java compilation + JUnit execution.
    - Temporary build directories cleaned up automatically after each run.
- Portability: Targets Java 21 LTS (or newer) across Linux, macOS, and Windows without OS-specific shell assumptions.
- Graceful Degradation: Missing optional tools (e.g., Docker or Ollama not installed) disable only the dependent runners while keeping mcq, java-junit, and sql-postgres (or embedded fallback) operational.
