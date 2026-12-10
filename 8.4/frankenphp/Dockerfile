FROM dunglas/frankenphp:1-php8.4-trixie
LABEL org.opencontainers.image.authors="tomas@jacik.cz"

ARG TARGETARCH
ARG SUPERCRONIC_VERSION=v0.2.52

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends locales tzdata tini curl unzip git libcap2-bin; \
    printf '%s\n' 'en_US.UTF-8 UTF-8' 'cs_CZ.UTF-8 UTF-8' > /etc/locale.gen; \
    locale-gen; \
    rm -rf /var/lib/apt/lists/*; \
    case "$TARGETARCH" in \
        amd64) checksum=e618162b8c48b42027460defcfebf68349011c99c65e263a9965623a035be48f ;; \
        arm64) checksum=24b5a952bd025cb4d49f900b9c68e3d7c525e155296b08457cb9bc6514be2a1d ;; \
        *) echo "Unsupported architecture: $TARGETARCH" >&2; exit 1 ;; \
    esac; \
    curl -fsSL "https://github.com/aptible/supercronic/releases/download/$SUPERCRONIC_VERSION/supercronic-linux-$TARGETARCH" -o /tmp/supercronic; \
    echo "$checksum  /tmp/supercronic" | sha256sum -c -; \
    install -m 0755 /tmp/supercronic /usr/local/bin/supercronic; \
    rm /tmp/supercronic

RUN install-php-extensions \
    bcmath bz2 gd gmp intl mbstring mysqli opcache pdo_mysql pdo_pgsql pgsql pdo_sqlite redis soap zip

COPY --from=composer:2 /usr/bin/composer /usr/local/bin/composer

ENV TZ=Europe/Prague LANG=cs_CZ.UTF-8 LC_ALL=cs_CZ.UTF-8
RUN set -eux; \
    cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini"; \
    setcap -r /usr/local/bin/frankenphp; \
    mkdir -p /app /config/caddy /data/caddy; \
    chown www-data:www-data /config/caddy /data/caddy
COPY image/frankenphp/php.ini /usr/local/etc/php/conf.d/90-sunfox.ini
COPY image/frankenphp/Caddyfile /etc/caddy/Caddyfile
COPY --chmod=0755 image/frankenphp/entrypoint.sh /usr/local/bin/sunfox-entrypoint

WORKDIR /app
USER www-data
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s CMD curl -fsS http://127.0.0.1:8080/healthz || exit 1

ENTRYPOINT ["/usr/bin/tini", "-g", "--", "/usr/local/bin/sunfox-entrypoint"]
CMD ["frankenphp", "run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
