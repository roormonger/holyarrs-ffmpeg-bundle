# AMD and Intel card drivers (work in progress)

This branch adds Debian trixie's VA-API drivers for AMD and Intel cards on x86-64.
It is not released. Do not tag it until encoding works.

## Where testing stands

- All three drivers (radeonsi, iHD, d3d12) unpack and load in WSL.
- No encode has worked. WSL cannot run radeonsi; d3d12 reached AMD's Windows
  driver on an RX 9060 XT and then the device was removed. Cause unknown.
- Still to do: test radeonsi on real Linux, test Intel on Intel hardware, and add
  AMD and Intel encoders to the program that uses this module.
