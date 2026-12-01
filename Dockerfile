FROM php:8.4-apache

ENV WHIS_MOKE_DATA_FILE=/var/lib/whismoke/store.json

WORKDIR /var/www/html
COPY index.html tienda.html contacto.html /var/www/html/
COPY assets/ /var/www/html/assets/
COPY api/ /var/www/html/api/
COPY media/ /var/www/html/media/
COPY docker-entrypoint.sh /usr/local/bin/whismoke-entrypoint

RUN chmod 0755 /usr/local/bin/whismoke-entrypoint \
    && mkdir -p /var/lib/whismoke \
    && chown www-data:www-data /var/lib/whismoke

EXPOSE 80

ENTRYPOINT ["/usr/local/bin/whismoke-entrypoint"]