#!/bin/bash
# Builds FFmpeg with BtbN's scripts and environment, swapping in older NVIDIA
# headers. Needs Linux, git and Docker.
#
#   bash build/ffmpeg.sh linux64|linuxarm64 <output folder>
set -euo pipefail

target=${1:?target: linux64 or linuxarm64}
mkdir -p "${2:?output folder}"
out=$(cd "$2" && pwd)
# shellcheck source=versions.env
source "$(dirname "$0")/versions.env"
image_var=IMAGE_$target
digest=${!image_var:?no build environment pinned for $target}

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

git clone -q https://github.com/BtbN/FFmpeg-Builds.git "$work/scripts"
git -C "$work/scripts" checkout -q --detach "$BTBN_COMMIT"

# BtbN's script builds whatever a branch holds today, so add a checkout of the
# pinned commit after its clone.
sed -i "s/^    cd ffmpeg\$/    cd ffmpeg\n    git checkout --detach $FFMPEG_COMMIT/" "$work/scripts/build.sh"
grep -q "git checkout --detach $FFMPEG_COMMIT" "$work/scripts/build.sh" ||
	{ echo "build.sh changed: the FFmpeg commit was not pinned" >&2; exit 1; }

# The name their script looks for. It is made here, on top of their image.
repo=ffmpeg-builds/ffmpeg-builds
name=ghcr.io/$repo/$target-gpl-shared

mkdir "$work/image"
cat >"$work/image/Dockerfile" <<EOF
FROM $name@$digest
RUN rm -rf /opt/ffbuild/include/ffnvcodec /opt/ffbuild/lib/pkgconfig/ffnvcodec.pc \\
 && git clone https://github.com/FFmpeg/nv-codec-headers.git /tmp/nvcodec \\
 && git -C /tmp/nvcodec checkout --detach $NVCODEC_COMMIT \\
 && make -C /tmp/nvcodec PREFIX=/opt/ffbuild install \\
 && rm -rf /tmp/nvcodec \\
 && grep -E '^#define NVENCAPI_MAJOR_VERSION +${NVENC_API%.*}\$' /opt/ffbuild/include/ffnvcodec/nvEncodeAPI.h \\
 && grep -E '^#define NVENCAPI_MINOR_VERSION +${NVENC_API#*.}\$' /opt/ffbuild/include/ffnvcodec/nvEncodeAPI.h
EOF
docker build -t "$name:latest" "$work/image"

# Their script reads these two to choose the image and where to report.
(cd "$work/scripts" && GITHUB_REPOSITORY=$repo GITHUB_ACTIONS= bash build.sh "$target" gpl-shared)
cp "$work"/scripts/artifacts/*.tar.xz "$out/"
ls -l "$out"
