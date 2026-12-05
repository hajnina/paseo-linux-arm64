# Paseo for Linux arm64 (aarch64) — unofficial nightly builds

Nightly **Linux arm64** desktop builds of [Paseo](https://github.com/getpaseo/paseo), built from the latest upstream `main`.

Upstream currently publishes Linux desktop packages for x86_64 only ([getpaseo/paseo#12137](https://github.com/getpaseo/paseo/issues/12137) asks for arm64). Until that exists, this repository fills the gap. It contains no Paseo source: a single GitHub Actions workflow ([`.github/workflows/nightly.yml`](.github/workflows/nightly.yml)) fetches upstream, builds it natively on a GitHub arm64 runner, and publishes the packages as releases here.

> **Unofficial community build.** Not affiliated with or endorsed by the Paseo authors. Paseo is Apache-2.0; see upstream for its license and trademarks. Nightlies are built from `main`, so expect rough edges. Please report arm64-specific problems here and everything else upstream.

## Download

Go to **[Releases](../../releases/latest)** and pick a package:

| File | For |
|---|---|
| `Paseo-arm64.AppImage` | any distro, no install: `chmod +x Paseo-arm64.AppImage && ./Paseo-arm64.AppImage` |
| `Paseo-<version>-arm64.deb` | Debian, Ubuntu, Raspberry Pi OS: `sudo apt install ./Paseo-*.deb` |
| `Paseo-<version>-aarch64.rpm` | Fedora, openSUSE, RHEL-family: `sudo dnf install ./Paseo-*.rpm` |
| `Paseo-<version>-arm64.tar.gz` | portable archive |
| `SHA256SUMS.txt` | checksums: `sha256sum -c SHA256SUMS.txt --ignore-missing` |

Version numbers look like `0.19.20261206`: upstream `major.minor`, then the build date, so each nightly is newer than the last.

## Devices this is for

Any 64-bit ARM (aarch64) machine running a glibc Linux distribution with a desktop (X11 or Wayland):

- **Snapdragon X (Elite/Plus) laptops** running Linux (e.g. Ubuntu, Fedora): Lenovo Yoga Slim 7x / ThinkPad T14s Gen 6, Dell XPS 13, Microsoft Surface, ASUS Vivobook S 15, HP OmniBook, etc.
- **Apple Silicon Macs running Asahi Linux**
- **Raspberry Pi 4 / 5 / 500** and other Pi-class boards on a 64-bit OS
- **Rockchip / other ARM SBCs and laptops**: Orange Pi 5, Rock 5, Pine64 Pinebook Pro / PineTab, Radxa, Khadas, etc.
- **NVIDIA Jetson, DGX Spark / Grace** workstations
- **Ampere Altra, AWS Graviton, Oracle Ampere A1** and similar ARM servers or cloud VMs with a remote desktop

It is **not** for 32-bit ARM (armv7, e.g. Pi OS 32-bit), x86_64 (use the [official builds](https://github.com/getpaseo/paseo/releases)), or musl distributions such as Alpine.

Status: the build is produced by CI from unmodified upstream source plus the two changes listed below. Tell us in an issue which hardware you ran it on and whether it worked.

## What this build changes from upstream

1. `publish.owner/repo` in `packages/desktop/electron-builder.yml` is pointed at **this** repository, so the baked-in `app-update.yml` makes the app's auto-updater check *these* releases (`latest-linux-arm64.yml`) instead of upstream's x86_64 ones.
2. The package version is set to `<major>.<minor>.<YYYYMMDD>` so nightlies order correctly.

Nothing else is patched. Smoke tests and code signing from upstream's release pipeline are not run.

## Build it yourself (Docker, on an arm64 machine)

```bash
./build.sh            # artifacts land in ./out
```

`Dockerfile` ports upstream's `desktop-release.yml` Linux job to a native arm64 container; override the source with `--build-arg PASEO_REF=<tag-or-branch> --build-arg PASEO_VERSION=<x.y.z>`.

## Release policy

A scheduled run (03:17 UTC) builds upstream `main` and publishes `nightly-<date>-<sha>` if that upstream commit has not been released yet. The newest 14 releases are kept. You can also run the workflow manually from the Actions tab, optionally with another upstream branch/tag.

The files in this repository (workflow, Dockerfile, README) are Apache-2.0, see [LICENSE](LICENSE).
