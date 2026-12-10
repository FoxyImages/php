# Docker PHP image

A minimal Ubuntu image based on `phusion/baseimage` with PHP from `ppa:ondrej/php`.

## Supported tags and respective `Dockerfile` links for CLI

 * [`8.6-cli`, `8.6`, `8`, `8-cli`, `cli`, `latest` (*8.6/cli/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.6/cli/Dockerfile)
 * [`8.5-cli`, `8.5` (*8.5/cli/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.5/cli/Dockerfile)
 * [`8.4-cli`, `8.4` (*8.4/cli/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.4/cli/Dockerfile)
 * [`8.3-cli`, `8.3` (*8.3/cli/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.3/cli/Dockerfile)
 * [`8.2-cli`, `8.2` (*8.2/cli/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.2/cli/Dockerfile)

## Supported tags and respective `Dockerfile` links for FPM

 * [`8.6-fpm`, `8-fpm`, `fpm` (*8.6/fpm/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.6/fpm/Dockerfile)
 * [`8.5-fpm` (*8.5/fpm/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.5/fpm/Dockerfile)
 * [`8.4-fpm` (*8.4/fpm/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.4/fpm/Dockerfile)
 * [`8.3-fpm` (*8.3/fpm/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.3/fpm/Dockerfile)
 * [`8.2-fpm` (*8.2/fpm/Dockerfile*)](https://github.com/FoxyImages/php-fpm/blob/master/8.2/fpm/Dockerfile)

## PHP packages installed for `cli`

 * bcmath
 * bz2
 * cli
 * curl
 * gd
 * gmp
 * imap
 * intl
 * imagick
 * json
 * mbstring
 * mysql
 * opcache
 * pgsql
 * readline
 * redis
 * soap
 * sodium
 * sqlite3
 * xml
 * zip

## Additional packages installed for `fpm`

 * fpm

## APT packages added

 * curl
 * git
 * unzip

## FrankenPHP (PHP 8.4)

The production runtime is based on the official FrankenPHP ZTS image, not the Ubuntu FPM image. It runs as www-data on port 8080 in classic mode. Set APP_DOCUMENT_ROOT (default /app/www), TRUSTED_PROXIES (default 127.0.0.1) and optionally APP_CRONTAB to an absolute crontab path. The crontab runs as the application user using Supercronic; no host cron is necessary. A failed web or scheduler process terminates the container. Jobs should be idempotent and use distributed locking if multiple replicas are deployed. /healthz is a liveness check only. No production credentials should be baked into the image.

Build locally: `docker build -f 8.4/frankenphp/Dockerfile -t sunfoxcz/php:8.4-frankenphp .`

The GitHub workflow verifies builds and publishes the GHCR image on master or manual dispatch from master. The existing CLI/FPM Docker Hub publishing process is unchanged.
