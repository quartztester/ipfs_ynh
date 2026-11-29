An IPFS node shares disk space, bandwidth and CPU with the public peer-to-
peer network, and the amount of stored data grows with whatever you pin.
Upstream recommends 6 GB RAM for optimal performance; on machines under
4 GB this package initializes the node with the `lowpower` profile, which
trades re-announcement speed for a smaller footprint. The repository data
is not included in backups or safety-backups-before-upgrade.
