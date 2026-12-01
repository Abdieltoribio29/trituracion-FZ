FROM php:8.3-apache

RUN apt-get update && apt-get install -y --no-install-recommends \
    git unzip libzip-dev libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) mysqli gd zip \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

COPY bundle_* /tmp/nextra-bundle/
RUN cat /tmp/nextra-bundle/bundle_* | base64 -d > /tmp/app.zip \
    && unzip -q /tmp/app.zip -d /var/www/html \
    && rm -rf /tmp/app.zip /tmp/nextra-bundle \
    && composer install --no-dev --optimize-autoloader --no-interaction \
    && mkdir -p uploads/trituracion/fotos uploads/trituracion/pdfs/versiones \
    && chown -R www-data:www-data /var/www/html/uploads \
    && cp /var/www/html/php-production.ini /usr/local/etc/php/conf.d/nextra.ini

RUN a2enmod rewrite headers

EXPOSE 8080

CMD ["sh","-c","PORT=${PORT:-8080}; sed -i \"s/Listen 80/Listen ${PORT}/\" /etc/apache2/ports.conf; sed -i \"s/<VirtualHost \\*:80>/<VirtualHost *:${PORT}>/\" /etc/apache2/sites-available/000-default.conf; exec apache2-foreground"]
