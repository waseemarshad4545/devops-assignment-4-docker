FROM ubuntu:latest

# Update packages and install NGINX
RUN apt-get update && apt-get install -y nginx && rm -rf /var/lib/apt/lists/*

# Copy index.html to NGINX web root
COPY index.html /var/www/html/index.html

# Copy custom NGINX configuration
COPY mysite.conf /etc/nginx/sites-available/mysite.conf

# Enable mysite.conf and remove default site config
RUN ln -s /etc/nginx/sites-available/mysite.conf /etc/nginx/sites-enabled/mysite.conf \
    && rm -f /etc/nginx/sites-enabled/default

# Expose HTTP port
EXPOSE 80

# Run NGINX in the foreground as Entrypoint
ENTRYPOINT ["nginx", "-g", "daemon off;"]