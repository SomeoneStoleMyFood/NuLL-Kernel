# NuLL Kernel (`linux-null`)

Modified CachyOS kernel built specifically for **NuLL Linux** (Arch-based distro without slop).

## Features
- Based on latest [CachyOS/linux-cachyos](https://github.com/CachyOS/linux-cachyos) (BORE scheduler & performance patches)
- `LLVM ThinLTO` enabled (`_use_llvm_lto=thin`)
- `x86-64-v3` microarchitecture optimization (`_processor_opt=v3`)
- Rust support enabled (`CONFIG_RUST=y`)
- Prebuilt `.pkg.tar.zst` packages published in [Releases](https://github.com/SomeoneStoleMyFood/NuLL-Kernel/releases)
