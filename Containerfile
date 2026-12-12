ARG PHP_VERSION=8.6
ARG XHGUI_VERSION=0.26.0

FROM ghcr.io/perftools/xhgui:${XHGUI_VERSION} AS xhgui

FROM php:${PHP_VERSION}

COPY --from=xhgui /var/www/xhgui /var/www/xhgui

USER root

COPY /rootfs/ /

WORKDIR /var/www/xhgui/webroot

ENV XHGUI_SAVE_HANDLER="pdo"
ENV XHGUI_PDO_DSN="sqlite:/tmp/xhgui.sqlite3"

ENTRYPOINT ["php", "-S", "0.0.0.0:80"]

EXPOSE 80
