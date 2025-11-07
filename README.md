## Running with Docker

This project is containerized using Docker and can be run easily with Docker Compose. The setup uses Node.js version `22.13.1-slim` and exposes port `3000` for the application.

### Requirements
- Docker
- Docker Compose

### Build and Run

1. Build and start the service:
   ```sh
   docker compose up --build
   ```
   This will build the image using the provided `Dockerfile` and start the `js-app` service.

2. The application will be available on port `3000`.

### Configuration
- No environment variables are required by default. If you need to set any, you can create a `.env` file and uncomment the `env_file` line in `docker-compose.yml`.
- No external services or persistent volumes are required for this setup.

### Notes
- The container runs as a non-root user for security.
- The default command starts the app with `node src/index.js`.
- If you need to change the exposed port, update both the `EXPOSE` line in the `Dockerfile` and the `ports` mapping in `docker-compose.yml`.

got this issue for git.. have raised a ticket with git for thesame
<img width="2940" height="1912" alt="image" src="https://github.com/user-attachments/assets/3ff0de63-3ead-4435-83f5-419391abba03" />
