#!/bin/sh
# build.sh <EasyTier 源码目录>
set -eu
patch="$(cd "$(dirname "$0")" && pwd)/slime.patch"
cd "$1"
patch -p1 -N <"$patch"
rustup target add x86_64-pc-windows-msvc
case "$(uname -s)" in MINGW* | MSYS*) build=build ;; *) build="xwin build" ;; esac
cargo $build --locked --release --target x86_64-pc-windows-msvc \
  -p easytier --bin easytier-core --bin easytier-cli --no-default-features \
  --features cli,ring-crypto,websocket,smoltcp,socks5,kcp,quic,zstd,lzo,upnp,icmp-proxy,management,endpoint-discovery,extended-services,tcp-hole-punch
