# Use lightweight PHP-FPM Alpine image
FROM php:8.2-fpm-alpine

# Install required packages for building extensions and Nginx + Supervisor
RUN apk add --no-cache nginx supervisor \
    && apk add --no-cache --virtual .build-deps $PHPIZE_DEPS mariadb-dev

# Enable MySQL extensions
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Clean up build dependencies to keep image small
RUN apk del .build-deps

# Copy website files
COPY site/ /var/www/html/
RUN chown -R www-data:www-data /var/www/html

# Copy Nginx configuration
COPY nginx/nginx.conf /etc/nginx/nginx.conf

# Supervisor config to start both PHP-FPM and Nginx
RUN mkdir -p /etc/supervisor.d

COPY supervisord/supervisord.ini /etc/supervisor.d/supervisord.ini
# Expose web port
EXPOSE 80

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor.d/supervisord.ini"]

