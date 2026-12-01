FROM php:8.3-apache

RUN apt-get update && apt-get install -y --no-install-recommends \
    git unzip libzip-dev libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install -j$(nproc) mysqli gd zip \
    && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

COPY bundle_00 bundle_02 bundle_03 bundle_04 bundle_05 bundle_06 bundle_07 bundle_09 bundle_10 bundle_11 bundle_12 \
     fix_01a fix_01b fix08_0 fix08_1 fix08_2 fix08_3 /tmp/nextra-bundle/

RUN cat \
    /tmp/nextra-bundle/bundle_00 \
    /tmp/nextra-bundle/fix_01a \
    /tmp/nextra-bundle/fix_01b \
    /tmp/nextra-bundle/bundle_02 \
    /tmp/nextra-bundle/bundle_03 \
    /tmp/nextra-bundle/bundle_04 \
    /tmp/nextra-bundle/bundle_05 \
    /tmp/nextra-bundle/bundle_06 \
    /tmp/nextra-bundle/bundle_07 \
    /tmp/nextra-bundle/fix08_0 \
    /tmp/nextra-bundle/fix08_1 \
    /tmp/nextra-bundle/fix08_2 \
    /tmp/nextra-bundle/fix08_3 \
    /tmp/nextra-bundle/bundle_09 \
    /tmp/nextra-bundle/bundle_10 \
    /tmp/nextra-bundle/bundle_11 \
    /tmp/nextra-bundle/bundle_12 \
    | base64 -d > /tmp/app.zip \
    && unzip -q /tmp/app.zip -d /var/www/html \
    && rm -rf /tmp/app.zip /tmp/nextra-bundle \
    && composer install --no-dev --optimize-autoloader --no-interaction \
    && mkdir -p uploads/trituracion/fotos uploads/trituracion/pdfs/versiones \
    && chown -R www-data:www-data /var/www/html/uploads \
    && cp /var/www/html/php-production.ini /usr/local/etc/php/conf.d/nextra.ini

COPY health /var/www/html/health

RUN a2enmod rewrite headers

EXPOSE 8080

CMD ["sh","-c","PORT=${PORT:-8080}; sed -i \"s/Listen 80/Listen ${PORT}/\" /etc/apache2/ports.conf; sed -i \"s/<VirtualHost \\*:80>/<VirtualHost *:${PORT}>/\" /etc/apache2/sites-available/000-default.conf; exec apache2-foreground"]
