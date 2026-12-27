#!/bin/bash
# Builds FFmpeg with BtbN's scripts and environment, swapping in older NVIDIA
# headers and leaving out what Media Toolbox has no use for. Less code means
# fewer holes a video file can reach. Needs Linux, git and Docker.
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

# Added after BtbN's own options, so these win. Decoders for files people keep
# stay, as do the music encoders.
leave_out=(
	# libdvdcss, which breaks the copy protection of DVDs, comes with these.
	libdvdread libdvdnav
	# The plugin only reads and writes local files.
	network openssl libcurl libssh libsrt librist libzmq
	# No screen or sound card to reach. libavdevice stays, for its test sources.
	ffplay sdl2 libxcb xlib libpulse openal
	# Scripts and outside plugins, which can load other code.
	avisynth vapoursynth frei0r lv2
	# Encoders the plugin does not use. FFmpeg reads these formats itself, or
	# through dav1d.
	libaom librav1e libvvenc libkvazaar libxvid libtheora libvpx libtwolame
	libopenh264 libxavs2 liboapv libwebp libsnappy
	# Drawing text and pictures into video.
	libass libfreetype fontconfig libharfbuzz libfribidi librsvg
)
flags=$(printf ' --disable-%s' "${leave_out[@]}")

mkdir "$work/image"
cat >"$work/image/Dockerfile" <<EOF
FROM $name@$digest
ENV FF_CONFIGURE="\$FF_CONFIGURE$flags"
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
