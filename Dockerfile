# syntax=docker/dockerfile:1
# Port of getpaseo/paseo .github/workflows/desktop-release.yml (job publish-linux)
# from the x64 GitHub runner to a native linux/arm64 container.
FROM ubuntu:22.04 AS build
ARG PASEO_REF=v0.19.1
ARG PASEO_VERSION=0.19.1
ARG NODE_VERSION=22.22.1
ENV DEBIAN_FRONTEND=noninteractive \
    ONNXRUNTIME_NODE_INSTALL=skip \
    EP_GH_IGNORE_TIME=true \
    USE_SYSTEM_FPM=true \
    NODE_OPTIONS=--max-old-space-size=8192

# build tools; ruby/fpm because electron-builder ships no arm64 fpm (deb/rpm targets);
# rpm = rpmbuild for the rpm target (same as the workflow's "apt-get install rpm")
RUN apt-get update && apt-get install -y --no-install-recommends \
      build-essential python3 git curl ca-certificates xz-utils pkg-config \
      rpm ruby ruby-dev libarchive-tools squashfs-tools libfontconfig1 \
      libvips-dev fakeroot dpkg-dev \
    && gem install --no-document fpm \
    && rm -rf /var/lib/apt/lists/*

# Node 22 (workflow: actions/setup-node 22), official arm64 tarball
RUN curl -fsSL https://nodejs.org/dist/v${NODE_VERSION}/node-v${NODE_VERSION}-linux-arm64.tar.xz \
    | tar -xJ -C /usr/local --strip-components=1

WORKDIR /src
RUN git clone --depth 1 --branch ${PASEO_REF} https://github.com/getpaseo/paseo.git .

# workflow: "Install JS dependencies"
RUN node scripts/npm-retry.mjs ci

# workflow: "Set desktop package version from tag"
RUN DESKTOP_VERSION=${PASEO_VERSION} node -e "const fs=require('fs');const p='packages/desktop/package.json';const j=JSON.parse(fs.readFileSync(p,'utf8'));j.version=process.env.DESKTOP_VERSION;fs.writeFileSync(p,JSON.stringify(j,null,2)+'\n')"

# workflow: "Build desktop release" (--x64 -> --arm64, no publish, no smoke test)
RUN npm run build:desktop -- --publish never --linux --arm64

RUN cd packages/desktop/release && sha256sum * 2>/dev/null | grep -v '/$' > SHA256SUMS-desktop-linux-arm64.txt || true

FROM scratch AS artifacts
COPY --from=build /src/packages/desktop/release/ /
