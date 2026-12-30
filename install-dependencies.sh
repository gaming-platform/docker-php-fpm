#!/usr/bin/env bash

set -e

apt-get update
apt-get upgrade --yes
apt-get install --yes \
    curl

curl -sSf https://packages.sury.org/php/README.txt | bash

apt-get install --yes --no-install-recommends \
    acl \
    gettext \
    nginx \
    php8.6-cli \
    php8.6-fpm \
    php8.6-apcu \
    php8.6-curl \
    php8.6-dom \
    php8.6-intl \
    php8.6-mbstring \
    php8.6-mysql \
    php8.6-sockets \
    php8.6-sqlite3 \
    php8.6-zip \
    php8.6-protobuf

if [ "$environment" = "development" ]
then
    apt-get install --yes --no-install-recommends \
        inotify-tools \
        unzip \
        php8.6-xdebug

    curl \
        https://raw.githubusercontent.com/composer/getcomposer.org/76a7060ccb93902cd7576b67264ad91c8a2700e2/web/installer \
        --output installer

    php installer --install-dir=/usr/local/bin --filename=composer --version=2.11.4
    rm installer
else
    apt-get purge --yes \
        curl
fi

apt-get autoremove --yes
apt-get clean
rm -rf /var/lib/apt/lists/*

ln -s /usr/sbin/php-fpm8.6 /usr/sbin/php-fpm
