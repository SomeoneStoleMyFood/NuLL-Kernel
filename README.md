# NuLL Kernel (`linux-null`)

Modified CachyOS kernel built specifically for **NuLL Linux** (Arch-based distro without slop).

## Features
- Based on latest [CachyOS/linux-cachyos](https://github.com/CachyOS/linux-cachyos) (BORE scheduler & performance patches)
- `LLVM ThinLTO` enabled (`_use_llvm_lto=thin`)
- `x86-64-v3` microarchitecture optimization (`_processor_opt=v3`)
- Rust support enabled (`CONFIG_RUST=y`)
- Prebuilt `.pkg.tar.zst` packages published in [Releases](https://github.com/SomeoneStoleMyFood/NuLL-Kernel/releases)

## Install Prebuilt Kernel (One-Line Command)

Requires Arch Linux (or Arch-based distro):

```bash
bash <(curl -fsSL https://raw.githubusercontent.com/SomeoneStoleMyFood/NuLL-Kernel/main/install.sh)
```

## Build Kernel Packages Yourself (One-Line Command)

Requires Arch Linux (or Arch-based distro):

```bash
sudo pacman -S --needed --noconfirm git base-devel bc cpio gettext libelf pahole perl python tar xz zstd clang llvm lld rust rust-bindgen rust-src && git clone https://github.com/SomeoneStoleMyFood/NuLL-Kernel.git && cd NuLL-Kernel && makepkg -s --noconfirm --skippgpcheck
```

The built `.pkg.tar.zst` packages will be created inside the `NuLL-Kernel/` directory.
