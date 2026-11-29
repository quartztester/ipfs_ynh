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
}
