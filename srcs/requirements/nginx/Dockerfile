FROM debian:bookworm

RUN apt-get update && apt-get install -y \
    nginx \
    openssl

# Create SSL folder
RUN mkdir -p /etc/nginx/ssl

# Generate SSL certificate (required for 42 Inception)
RUN openssl req -x509 -nodes -days 365 -newkey rsa:2048 \
    -keyout /etc/nginx/ssl/nginx.key \
    -out /etc/nginx/ssl/nginx.crt \
    -subj "/C=MA/ST=KH/L=KH/O=42/OU=student/CN=localhost"

# Copy nginx config
COPY conf/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]
