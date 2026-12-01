# PHP 8.4 so Buildkite `composer install` matches Drupal/Civi platform.php >= 8.4
FROM composer:2.8
RUN apk --no-cache add patch freetype-dev libjpeg-turbo-dev libpng-dev icu-dev && docker-php-ext-configure gd \
  --with-freetype \
  --with-jpeg \
  && docker-php-ext-install bcmath \
  && docker-php-ext-install gd \
  && docker-php-ext-install intl \
  && docker-php-ext-install mysqli
WORKDIR /app
ENTRYPOINT ["/docker-entrypoint.sh"]
CMD ["composer"]
