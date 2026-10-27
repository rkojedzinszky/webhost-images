ARG BASE

FROM ${BASE} AS ssh

LABEL org.opencontainers.image.authors "Richard Kojedzinszky <richard@kojedz.in>"
LABEL org.opencontainers.image.source https://github.com/rkojedzinszky/webhost-images

COPY assets-ssh/ /

RUN /setup

FROM ssh AS static-base

COPY assets-static /

RUN /setup

CMD ["/usr/sbin/httpd", "-DFOREGROUND", "-T"]

FROM static-base AS static

USER 8080

FROM static-base AS php

ARG PHPVERSION

# PHP settings configurable via environment
# These defaults differ from packaged php.ini: PHP_POST_MAX_SIZE (32M vs 8M) and
# PHP_UPLOAD_MAX_FILESIZE (20M vs 2M).
ENV PHP_POST_MAX_SIZE=32M \
    PHP_UPLOAD_MAX_FILESIZE=20M \
    PHP_MAX_EXECUTION_TIME=30 \
    PHP_MAX_INPUT_TIME=60 \
    PHP_MAX_INPUT_VARS=1000 \
    PHP_MEMORY_LIMIT=128M \
    PHP_DEFAULT_SOCKET_TIMEOUT=60 \
    PHP_DATE_TIMEZONE=UTC

COPY assets-php/ /

RUN /setup ${PHPVERSION}

USER 8080
