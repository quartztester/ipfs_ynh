The Web UI is at `https://your.domain/webui/` (admins only by default,
adjust the `ipfs.main` permission to share it).

Installing at the **root of a dedicated (sub)domain** is strongly
recommended: the Web UI talks to the RPC API at `https://your.domain/api/v0`.
If you installed under a sub-folder, the UI loads but shows the node as
offline: open *Settings > API addresses* and set the API URL to
`https://your.domain/yourpath/api/v0` (and the gateway URL to
`https://your.domain/yourpath/gwipfs`). The setting persists in the browser.
