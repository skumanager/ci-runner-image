# ci-runner-image

A container image for self-hosted GitHub Actions runners managed by
[Actions Runner Controller](https://github.com/actions/actions-runner-controller).

It is GitHub's official [`actions-runner`](https://github.com/actions/runner/pkgs/container/actions-runner)
image plus a small set of Ubuntu packages, so that jobs which expect common build tools on the runner
work without a setup step:

| Added | For |
|---|---|
| `gh` (from GitHub's apt repository) | GitHub CLI calls in workflow steps |
| `git`, `jq`, `curl`, `unzip`, `python3` | general workflow steps |
| `zstd` | `actions/cache` compression |
| `build-essential` (`gcc`, `g++`, `make`), `pkg-config` | native builds (CGO, `go test -race`) |
| `libgtk-3-dev`, `libwebkit2gtk-4.1-dev` | GTK / WebKitGTK desktop builds |

The image contains no secrets and no source code.

## Image

`ghcr.io/skumanager/ci-runner-image:<commit sha>`, also tagged `latest`. Pin the commit sha in your
runner configuration, not `latest`.

Base image: Ubuntu 22.04 (from `actions-runner`). GitHub-hosted `ubuntu-*` runners may be newer.

## Build and check locally

```
docker build -t ci-runner-image:local .
./verify.sh ci-runner-image:local
```

Every pull request builds the image and runs `verify.sh`. Pushes to `main` also publish it. Dependabot
keeps the base image and the workflow's actions up to date.
