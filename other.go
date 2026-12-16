//go:build !(linux && (amd64 || arm64))

package bundle

// Supported says whether there is a build for this kind of computer.
const Supported = false

// Nothing is carried for this kind of computer.
const Loader, SystemDirs = "", ""

// Nothing is carried for this kind of computer.
var (
	Archive  []byte
	Packages [][]byte
)
