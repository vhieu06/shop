# Dùng PHP 8.2 kèm Apache
FROM php:8.2-apache

# Cài các extension cần thiết cho Laravel
RUN docker-php-ext-install pdo pdo_mysql

# Cài Composer
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Sao chép code Laravel vào container
COPY . /var/www/html

WORKDIR /var/www/html

# Cài thư viện Laravel
RUN composer install --no-dev --optimize-autoloader

# Thiết lập quyền cho storage & bootstrap/cache
RUN chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
RUN chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

# Bật mod_rewrite cho Laravel routes
RUN a2enmod rewrite
COPY ./vhost.conf /etc/apache2/sites-available/000-default.conf

EXPOSE 80

CMD ["apache2-foreground"]
