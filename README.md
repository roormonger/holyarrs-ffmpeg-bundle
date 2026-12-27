# holyarrs-ffmpeg-bundle

A Go module that carries a build of FFmpeg (with VMAF) and the glibc and GCC libraries it needs, for 64-bit Intel/AMD and ARM Linux. It is used by [Media Toolbox](https://github.com/roormonger/holyarrs-Media-Toolbox), a HolyArrs plugin, which has to hold these inside its own program.

FFmpeg is built here, with [BtbN's scripts](https://github.com/BtbN/FFmpeg-Builds), so that NVIDIA encoding works from driver 570. It leaves out networking, the DVD libraries and other parts the plugin does not use; [build/ffmpeg.sh](build/ffmpeg.sh) lists them. The libraries are Debian's own releases, unchanged. [SOURCES.md](SOURCES.md) lists where each came from, its SHA-256 and its licence, along with the build image and every library built into FFmpeg. The licence texts are in [licences/](licences), collected by [build/licences.py](build/licences.py).

## Licence

The files written for this repository (the Go files, the scripts in build/, the workflow and the documents) are under the [MIT licence](LICENSE). It covers only those. The FFmpeg archives, the Debian packages and the licence texts keep their own licences, listed in [SOURCES.md](SOURCES.md).
