<p align="center">
  <img src="assets/icon.png" width="112" alt="Paseo arm64 logo">
</p>

<h1 align="center">Paseo for Linux arm64</h1>

<p align="center">
  Unofficial nightly <a href="https://github.com/getpaseo/paseo">Paseo</a> desktop builds for 64-bit ARM (aarch64) Linux.<br>
  Built from upstream <code>main</code>. Upstream ships Linux for x86_64 only (<a href="https://github.com/getpaseo/paseo/issues/12137">#12137</a>).
</p>

<p align="center">
  <a href="../../releases/latest"><img alt="Latest release" src="https://img.shields.io/github/v/release/hajnina/paseo-linux-arm64?style=flat-square&color=555555&label=release&cacheSeconds=3600"></a>
  <a href="../../releases"><img alt="Downloads" src="https://img.shields.io/github/downloads/hajnina/paseo-linux-arm64/total?style=flat-square&color=8a8a8a&label=downloads&cacheSeconds=3600"></a>
  <a href="../../actions/workflows/nightly.yml"><img alt="Nightly build" src="https://img.shields.io/github/actions/workflow/status/hajnina/paseo-linux-arm64/nightly.yml?style=flat-square&label=nightly&color=555555&cacheSeconds=3600"></a>
  <img alt="Platform" src="https://img.shields.io/badge/linux-arm64%20%7C%20aarch64-8a8a8a?style=flat-square">
  <a href="LICENSE"><img alt="License" src="https://img.shields.io/badge/license-Apache--2.0-555555?style=flat-square"></a>
</p>

<p align="center">
  <a href="../../releases/latest/download/Paseo-arm64.AppImage"><img alt="Download AppImage" src="https://img.shields.io/badge/Download-AppImage-555555?style=for-the-badge&logo=linux&logoColor=white"></a>
  <a href="../../releases/latest"><img alt="Download deb" src="https://img.shields.io/badge/Download-.deb-8a8a8a?style=for-the-badge&logo=debian&logoColor=white"></a>
  <a href="../../releases/latest"><img alt="Download rpm" src="https://img.shields.io/badge/Download-.rpm-8a8a8a?style=for-the-badge&logo=fedora&logoColor=white"></a>
</p>

<p align="center"><a href="https://hajnina.github.io/paseo-linux-arm64/">Website</a> · <a href="../../releases">All releases</a></p>

---

**For:** Snapdragon X laptops, Raspberry Pi 4/5, Asahi Linux (Apple Silicon), ARM boards (Orange Pi, Rock 5, Jetson), Ampere/Graviton servers.

```bash
chmod +x Paseo-arm64.AppImage && ./Paseo-arm64.AppImage   # AppImage
sudo apt install ./Paseo-*.deb                            # Debian / Ubuntu / Raspberry Pi OS
sudo dnf install ./Paseo-*.rpm                            # Fedora
```

**Rendering:** builds from this repo start with Chromium's GPU compositing off (`--disable-gpu-compositing`), because on Snapdragon X + Wayland it made text look ghosted and doubled. To opt out, run with `PASEO_ELECTRON_FLAGS=` (empty); to use your own flags, set `PASEO_ELECTRON_FLAGS` to them. Applies from the first nightly built after this change.

---

**Credit:** all of it is [getpaseo/paseo](https://github.com/getpaseo/paseo) (Apache-2.0). This only repackages their code for arm64 and is not affiliated with them. It's a best-effort workflow Claude cooked up in 5 minutes: if anything is off, [open an issue](../../issues/new) and one of my Claudes will go brr at it.
