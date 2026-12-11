# TechWerk

TechWerk is a local-first workbench for practicing software engineering and database systems.

The project is still **work in progress**.

## Setup

| Tool | Version |
|---|---:|
| Java JDK | 21 or newer |
| Docker Desktop | 4 or newer |
| PostgreSQL | 16 or newer, if running it outside Docker |


- The following documentation is written for Windows OS, for Linux just revert the slashes.
- Each command is prefixed with the given paths, make sure to mind that when running from terminal.

## Run the application with Docker
Run the compose-stack to setup database and application in the background.
```sh
\TechWerk> docker compose up -d --build
```
Visit `localhost:8080`



## Develop locally
Most configurations are set within the .env file located in `\Techwerk`. Adjust as deemed necessary.

Run the database of the compose stack and link IDE to connect with this db.
```sh
\TechWerk> docker compose --env-file .\TechWerk\.env up -d db
```

Then clean and compile the latest changes inside the Java project.
```sh
\TechWerk\TechWerk> .\mvnw.cmd clean spring-boot:run
```

### Stop the services
```sh
\TechWerk\> docker compose --env-file .\TechWerk\.env down
```


## Troubleshooting

- If the app cannot connect to PostgreSQL, confirm the database container is healthy with docker compose ps.
- If port 5432 or 8080 is already in use, stop the conflicting service or change the port mapping in compose.yaml.
- To view database logs, run docker compose logs db.
