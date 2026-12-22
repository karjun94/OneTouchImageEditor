#!/bin/bash
# Run on the server with sudo, after copying deploy/site and deploy/film-look.conf to /tmp/film-look/.
# Backs up the tools nginx config, and restores it if the new one does not pass nginx -t.
set -euo pipefail
IN=/tmp/film-look; DEST=/var/www/tools/film; SITE=/etc/nginx/sites-available/tools; SNIP=/etc/nginx/snippets/film-look.conf
STAMP=$(date +%Y%m%d-%H%M%S)

rm -rf "$DEST.new"; mkdir "$DEST.new"
install -o root -g root -m 644 "$IN"/site/* "$DEST.new"/      # root owns it, so the web server account cannot write
chmod 755 "$DEST.new"
rm -rf "$DEST.old"; [ -d "$DEST" ] && mv "$DEST" "$DEST.old"
mv "$DEST.new" "$DEST"; rm -rf "$DEST.old"

mkdir -p /var/backups/film-look
cp -p "$SITE" "/var/backups/film-look/tools.$STAMP"
[ -f "$SNIP" ] && cp -p "$SNIP" "/var/backups/film-look/snippet.$STAMP"
install -o root -g root -m 644 "$IN/film-look.conf" "$SNIP"
grep -q 'snippets/film-look.conf' "$SITE" || sed -i '0,/^    root \/var\/www\/tools;/s||    include /etc/nginx/snippets/film-look.conf;\n    root /var/www/tools;|' "$SITE"

if nginx -t; then systemctl reload nginx; echo "deployed; backup /var/backups/film-look/tools.$STAMP"
else
  cp -p "/var/backups/film-look/tools.$STAMP" "$SITE"
  if [ -f "/var/backups/film-look/snippet.$STAMP" ]; then cp -p "/var/backups/film-look/snippet.$STAMP" "$SNIP"; else rm -f "$SNIP"; fi
  echo "nginx rejected the config: previous one restored, not reloaded"; exit 1
fi
rm -rf "$IN"
