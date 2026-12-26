# holyarrs-ffmpeg-bundle

A Go module that carries a build of FFmpeg (with VMAF) and the glibc and GCC libraries it needs, for 64-bit Intel/AMD and ARM Linux. It is used by [Media Transcoder](https://github.com/roormonger/holyarrs-Media-Transcoder), a HolyArrs plugin, which has to hold these inside its own program.

FFmpeg is built here, with [BtbN's scripts](https://github.com/BtbN/FFmpeg-Builds), so that NVIDIA encoding works from driver 570. The libraries are Debian's own releases, unchanged. [SOURCES.md](SOURCES.md) lists where each came from, its SHA-256 and its licence.
