# Docker Task 3 – Custom Nginx Deployment

## Project Overview

This project demonstrates how to create a custom Nginx Docker image, deploy it using Docker Compose, and configure a bind mount for persistent website content.

The application is deployed locally and on an AWS EC2 instance.

## Technologies Used

- AWS EC2
- Docker
- Docker Compose
- Nginx
- Docker Hub
- Linux Ubuntu

## Project Structure

```text
Docker-Task-3/
├── Dockerfile
├── docker-compose.yml
├── README.md
├── website/
│   └── index.html
└── screenshots/
    ├── 1_Custom_Nginx_Website.png
    ├── 2_Custom_Docker_Image.png
    ├── 3_Running_Nginx_Container.png
    ├── 4_Docker_Compose_Configuration.png
    ├── 5_Bind_Mount_Verification.png
    ├── 6_HTTP_Response_Verification.png
    ├── 7_Docker_Compose_Build.png
    ├── 8_EC2_Nginx_Container.png
    ├── 9_EC2_Bind_Mount.png
    ├── 10_EC2_HTTP_Response.png
    └── 11_EC2_Public_Website.png
```

## Implementation Steps

### 1. Create Custom Nginx Docker Image

Created a Dockerfile using the official Nginx Alpine image and copied the custom website files into the Nginx web directory.

### 2. Build the Docker Image

```bash
docker compose build
```

### 3. Configure Docker Compose

Configured Docker Compose with:
- Custom Docker image
- Port mapping: `8082:80`
- Container name: `custom-nginx-container`
- Bind mount: `/var/opt/nginx:/usr/share/nginx/html:ro`
- Restart policy: `unless-stopped`

### 4. Deploy Locally

```bash
docker compose up -d
```

Local application URL:

http://localhost:8082

### 5. Configure Bind Mount

Host directory:

```text
/var/opt/nginx
```

Container directory:

```text
/usr/share/nginx/html
```

The bind mount is configured as read-only.

### 6. Push Image to Docker Hub

Docker Hub repository:

https://hub.docker.com/r/arunar86/custom-nginx

Image:

```text
arunar86/custom-nginx:latest
```

Push command:

```bash
docker push arunar86/custom-nginx:latest
```

### 7. Deploy on AWS EC2

Pulled the custom image from Docker Hub onto the EC2 instance.

```bash
sudo docker pull arunar86/custom-nginx:latest
```

Created the bind mount directory:

```bash
sudo mkdir -p /var/opt/nginx
```

Configured Docker Compose on EC2 using port `8083:80`.

Started the application:

```bash
sudo docker compose up -d
```

### 8. Verify Deployment

Check running containers:

```bash
sudo docker ps
```

Verify bind mount:

```bash
sudo docker inspect custom-nginx-task3 --format '{{json .Mounts}}'
```

Verify HTTP response:

```bash
curl -I http://localhost:8083
```

The application returned:

```text
HTTP/1.1 200 OK
```

## Deployment URLs

**Local Application:**

http://localhost:8082

**AWS EC2 Application:**

http://13.60.229.241:8083

**Docker Hub Image:**

https://hub.docker.com/r/arunar86/custom-nginx

## Screenshots

Screenshots of the Docker image build, container deployment, Docker Compose configuration, bind mount verification, HTTP response, and AWS EC2 deployment are available in the `screenshots/` directory.

## Result

Successfully created a custom Nginx Docker image, deployed it using Docker Compose, configured the required bind mount at `/var/opt/nginx`, published the image to Docker Hub, and deployed the application on AWS EC2.

**Project Status: Completed Successfully.**


