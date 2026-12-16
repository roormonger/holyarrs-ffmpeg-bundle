package bundle

import _ "embed"

// Supported says whether there is a build for this kind of computer.
const Supported = true

// Loader is the file name of glibc's program loader.
const Loader = "ld-linux-x86-64.so.2"

// SystemDirs are the host's library folders, searched after the carried ones.
const SystemDirs = "/usr/lib/x86_64-linux-gnu:/usr/lib64:/usr/lib"

var (
	// Archive is jellyfin-ffmpeg's own release file, unchanged: a tar.xz of
	// ffmpeg and ffprobe.
	//go:embed linux-amd64/jellyfin-ffmpeg_8.1.3-2_portable_linux64-gpl.tar.xz
	Archive []byte

	//go:embed linux-amd64/libc6_2.41-12+deb13u6_amd64.deb
	libc []byte
	//go:embed linux-amd64/libgcc-s1_14.2.0-19_amd64.deb
	libgcc []byte
	//go:embed linux-amd64/libstdc++6_14.2.0-19_amd64.deb
	libstdcpp []byte
)

// Packages are Debian's own package files, unchanged.
var Packages = [][]byte{libc, libgcc, libstdcpp}
