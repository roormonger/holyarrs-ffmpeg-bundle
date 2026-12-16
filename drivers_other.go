//go:build !(linux && amd64)

package bundle

// DriverLibraries is empty: there are no card drivers for this kind of computer.
var DriverLibraries []string

// DriverPackages returns nothing for this kind of computer.
func DriverPackages() ([][]byte, error) { return nil, nil }
