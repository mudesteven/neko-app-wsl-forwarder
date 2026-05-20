# neko-app-wsl-forwarder

Simple no-Docker app sharing from WSL using xpra HTML5.

This repo provides:
- `scripts/xapp-share`: low-level xpra launcher (binds LAN + ZeroTier IPs)
- `scripts/neko-app`: ergonomic wrapper command (`neko-app chromium ...`)
- `scripts/neko-app-install-global.sh`: installs `neko-app` globally to `/usr/local/bin`

## Why

Use a Neko-like "open app in browser" workflow, but expose apps running directly in WSL instead of Docker containers.

## Quick install

```bash
sudo apt-get update
sudo apt-get install -y xpra xauth

sudo install -m 0755 scripts/xapp-share /usr/local/bin/xapp-share
sudo install -m 0755 scripts/neko-app /usr/local/bin/neko-app
```

Or with helper:

```bash
sudo install -m 0755 scripts/neko-app-install-global.sh /usr/local/bin/neko-app-install-global.sh
sudo /usr/local/bin/neko-app-install-global.sh
```

## Usage

Start app (daemon mode):

```bash
neko-app chromium --new-window https://www.kaggle.com/
```

Check sessions:

```bash
neko-app status
```

Stop session:

```bash
neko-app stop --display :103
```

Show logs:

```bash
neko-app logs --display :103
```

## Notes

- Default auth is disabled (`--no-auth` behavior) for trusted/private networks.
- Binds to detected private LAN + ZeroTier addresses.
- Chromium/Chrome get isolated per-display profiles to avoid "Opening in existing browser session" immediate exits.
- Uses xpra HTML endpoint (`http://<ip>:<port>/`).
