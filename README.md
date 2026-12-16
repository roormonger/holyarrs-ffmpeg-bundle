# holyarrs-ffmpeg-bundle

A Go module that carries jellyfin-ffmpeg and the glibc and GCC libraries it needs, for 64-bit Intel/AMD and ARM Linux. For Intel/AMD it also carries the VA-API drivers for AMD and Intel graphics cards. It is used by [Media Transcoder](https://github.com/roormonger/holyarrs-Media-Transcoder), a HolyArrs plugin, which has to hold these inside its own program.

Every carried file is an official release, unchanged. [SOURCES.md](SOURCES.md) lists where each came from, its SHA-256 and its licence.
