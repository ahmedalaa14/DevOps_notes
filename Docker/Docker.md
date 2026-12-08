# Docker Notes & Commands

---

## Table of Contents

- [What is Docker?](#what-is-docker)
- [Docker Basics](#docker-basics)
- [Images](#images)
- [Containers](#containers)
- [Dockerfile](#dockerfile)
- [Docker Compose](#docker-compose)
- [Volumes & Storage](#volumes--storage)
- [Networking](#networking)
- [Registry & Hub](#registry--hub)
- [Multi-stage Builds](#multi-stage-builds)
- [Docker Swarm](#docker-swarm)
- [Best Practices](#best-practices)
- [Troubleshooting](#troubleshooting)

---


## What is Docker?

Docker is a platform that uses containerization technology to package applications and their dependencies into lightweight, portable containers that can run consistently across different environments.

**Key Concepts:**
- **Container:** A lightweight, standalone package that includes everything needed to run an application
- **Image:** A read-only template used to create containers
- **Dockerfile:** A text file with instructions to build Docker images
- **Registry:** A storage and distribution system for Docker images

---

## Docker Basics

### Installation & Setup
```bash
# Install Docker (Ubuntu/Debian)
sudo apt update
sudo apt install docker.io
sudo systemctl start docker
sudo systemctl enable docker

# Add user to docker group (avoid using sudo)
sudo usermod -aG docker $USER
```

### Basic Commands
- `docker version` — Show Docker version information
- `docker info` — Display system-wide information
- `docker help` — Get help on Docker commands

---

## Images

### Image Management
- `docker images` — List all local images
- `docker pull <image>` — Download an image from registry
- `docker push <image>` — Upload an image to registry
- `docker build -t <name> .` — Build image from Dockerfile
- `docker rmi <image>` — Remove an image
- `docker tag <source> <target>` — Tag an image

### Image Inspection
- `docker inspect <image>` — Display detailed information about an image
- `docker history <image>` — Show image layer history

---

## Containers

### Container Lifecycle
- `docker run <image>` — Create and start a container
- `docker run -d <image>` — Run container in detached mode
- `docker run -it <image>` — Run container interactively
- `docker start <container>` — Start a stopped container
- `docker stop <container>` — Stop a running container
- `docker restart <container>` — Restart a container
- `docker rm <container>` — Remove a container

### Container Information
- `docker ps` — List running containers
- `docker ps -a` — List all containers (including stopped)
- `docker logs <container>` — View container logs
- `docker inspect <container>` — Display detailed container information
- `docker stats` — Display real-time container resource usage

### Container Interaction
- `docker exec -it <container> bash` — Execute interactive bash in running container
- `docker attach <container>` — Attach to a running container
- `docker cp <container>:<path> <host-path>` — Copy files between container and host

---

## Dockerfile

### Basic Dockerfile Structure
```dockerfile
# Use base image
FROM ubuntu:20.04

# Set maintainer
LABEL maintainer="your-email@example.com"

# Set working directory
WORKDIR /app

# Copy files
COPY . /app

# Install dependencies
RUN apt-get update && apt-get install -y python3 python3-pip

# Install Python packages
RUN pip3 install -r requirements.txt

# Expose port
EXPOSE 8000

# Set environment variables
ENV ENVIRONMENT=production

# Define entry point
ENTRYPOINT ["python3"]
CMD ["app.py"]
```

### Dockerfile Instructions
- `FROM` — Base image
- `RUN` — Execute commands during build
- `COPY` — Copy files from host to image
- `ADD` — Copy files (with additional features like URL/tar extraction)
- `WORKDIR` — Set working directory
- `EXPOSE` — Document port usage
- `ENV` — Set environment variables
- `ARG` — Define build-time variables
- `ENTRYPOINT` — Configure container executable
- `CMD` — Default command/arguments
- `VOLUME` — Create mount points
- `USER` — Set user for subsequent instructions

---

## Docker Compose

### Basic docker-compose.yml
```yaml
version: '3.8'

services:
  web:
    build: .
    ports:
      - "8000:8000"
    volumes:
      - .:/app
    environment:
      - DEBUG=1
    depends_on:
      - db

  db:
    image: postgres:13
    environment:
      POSTGRES_DB: myapp
      POSTGRES_USER: user
      POSTGRES_PASSWORD: password
    volumes:
      - postgres_data:/var/lib/postgresql/data

volumes:
  postgres_data:
```

### Compose Commands
- `docker-compose up` — Start all services
- `docker-compose up -d` — Start services in detached mode
- `docker-compose down` — Stop and remove containers
- `docker-compose build` — Build all services
- `docker-compose logs` — View logs for all services
- `docker-compose ps` — List running services
- `docker-compose exec <service> <command>` — Execute command in service


---

## Volumes & Storage

### Volume Types
- **Named Volumes:** Managed by Docker
- **Bind Mounts:** Host directory mounted into container
- **tmpfs Mounts:** Temporary filesystem in memory

### Volume Commands
- `docker volume ls` — List volumes
- `docker volume create <name>` — Create a volume
- `docker volume inspect <name>` — Inspect volume details
- `docker volume rm <name>` — Remove volume

### Volume Usage
```bash
# Named volume
docker run -v myvolume:/data <image>

# Bind mount
docker run -v /host/path:/container/path <image>

# Read-only mount
docker run -v /host/path:/container/path:ro <image>
```

---

## Networking

### Network Types
- **bridge** — Default network driver
- **host** — Remove network isolation
- **none** — Disable networking
- **overlay** — Multi-host networking

### Network Commands
- `docker network ls` — List networks
- `docker network create <name>` — Create network
- `docker network inspect <name>` — Inspect network
- `docker network connect <network> <container>` — Connect container to network

### Port Mapping
```bash
# Map container port to host
docker run -p 8080:80 <image>

# Map to specific host interface
docker run -p 127.0.0.1:8080:80 <image>
```

---

## Registry & Hub

### Docker Hub
- `docker login` — Log in to Docker Hub
- `docker logout` — Log out from Docker Hub
- `docker search <term>` — Search Docker Hub for images

### Private Registry
```bash
# Run local registry
docker run -d -p 5000:5000 --name registry registry:2

# Tag image for private registry
docker tag <image> localhost:5000/<image>

# Push to private registry
docker push localhost:5000/<image>
```

---

## Multi-stage Builds

```dockerfile
# Build stage
FROM node:16 AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install
COPY . .
RUN npm run build

# Production stage
FROM nginx:alpine
COPY --from=builder /app/dist /usr/share/nginx/html
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

---

## Docker Swarm

### Swarm Management
- `docker swarm init` — Initialize swarm mode
- `docker swarm join <token>` — Join swarm as worker
- `docker node ls` — List swarm nodes
- `docker service create` — Create a service
- `docker service ls` — List services
- `docker service scale <service>=<replicas>` — Scale service

---

## Best Practices

### Security
- Use official base images
- Don't run as root user
- Scan images for vulnerabilities
- Use multi-stage builds to reduce image size
- Keep secrets out of images

### Performance
- Minimize layer count
- Use .dockerignore to exclude unnecessary files
- Leverage build cache
- Use specific image tags, not 'latest'

### Example .dockerignore
```
node_modules
npm-debug.log
.git
.gitignore
README.md
.env
.nyc_output
coverage
.coverage
```

---

## Troubleshooting

### Common Issues
- **Container exits immediately:** Check logs with `docker logs <container>`
- **Port already in use:** Use different port or stop conflicting service
- **Permission denied:** Check file permissions or use correct user
- **Out of space:** Clean up with `docker system prune`

### Cleanup Commands
- `docker system prune` — Remove unused data
- `docker container prune` — Remove stopped containers
- `docker image prune` — Remove unused images
- `docker volume prune` — Remove unused volumes
- `docker network prune` — Remove unused networks

### Debugging
```bash
# Debug container that won't start
docker run -it --entrypoint /bin/bash <image>

# Check resource usage
docker stats

# Inspect container processes
docker exec <container> ps aux
```

---

**Notes:**
- Always use specific image versions in production
- Regularly update base images for security patches
- Monitor container resource usage
- Use health checks in production deployments
- Keep containers stateless when possible