package bundle

import (
	"embed"
	"io/fs"
)

//go:embed linux-amd64/drivers
var driverFiles embed.FS

// DriverLibraries are the files a program needs out of DriverPackages and
// Packages to use an AMD or Intel card through VA-API. The ones ending in
// _drv_video.so are the drivers libva opens; several names can hold the same
// contents. d3d12 is for a card passed through from Windows.
var DriverLibraries = []string{
	"radeonsi_drv_video.so", "iHD_drv_video.so", "d3d12_drv_video.so",
	"libva.so.2", "libva-drm.so.2", "libvpl.so.2", "libmfx-gen.so.1.2", "libigdgmm.so.12",
	"libdrm.so.2", "libdrm_amdgpu.so.1", "libdrm_intel.so.1", "libpciaccess.so.0",
	"libLLVM.so.19.1", "libz3.so.4", "libelf.so.1", "libexpat.so.1", "libffi.so.8",
	"libedit.so.2", "libtinfo.so.6", "libbsd.so.0", "libmd.so.0", "libsensors.so.5",
	"libxml2.so.2", "liblzma.so.5", "libz.so.1", "libzstd.so.1",
	"libX11-xcb.so.1", "libxcb.so.1", "libxcb-dri3.so.0", "libxcb-present.so.0",
	"libxcb-randr.so.0", "libxcb-sync.so.1", "libxcb-xfixes.so.0", "libXau.so.6",
	"libXdmcp.so.6", "libxshmfence.so.1",
}

// DriverPackages returns Debian's own package files for the drivers, unchanged.
func DriverPackages() ([][]byte, error) {
	const dir = "linux-amd64/drivers"
	entries, err := fs.ReadDir(driverFiles, dir)
	if err != nil {
		return nil, err
	}
	out := make([][]byte, 0, len(entries))
	for _, e := range entries {
		deb, err := driverFiles.ReadFile(dir + "/" + e.Name())
		if err != nil {
			return nil, err
		}
		out = append(out, deb)
	}
	return out, nil
}
