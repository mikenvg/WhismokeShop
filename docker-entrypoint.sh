#!/bin/sh
set -eu

data_dir=$(dirname "$WHIS_MOKE_DATA_FILE")
mkdir -p "$data_dir"

if [ ! -e "$WHIS_MOKE_DATA_FILE" ]; then
    : "${WHIS_MOKE_ADMIN_PASSWORD:?Define WHIS_MOKE_ADMIN_PASSWORD con al menos 12 caracteres en Dokploy}"
    php /var/www/html/api/setup.php
fi

chown www-data:www-data "$data_dir" "$WHIS_MOKE_DATA_FILE"
chmod 0770 "$data_dir"
chmod 0660 "$WHIS_MOKE_DATA_FILE"

exec apache2-foreground