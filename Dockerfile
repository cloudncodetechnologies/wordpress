# Base image with PHP and Apache
FROM php:8.2-apache

# Enable Apache mod_rewrite (needed for pretty permalinks)
RUN a2enmod rewrite

# Install dependencies for WordPress
RUN docker-php-ext-install mysqli pdo pdo_mysql && docker-php-ext-enable mysqli

# Copy your WordPress files into Apache document root
COPY . /var/www/html/

# Set proper permissions
RUN chown -R www-data:www-data /var/www/html \
    && chmod -R 755 /var/www/html

# Expose Apache port
EXPOSE 80

# Start Apache
CMD ["apache2-foreground"]

