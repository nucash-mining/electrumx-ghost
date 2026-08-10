# ElectrumX for Ghost (GHOST) — Particl-lineage chain (112-byte headers,
# cold-staking / CT / RingCT output types, custom tx format).
# Based on tecnovert/electrumx (Particl) with Ghost coin support.
#
# Required ghostd flags: server=1, txindex=1 (unpruned node).

FROM python:3.10-slim

LABEL description="ElectrumX (Ghost / GHOST)"

RUN apt-get update && apt-get install -y --no-install-recommends \
        gcc g++ libleveldb-dev libsnappy-dev openssl \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app/electrumx
COPY . .
RUN pip install --no-cache-dir -e .

RUN mkdir -p /data/electrumx /data/ssl
COPY contrib/docker/entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

EXPOSE 50001 50002 50004 8000
ENV COIN=Ghost \
    NET=mainnet \
    DB_DIRECTORY=/data/electrumx \
    SSL_CERTFILE=/data/ssl/server.crt \
    SSL_KEYFILE=/data/ssl/server.key \
    SERVICES=tcp://:50001,ssl://:50002,wss://:50004,rpc://127.0.0.1:8000 \
    ALLOW_ROOT=true \
    CACHE_MB=800 \
    MAX_SESSIONS=1000
VOLUME ["/data"]
ENTRYPOINT ["/entrypoint.sh"]
