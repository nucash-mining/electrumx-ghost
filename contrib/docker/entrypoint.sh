#!/bin/sh
# ElectrumX (Ghost) container entrypoint.
# Generates a self-signed leaf cert on first boot if none is mounted;
# mount a real cert over /data/ssl/server.{crt,key} for production.
set -e

if [ ! -f "$SSL_CERTFILE" ] || [ ! -f "$SSL_KEYFILE" ]; then
    echo "No SSL cert found — generating self-signed leaf cert"
    CN="${REPORT_HOST:-electrumx.ghost.local}"
    openssl req -x509 -newkey rsa:2048 -sha256 -days 3650 -nodes \
        -keyout "$SSL_KEYFILE" -out "$SSL_CERTFILE" \
        -subj "/CN=$CN" \
        -addext "basicConstraints=critical,CA:FALSE" \
        -addext "extendedKeyUsage=serverAuth" \
        -addext "subjectAltName=DNS:$CN"
    chmod 600 "$SSL_KEYFILE"
fi

exec python /app/electrumx/electrumx_server
