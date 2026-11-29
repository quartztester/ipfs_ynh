Kubo is the reference implementation of the IPFS protocol: a peer-to-peer
daemon that stores and serves content-addressed data.

This package runs a full Kubo node on your server. It exposes:

 - The IPFS Web UI (status, file browser, pinning, peer map) at `/webui/`,
   protected by the YunoHost single sign-on.
 - The RPC API at `/api/v0`, behind the same SSO, for tools such as
   `ipfs` running on your laptop against this node.
 - The libp2p swarm listener on a dedicated TCP/UDP port (4001 by default),
   which other IPFS peers connect to. Port-forwarding it improves the
   reachability of your node.

The HTTP gateway and the RPC API themselves are bound to localhost only.

Pinned data accumulates in `/home/yunohost.app/$app`. Backups include the
node identity, the configuration and the pins, but **not** the block data
itself: content-addressed blocks are meant to be re-fetched from the network
after a restore. A restore on a fresh server will therefore re-download
whatever is still reachable.
