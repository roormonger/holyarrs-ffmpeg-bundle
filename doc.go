// Package bundle carries ffmpeg, ffprobe and the Linux libraries they need,
// so that a program can hold them without keeping binaries in its own
// repository. Every carried file is an official release, unchanged; SOURCES.md
// lists where each came from and its SHA-256.
package bundle

// Libraries are the files a program needs out of Packages, beside Loader.
var Libraries = []string{
	"libc.so.6", "libm.so.6", "libmvec.so.1", "libdl.so.2",
	"libpthread.so.0", "librt.so.1", "libgcc_s.so.1", "libstdc++.so.6",
}
