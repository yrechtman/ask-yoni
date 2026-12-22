#!/bin/sh
# Install in /etc/letsencrypt/renewal-hooks/deploy/ so nginx loads new certs.
set -eu

case "${RENEWED_LINEAGE:-}" in
    /etc/letsencrypt/live/askyoni.fyi|/etc/letsencrypt/live/yoni.fyi)
        /usr/sbin/nginx -t -q
        systemctl reload nginx
        ;;
esac
