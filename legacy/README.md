# legacy/

Historical labs superseded in 2026 — kept for reference, moved here 2026-07-31.

| Directory | Was | Superseded by |
|---|---|---|
| `android.nougat/` | LineageOS CM-14.1 build guide | `../android.baklava/` + `xandroid` |
| `android.oreo/` | ResurrectionRemix Oreo, LG G3 | `../android.baklava/` + `xandroid` |
| `android.q/` | LineageOS 17.1, LG G6 | `../android.baklava/` + `xandroid` |
| `android.kernel/` | phone kernel-only builds | `../android.baklava/` |
| `make.aarch64/` | RPi 3 qemu kernel lab Makefile | `../xlab aarch64` |
| `make.armhfp/` | RPi 2 qemu kernel lab Makefile | `../xlab armhfp` |
| `make.arm/` | ARM926 versatile qemu lab | `../xlab arm` |
| `make.x86_64/` | native qemu kernel lab | `../xlab x86_64` |
| `make.tomato/` | Tomato router firmware notes | — (hardware retired) |
| `qemu-binfmt/` | qemu-user binfmt setup notes | crossdev/systemd-binfmt (see `../xarm`) |

`xlab` still reuses tarballs from `make.*/dl/` here and falls back to the
prebuilt DTBs in `make.aarch64/dtb/`, `make.armhfp/dtb/` — do not delete those.

---

The notes below were part of the main README until 2026-12-23. They describe the
old setup (`/usr/portage`, UbuntuLiveDVD, a `dl/` directory in the repo) and are
not maintained; the current way is `xp`/`xlab` in the [main README](../README.md).

## Legacy per-directory Makefiles

The original labs still work standalone (from the repo root):
```
cd legacy/make.armhfp 
make emulate #raspberry 2b

cd legacy/make.aarch64
make emulate #raspberry 3b

cd legacy/make.arm
make emulate #arm linux kernel
```

To create cross-compiling env install qemu then:
```
crossdev -S --target aarch64-unknown-linux-gnu -oO /usr/portage
systemctl restart systemd-binfmt

aarch64-unknown-linux-gnu-gcc -static -o test64 test.c
./test64
file ./test64
# ./test64: ELF 64-bit LSB executable, ARM aarch64, version 1 (SYSV), statically linked, for GNU/Linux 3.7.0, with debug_info, not stripped
aarch64-unknown-linux-gnu-gcc -o test64dyn test.c
qemu-aarch64 -L /usr/aarch64-unknown-linux-gnu/ ./test64dyn
file ./test64dyn
# ./test64dyn: ELF 64-bit LSB pie executable, ARM aarch64, version 1 (SYSV), dynamically linked, interpreter /lib/ld-linux-aarch64.so.1, for GNU/Linux 3.7.0, not stripped
```

## AndroidModLab
### Homemade Android and Android-kernel builds
To install a self-compiled kernel and system you first need to know how to root the phone and install a custom recovery (TWRP back then, Lineage recovery today) — a risky operation: use only methods and files proven on the XDA forum <https://forum.xda-developers.com>; the Polish Android forum links to XDA with commentary <https://forum.android.com.pl/>.

**2026 refresh:** current recipe for the latest Android (16 "Baklava") on a modern
phone (Pixel 9a `tegu`: LineageOS 23.2 / AxionOS / CalyxOS) lives in
[`android.baklava/`](../android.baklava/readme.md).

Directories with recipes for building Android and its kernels:
 - [android.baklava](../android.baklava/) — 2026, LineageOS 23.2 / Android 16, Pixel 9a
 - [android.q](android.q/) — LineageOS 17.1, LG G6
 - [android.oreo](android.oreo/) — ResurrectionRemix, LG G3
 - [android.nougat](android.nougat/) — CM-14.1
 - [android.kernel](android.kernel/) — kernel-only builds

### Other tutorials
 - https://forum.xda-developers.com/android/general/guide-how-to-build-custom-roms-kernel-t3814251
 - https://thealaskalinuxuser.wordpress.com/2018/08/03/video-tutorial-for-android-building-advanced-topics/


## The first Raspberry Pi lab

Hardware list: https://wiki.gentoo.org/wiki/Embedded_systems/ARM_hardware_list

### Links
- https://wiki.gentoo.org/wiki/Embedded_Handbook/General/Creating_a_cross-compiler
- https://wiki.gentoo.org/wiki/User:Jens3/Installing_Gentoo_on_a_Raspberry_Pi_400
- https://github.com/pwasiewi/eulinks/tree/master/sw_raspberry

1. install Gentoo Linux e.g. from UbuntuLiveDVD https://github.com/pwasiewi/gentools
2. pull from github: git clone https://github.com/pwasiewi/rpilinuxlab
3. cd rpilinuxlab
4. mkdir dl
5. cd legacy/make... e.g. legacy/make.armhfp is for the 32-bit Raspberry Pi 2/3
6. make emulate

The Raspberry Pi Lab was prepared based on 
1) https://wiki.gentoo.org/wiki/Cross_build_environment
2) http://mgalgs.github.io/2015/05/16/how-to-build-a-custom-linux-kernel-for-qemu-2015-edition.html
3) Paweł Kraszewski's environment, with fragments of its README
