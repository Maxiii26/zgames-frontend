FROM node:lts-alpine as builder
WORKDIR /app

RUN rm -rf /usr/share/nginx/html/*
COPY web/ /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]