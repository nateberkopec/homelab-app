# __APP__

Runs on the homelab at https://__HOSTNAME__.tail6cc978.ts.net.

```bash
mise deps
mise run serve      # http://127.0.0.1:8080
mise run contract   # build the image and check the homelab contract
```

Pushes to `main` publish `ghcr.io/nateberkopec/__APP__:main`; homelab deploys it within about 5 minutes. The contract is in [nateberkopec/homelab-app](https://github.com/nateberkopec/homelab-app). Secrets come from the `Homelab/__APP__` 1Password item.
