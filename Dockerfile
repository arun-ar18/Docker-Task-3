FROM nginx:alpine

LABEL maintainer="Arun AR"
LABEL description="Custom Nginx Docker Image"

COPY website/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
