# Docker Flask App - Security Best Practices

## Setup

1. **Create environment file:**
   ```bash
   cp .env.example .env
   # Edit .env and add your secrets
   ```

2. **Build the image:**
   ```bash
   docker build -t flask-app .
   ```

3. **Run the container:**
   ```bash
   docker run -d -p 5000:5000 --env-file .env flask-app
   ```

## Security Measures Implemented

- ✅ Non-root user in container
- ✅ Read-only filesystem
- ✅ Secrets via environment variables
- ✅ `.gitignore` prevents committing secrets
- ✅ `.dockerignore` excludes sensitive files
- ✅ Pinned dependency versions
- ✅ Minimal base image (slim)
- ✅ No cache for pip installs

## Makefile Commands

```bash
make build        # Build the Docker image
make run          # Run container with security flags
make stop         # Stop and remove container
make logs         # View container logs
make test         # Test all endpoints
make scan         # Scan for vulnerabilities
make run-compose  # Run with docker-compose
```

## Cleanup Commands

**Stop and remove specific container:**
```bash
make stop
```

**Remove all Docker containers and images:**
```bash
# Stop all containers
docker stop $(docker ps -aq)

# Remove all containers
docker rm $(docker ps -aq)

# Remove all images
docker rmi $(docker images -q)

# Complete cleanup (all in one)
docker stop $(docker ps -aq) && docker rm $(docker ps -aq) && docker rmi $(docker images -q)

# Nuclear option - remove everything including volumes
docker system prune -a --volumes -f
```

## Important

**NEVER commit:**
- `.env` files
- `*.key`, `*.pem` files
- Any credentials or tokens

If you've already committed secrets, rotate them immediately and use `git filter-repo` or BFG Repo-Cleaner to remove from history.
