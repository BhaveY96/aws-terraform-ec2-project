
# Stage 1: Build stage
FROM nginx:alpine AS builder

WORKDIR /usr/share/nginx/html

COPY index.html .
COPY css/ ./css/
COPY js/ ./js/
COPY assets/ ./assets/

# Stage 2: Production runtime
FROM nginx:alpine

RUN rm -rf /usr/share/nginx/html/*

COPY --from=builder /usr/share/nginx/html/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
