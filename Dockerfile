ARG PHP_VERSION=8.2
FROM php:$PHP_VERSION-cli-alpine

RUN apk add git zip unzip autoconf make g++ oniguruma-dev

RUN curl -sS https://getcomposer.org/installer | php \
    && mv composer.phar /usr/local/bin/composer

RUN docker-php-ext-install mbstring

WORKDIR /package

RUN adduser -D -g '' dev

RUN chown dev -R /package

USER dev

COPY --chown=dev composer.json ./

ARG LARAVEL=10
ARG SCOUT=10
ARG TYPESENSE=5
RUN composer require laravel/framework:^$LARAVEL.0 laravel/scout:^$SCOUT.0 typesense/typesense-php:^$TYPESENSE.0

COPY --chown=dev . .

RUN composer test
