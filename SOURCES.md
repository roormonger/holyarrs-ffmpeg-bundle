# Carried files

The name links to where each file came from. The Debian packages are Debian's own releases, unchanged. The FFmpeg archives are built by this repository's [Build FFmpeg](.github/workflows/ffmpeg.yml) workflow from the versions in [build/versions.env](build/versions.env), and each carries a GitHub build attestation.

| File | SHA-256 |
| --- | --- |
| [`linux-amd64/ffmpeg-N-130956-g65a7c554fe-linux64-gpl-shared.tar.xz`](https://github.com/roormonger/holyarrs-ffmpeg-bundle/releases/download/ffmpeg-65a7c554fe-1/ffmpeg-N-130956-g65a7c554fe-linux64-gpl-shared.tar.xz) | `2319027dac1271ebbdaad7c81ad65e89dd82fc0ec0fa6cd36c0e77b9ac4c13ba` |
| [`linux-amd64/libc6_2.41-12+deb13u6_amd64.deb`](https://security.debian.org/debian-security/pool/updates/main/g/glibc/libc6_2.41-12+deb13u6_amd64.deb) | `e9bb3497fa0def62266ef6300d07ce830ef52d52922352723417d3719ef87f0e` |
| [`linux-amd64/libgcc-s1_14.2.0-19_amd64.deb`](https://ftp.debian.org/debian/pool/main/g/gcc-14/libgcc-s1_14.2.0-19_amd64.deb) | `3c71917b490d1a17aed43196a2787a256ecf060526cdb20216a74bedc061b150` |
| [`linux-amd64/libstdc++6_14.2.0-19_amd64.deb`](https://ftp.debian.org/debian/pool/main/g/gcc-14/libstdc++6_14.2.0-19_amd64.deb) | `ab1fa05837aa7a92aae748fd07a18a35f7d18bb4a71c4724fe2bbf0e32089de0` |
| [`linux-arm64/ffmpeg-N-130956-g65a7c554fe-linuxarm64-gpl-shared.tar.xz`](https://github.com/roormonger/holyarrs-ffmpeg-bundle/releases/download/ffmpeg-65a7c554fe-1/ffmpeg-N-130956-g65a7c554fe-linuxarm64-gpl-shared.tar.xz) | `2539804fa3e1c6de32503c354e1e9f0394c15845f433e8ddb58bd22eeda64ab1` |
| [`linux-arm64/libc6_2.41-12+deb13u6_arm64.deb`](https://security.debian.org/debian-security/pool/updates/main/g/glibc/libc6_2.41-12+deb13u6_arm64.deb) | `ebcfd639bfc151e63d4826ea573aebc2a1cda2e0558b544fe712ea0fbd58ac30` |
| [`linux-arm64/libgcc-s1_14.2.0-19_arm64.deb`](https://ftp.debian.org/debian/pool/main/g/gcc-14/libgcc-s1_14.2.0-19_arm64.deb) | `1108bc87879833d6d9a145f22a4a15cddb34e065b4b5f4b97bee586adbac2851` |
| [`linux-arm64/libstdc++6_14.2.0-19_arm64.deb`](https://ftp.debian.org/debian/pool/main/g/gcc-14/libstdc++6_14.2.0-19_arm64.deb) | `6669b0c52a2e7c6af9adfdabce3ff6e286065cdfbc7b85280862b5f799daebee` |

## Licences

- ffmpeg, ffprobe and their libraries: a GPL shared build of FFmpeg master at commit 65a7c554fe, made with BtbN's scripts and build environment and NVIDIA's 13.0 codec headers. Source: <https://github.com/FFmpeg/FFmpeg/tree/65a7c554fe>. Build scripts, which name the source of every library built in: <https://github.com/BtbN/FFmpeg-Builds/tree/a205323295fe2ab7b3b7c459c73cd5b025fdce48>
- glibc (libc6): LGPL-2.1 or later. Source: <https://sources.debian.org/src/glibc/>
- libgcc_s and libstdc++: GPL-3.0 with the GCC Runtime Library Exception. Source: <https://sources.debian.org/src/gcc-14/>

Each Debian package also holds its full copyright file under `usr/share/doc`.
