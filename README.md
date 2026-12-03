# homelab-app

The contract every app on Nate's homelab follows, plus the shared build workflow and a starter template.

Homelab side: `nateberkopec/homelab` (`tofu/nomad/apps.tf`, `mise run app-new`, `mise run app-check`).

## The contract

`bin/contract <image>` passes when the image:

1. Has a `homelab.json` in the repo root naming its `port`, `health_path`, `secrets`, `data`, and non-secret `env`, copied into the image label `org.nateberkopec.homelab.contract`. Homelab reads the label to configure the app.
2. Is built for `arm64`.
3. Runs as uid 1000, so it can write to its `/data` volume.
4. Starts with only its declared `env` and secrets set (secrets get placeholder values), listens on `0.0.0.0:<port>`, and answers `GET <health_path>` with 2xx within 60 seconds.

```json
{
  "port": 8080,
  "health_path": "/health",
  "secrets": ["EXA_API_KEY"],
  "data": true,
  "env": {"TZ": "Asia/Tokyo"}
}
```

`data: true` gives the app a persistent, backed-up directory at `/data`. `env` is set in the contract check and in production, so the app must start with exactly these values.

## Build and deploy

App repos call the shared workflow:

```yaml
jobs:
  publish:
    uses: nateberkopec/homelab-app/.github/workflows/publish.yml@<sha> # main
    permissions:
      contents: read
      packages: write
```

It builds the image with the contract label, runs the contract, and on `main` (push or manual run) publishes `ghcr.io/<owner>/<repo>:main` and `:sha-<commit>`. Homelab watches `:main` and deploys new digests within about 5 minutes. App repos hold no homelab credentials.

## Starting a new app

From the homelab repo: `mise run app-new <name>`. It copies `template/`, creates the GitHub repo, waits for the first image, and opens the homelab PR.
