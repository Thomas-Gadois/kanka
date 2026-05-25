#!/bin/sh
set -e

# Initialiser le répertoire public depuis l'image au premier démarrage
if [ ! -f /var/www/html/public/index.php ]; then
    echo "Initialisation du répertoire public..."
    cp -a /var/www/html/public_baked/. /var/www/html/public/
fi

# Garantir les permissions correctes sur storage à chaque démarrage
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

exec "$@"
