.. image:: https://travis-ci.org/spesmilo/electrumx.svg?branch=master
    :target: https://travis-ci.org/spesmilo/electrumx
.. image:: https://coveralls.io/repos/github/spesmilo/electrumx/badge.svg
    :target: https://coveralls.io/github/spesmilo/electrumx

.. image:: docs/ghost-logo.jpg
    :width: 120px
    :alt: Ghost
    :align: center

==========================================
ElectrumX for Ghost (GHOST)
==========================================

  :Licence: MIT
  :Language: Python (>= 3.8)
  :Original Author: Neil Booth

ElectrumX server for `Ghost <https://github.com/ghost-coin/ghost-core>`_.
Ghost is a Particl-lineage chain — 112-byte block headers and
cold-staking / CT / RingCT output types that vanilla ElectrumX cannot
deserialize. This fork carries the Ghost coin class and the Particl-style
transaction deserializer (``DeserializerGhost``), verified against
ghost-core v0.23.1.0.

Quickstart (Docker)
===================

Run a fully-synced, unpruned ``ghostd`` with ``server=1`` and ``txindex=1``,
then::

    cd contrib/docker
    # edit DAEMON_URL (RPC user/pass) in docker-compose.yml
    docker compose up -d --build

TCP 50001 / SSL 50002 / WSS 50004 open once the first index sync completes
(several hours). A self-signed certificate is generated on first boot; mount
a real one over ``/data/ssl/server.{crt,key}`` for production.

Quickstart (bare metal, Python 3.8–3.10)::

    python3 -m venv venv && ./venv/bin/pip install -e .
    COIN=Ghost NET=mainnet \
    DAEMON_URL="http://user:pass@127.0.0.1:51725/" \
    DB_DIRECTORY=/path/to/db \
    SERVICES="tcp://:50001,rpc://127.0.0.1:8000" \
    ./venv/bin/python ./electrumx_server

Full installation guide (systemd, GhostVault integration):
`docs/ElectrumxServerInstallation.md <docs/ElectrumxServerInstallation.md>`_.

Lineage: `spesmilo/electrumx <https://github.com/spesmilo/electrumx>`_ →
`tecnovert/electrumx <https://github.com/tecnovert/electrumx>`_ (Particl
support) → this repository (Ghost).

ElectrumX allows users to run their own Electrum server. It connects to your
full node and indexes the blockchain, allowing efficient querying of the history of
arbitrary addresses. The server can be exposed publicly, and joined to the public network
of servers via peer discovery. As of May 2020, a significant chunk of the public
Electrum server network runs ElectrumX.

Documentation
=============

See `readthedocs <https://electrumx-spesmilo.readthedocs.io/>`_.

