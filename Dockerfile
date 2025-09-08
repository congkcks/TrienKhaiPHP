# Dockerfile for PHP + Apache
FROM php:8.2-apache

# Copy source code to /var/www/html
COPY src/ /var/www/html/

# Enable Apache mod_rewrite (optional, for pretty URLs)
RUN a2enmod rewrite

# Set working directory
WORKDIR /var/www/html

# Expose port 80
EXPOSE 80

# Start Apache in foreground
CMD ["apache2-foreground"]
