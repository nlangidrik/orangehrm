#!/bin/sh
set -eu

# When /var/www/html is a volume, permissions from image build do not apply.
# Ensure OrangeHRM writable paths are owned by www-data at container start.
if [ "${1:-}" = "apache2-foreground" ] || [ "${1:-}" = "apache2ctl" ]; then
  for p in \
    /var/www/html/lib/confs \
    /var/www/html/src/cache \
    /var/www/html/src/log \
    /var/www/html/src/config
  do
    if [ -e "$p" ]; then
      chown -R www-data:www-data "$p" 2>/dev/null || true
      chmod -R 775 "$p" 2>/dev/null || true
    fi
  done
fi

exec /usr/local/bin/docker-php-entrypoint "$@"

