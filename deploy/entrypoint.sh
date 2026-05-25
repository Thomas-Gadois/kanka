#!/bin/sh
set -e

# Détecter si les assets ont changé en comparant un hash de l'image
IMAGE_HASH=$(cat /var/www/html/public_baked/.image_hash 2>/dev/null || echo "none")
VOLUME_HASH=$(cat /var/www/html/public/.image_hash 2>/dev/null || echo "")

if [ "$IMAGE_HASH" != "$VOLUME_HASH" ]; then
    echo "Mise à jour des assets publics (image: $IMAGE_HASH)..."
    cp -a /var/www/html/public_baked/. /var/www/html/public/
    echo "Assets mis à jour."
fi

# Permissions correctes sur storage
chown -R www-data:www-data /var/www/html/storage /var/www/html/bootstrap/cache
chmod -R 775 /var/www/html/storage /var/www/html/bootstrap/cache

exec "$@"
