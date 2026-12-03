FROM python:3.11-slim

WORKDIR /app

# Install dependencies separately so Docker can cache this layer.
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

EXPOSE 8080

CMD ["python", "app.py"]

# docker images
# docker ps
# docker ps -a
# docker build -t myapp:1.0 .
# docker run -d -p 8080:8080 myapp:1.0
# docker stop CONTAINER_NAME
# docker rm CONTAINER_NAME
# docker rmi IMAGE_NAME
# docker logs CONTAINER_NAME

# docker-compose.yml
# version: "3.8"
# services:
#  db:
#  image: mysql:8.0
#  container_name: kabale_mysql
#  environment:
#  MYSQL_ROOT_PASSWORD: StrongRootPass123
#  volumes:
#  - db_data:/var/lib/mysql
#  restart: always
#  web:
#  image: your-web-app:latest
#  container_name: kabale_web
#  ports:
#  - "80:80"
#  depends_on:
#  - db
#  restart: always
# volumes:
#  db_data:


# FROM python:3.11-slim
# # Set the working directory inside the container
# WORKDIR /app
# # Copy the dependency file first (for better layer caching)
# COPY requirements.txt .
# # Install the Python dependencies
# RUN pip install --no-cache-dir -r requirements.txt
# # Copy the rest of the application source code
# COPY . .
# # Expose the port the application listens on
# EXPOSE 8080
# # Command to start the application
# CMD ["python", "app.py"]


# .github/workflows/ci.yml (Python example)
# name: Continuous Integration
# on:
#  push:
#  branches: [ main, master ]
# jobs:
#  test:
#  runs-on: ubuntu-latest
#  steps:
#  - name: Checkout code
#  uses: actions/checkout@v4
#  - name: Set up Python
#  uses: actions/setup-python@v5
#  with:
#  python-version: "3.11"
#  - name: Install dependencies
#  run: |
#  python -m pip install --upgrade pip
#  pip install -r requirements.txt
#  - name: Run tests
#  run: |
#  pytest


# docker build -t results-app:1.0 .

# docker images

# docker image ls

# docker run -d -p 5000:5000 --name results-container results-app:1.0

# docker stop results-container
# docker rm results-container

# docker rm -f results-container

# kubectl get nodes
# kubectl get pods
# kubectl get deployments
# kubectl get services
# kubectl apply -f deployment.yml
# kubectl delete -f deployment.yml
# kubectl describe pod POD_NAME
# kubectl logs POD_NAME