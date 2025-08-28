# Hello World — Node.js in Docker

A minimal Node.js server that says "Hello, World!" and runs in Docker.

## Run with Docker

```bash
docker build -t hello-node .
docker run --rm -p 3000:3000 hello-node
# Open http://localhost:3000
```

## Or with Docker Compose

```bash
docker compose up --build
# Open http://localhost:3000
```

## Project structure

```
.
├── Dockerfile
├── README.md
├── docker-compose.yml
├── package.json
├── server.js
└── .dockerignore
```
