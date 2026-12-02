## Tuning the node

The two storage limits are app settings, editable in the YunoHost admin
under *Apps > IPFS > Settings*, or with:

```bash
sudo yunohost app config set ipfs repo_size_limit_gb -v 20
sudo yunohost app config set ipfs disk_write_speed_kbps -v 2048
```

How each limit is enforced:

 - **Disk write speed** (`disk_write_speed_kbps`): hard limit from systemd's
   per-service IO controller (`IOWriteBandwidthMax` on the data directory's
   device). Writes only; reads are not capped.
 - **Repository size** (`repo_size_limit_gb`): two layers. Kubo's automatic
   GC (daemon runs with `--enable-gc`, `Datastore.StorageGCWatermark=80`)
   reclaims *unpinned* blocks once the datastore grows past 80% of the
   limit. Pinned data is never collected, so the hard backstop is the
   unit's `DiskWriteSpaceQuota` — which is only enforced when the
   filesystem hosting the data dir is mounted with user quotas
   (`usrquota`); otherwise it is accepted and ignored by systemd.
   Short version: without filesystem quotas, treat the size limit as a cap
   on *unpinned* data, not an absolute wall.

The daemon is configured like any Kubo node, with the `ipfs` binary as the
app user:

```bash
sudo -u ipfs env IPFS_PATH=/home/yunohost.app/ipfs ipfs config --json <Key> '<value>'
sudo systemctl restart ipfs
```

Useful knobs (see the [config docs](https://github.com/ipfs/kubo/blob/master/docs/config.md)):

 - `Reprovider.Interval` and `AcceleratedDHTClient` control how aggressively
   the node re-announces pins to the DHT (the main RAM/CPU cost).
 - `Swarm.ConnMgr` bounds the number of open connections.
 - `ipfs repo gc` reclaims space from unpinned data; schedule it from the
   YunoHost admin cron UI if you pin and unpin a lot.

## Low-power machines

On servers with less than 4 GB of RAM the repository was initialized with
the `lowpower` profile. `ipfs init` refuses to run on an existing repo; the
supported way to switch profiles is to remove the app (keeping the data
dir), then reinstall, or hand-edit the `Profile` list in `config` with the
equivalent settings.

## Serving content over HTTPS (public gateway)

The HTTP gateway stays on `127.0.0.1:<gateway_port>` (`ynh app setting-get`
or `ipfs config Addresses.Gateway`). To expose read-only content, add a
drop-in nginx snippet and open the matching permission, e.g. for the root
of the app domain:

```nginx
# /etc/nginx/conf.d/<domain>.d/ipfs-gateway.conf
location /ipfs/ { proxy_pass http://127.0.0.1:8080/ipfs/; include proxy_params; }
location /ipns/ { proxy_pass http://127.0.0.1:8080/ipns/; include proxy_params; }
```

```bash
sudo yunohost user permission add ipfs.guests -d <domain> --url /ipfs/ --add-status visitors
sudo yunohost user permission add ipfs.guests -d <domain> --url /ipns/ --add-status visitors
sudo yunohost tools regen-conf nginx
```

Anyone reaching those URLs can make your node fetch content, so treat this
as a deliberate trade-off.

## Sub-folder installs

The Web UI defaults to `https://domain/api/v0`. Under a sub-folder, set the
API address in the Web UI (*Settings > API addresses*) to
`https://domain/subpath/api/v0`; it persists in the browser.
