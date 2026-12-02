#!/bin/bash

#=================================================
# COMMON VARIABLES AND CUSTOM HELPERS
#=================================================

# (Re)apply the settings that depend on YunoHost-provided resources
# (ports, domain). Safe to re-run at install/upgrade/restore time with the
# service stopped.
_ipfs_configure() {
    # RPC API and local gateway stay on loopback; only the swarm port is
    # meant to be reachable from other IPFS peers.
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config --json Addresses.API \
        "[\"/ip4/127.0.0.1/tcp/$port_api\",\"/ip6/::1/tcp/$port_api\"]"
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config --json Addresses.Gateway \
        "[\"/ip4/127.0.0.1/tcp/$port_gateway\",\"/ip6/::1/tcp/$port_gateway\"]"
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config --json Addresses.Swarm \
        "[\"/ip4/0.0.0.0/tcp/$port\",\"/ip6/::/tcp/$port\",\"/ip4/0.0.0.0/udp/$port/quic-v1\",\"/ip6/::/udp/$port/quic-v1\"]"

    # The Web UI is served from this same domain, but Kubo answers RPC POSTs
    # with a 403 unless the browser's Origin is listed here.
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config --json API.HTTPHeaders.Access-Control-Allow-Origin \
        "[\"https://$domain\"]"
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config --json API.HTTPHeaders.Access-Control-Allow-Methods \
        "[\"POST\",\"PUT\"]"

    # Storage cap companion to the systemd unit limits: auto-GC (daemon runs
    # with --enable-gc) triggers below StorageMax, reclaiming *unpinned*
    # blocks only. Pinned data is kept and relies on the unit's
    # DiskWriteSpaceQuota for a hard stop.
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config Datastore.StorageMax "${repo_size_limit_gb:-10}GB"
    ynh_exec_as_app env IPFS_PATH="$data_dir" "$install_dir/ipfs" config Datastore.StorageGCWatermark 80
}
