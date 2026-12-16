package bundle

import _ "embed"

// Supported says whether there is a build for this kind of computer.
const Supported = true

// Loader is the file name of glibc's program loader.
const Loader = "ld-linux-aarch64.so.1"

// SystemDirs are the host's library folders, searched after the carried ones.
const SystemDirs = "/usr/lib/aarch64-linux-gnu:/usr/lib64:/usr/lib"

var (
	// Archive is jellyfin-ffmpeg's own release file, unchanged: a tar.xz of
	// ffmpeg and ffprobe.
	//go:embed linux-arm64/jellyfin-ffmpeg_8.1.3-2_portable_linuxarm64-gpl.tar.xz
	Archive []byte

	//go:embed linux-arm64/libc6_2.41-12+deb13u6_arm64.deb
	libc []byte
	//go:embed linux-arm64/libgcc-s1_14.2.0-19_arm64.deb
	libgcc []byte
	//go:embed linux-arm64/libstdc++6_14.2.0-19_arm64.deb
	libstdcpp []byte
)

// Packages are Debian's own package files, unchanged.
var Packages = [][]byte{libc, libgcc, libstdcpp}
