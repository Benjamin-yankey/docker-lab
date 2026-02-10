.PHONY: build run stop clean logs test scan

build:
	docker build -t flask-app:latest .

build-prod:
	docker build -f Dockerfile.prod -t flask-app:prod .

run:
	docker run -d -p 5000:5000 \
		--env-file .env \
		--name flask-app \
		--security-opt=no-new-privileges:true \
		--cap-drop=ALL \
		--read-only \
		--tmpfs /tmp \
		flask-app:latest

run-compose:
	docker-compose up -d

stop:
	docker stop flask-app || true
	docker rm flask-app || true

stop-compose:
	docker-compose down

clean:
	docker stop flask-app || true
	docker rm flask-app || true
	docker rmi flask-app:latest || true

logs:
	docker logs -f flask-app

logs-compose:
	docker-compose logs -f

test:
	@echo "Testing endpoints..."
	@curl -s http://localhost:5000
	@echo "\n\nHealth check:"
	@curl -s http://localhost:5000/health
	@echo "\n\nInfo:"
	@curl -s http://localhost:5000/info
	@echo "\n\nAPI Data:"
	@curl -s http://localhost:5000/api/data

scan:
	@echo "Scanning for vulnerabilities..."
	docker scout cves flask-app:latest || echo "Install Docker Scout for vulnerability scanning"
