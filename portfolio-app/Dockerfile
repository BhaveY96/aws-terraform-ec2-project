
# Stage 1: Build stage
FROM nginx:1.28-alpine AS builder

WORKDIR /usr/share/nginx/html

COPY index.html .
COPY favicon.svg .
COPY css/ ./css/
COPY js/ ./js/

# Stage 2: Production stage
FROM nginx:1.28-alpine

RUN rm -rf /usr/share/nginx/html/*

COPY --from=builder /usr/share/nginx/html/ /usr/share/nginx/html/

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
