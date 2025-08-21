FROM php:8.3-fpm

WORKDIR /var/www/html

RUN docker-php-ext-install pdo pdo_mysql
RUN pecl install redis-6.2.0 \
    && docker-php-ext-enable redis