# Waffle-builds

FlyingWaffle's personal Gentoo ebuild overlay.

Quality not guaranteed in any way, shape, or form; all ebuilds are experimental, your mileage may vary, etc.

Pull requests and bug reports welcome.

## Usage

This overlay uses Gentoo and GURU as master repositories.

```sh
eselect repository enable guru waffle-builds
emerge --sync guru waffle-builds
```

Many ebuilds on this repo are 'live' (9999); take care when using those.

## ArtCraft binary installs

All ArtCraft ebuilds provide a default-off `binary` USE flag. Enable it to
install the official `.deb` for that version instead of compiling Rust. Binary
mode downloads only the release package and does not require Rust, Cargo,
CMake, pkg-config, or source archives. It supports amd64 (x86_64), arm64
(aarch64), and riscv (riscv64, LP64D ABI), using the matching little-endian
release package. Binary installs require glibc 2.35 or newer on amd64/arm64,
and glibc 2.39 or newer on riscv64. SolidCraft 0.54.1
only publishes amd64 and arm64 binaries, so its `binary` flag does not support
RISC-V for that version.

For example, add this to `/etc/portage/package.use/artcraft`:

```text
media-gfx/photocraft binary
media-gfx/vectorcraft binary
```

Then install or switch an existing installation with:

```sh
emerge --ask --changed-use media-gfx/photocraft media-gfx/vectorcraft
```

The same `binary` flag is available for every application listed below. Remove
it or use `-binary` to return to source builds. Both modes install the GUI,
CLI, icons, desktop entries, MIME definitions, and upstream license notices
through Portage. The PDFCraft binary also retains the `printcraft` and
`printcraft-cli` compatibility commands.

Binary executables use upstream's build settings; `lto` only affects source
builds. `debug` does not rebuild or change binary executables, but includes
optional upstream crash-symbol files when the release provides them. It stays
off by default, independently of `binary` and `lto`.

## ArtCraft source builds

The ArtCraft ebuilds share `artcraft.eclass`. Release builds disable LTO by
default to reduce intermediate build files and linker resource use. Enable
the `lto` USE flag for ThinLTO if you prefer its potential runtime optimizations
and have enough build space and memory. Non-debug builds also disable Cargo
release debuginfo; Portage still handles stripping. User `RUSTFLAGS` are
preserved, so explicit debuginfo or LTO flags can increase resource use again.
Cargo's incremental compilation is already disabled by `cargo.eclass`.

Each application still builds its own Rust dependency tree. Several concurrent
updates can therefore exhaust a tmpfs mounted at `/var/tmp/portage`, even with
these defaults. For a large update, limit concurrent **packages** with:

```sh
emerge --ask --jobs=1 --update --deep --newuse @world
```

`MAKEOPTS` controls jobs within each build; reducing it can help with RAM and
linker pressure, but does not remove each application's dependency artifacts.

To build ArtCraft on a disk-backed filesystem while keeping other builds on
tmpfs, create `/etc/portage/env/artcraft-disk.conf` with:

```sh
# This path must be on disk, outside the Portage tmpfs mount.
PORTAGE_TMPDIR="/var/tmp/portage-disk"
```

Create the directory as root (`install -d -m 0755 /var/tmp/portage-disk`), then
add the following to `/etc/portage/package.env` (or a file inside it if it is a
directory):

```text
app-office/deckcraft artcraft-disk.conf
app-office/gridcraft artcraft-disk.conf
app-office/pdfcraft artcraft-disk.conf
app-office/wordcraft artcraft-disk.conf
media-gfx/cadcraft artcraft-disk.conf
media-gfx/designcraft artcraft-disk.conf
media-gfx/figcraft artcraft-disk.conf
media-gfx/lightcraft artcraft-disk.conf
media-gfx/photocraft artcraft-disk.conf
media-gfx/solidcraft artcraft-disk.conf
media-gfx/texturecraft artcraft-disk.conf
media-gfx/vectorcraft artcraft-disk.conf
media-sound/soundcraft artcraft-disk.conf
media-video/effectcraft artcraft-disk.conf
media-video/filmcraft artcraft-disk.conf
```

Choose another path if `/var/tmp` itself is tmpfs. Portage creates its `portage/`
build directory beneath `PORTAGE_TMPDIR`. Disk-backed builds still need enough
free disk space; neither setting imposes a total space limit on Cargo.

## Ladybird alpha

The source package, `www-client/ladybird`, uses
`media-libs/VulkanMemoryAllocator` from GURU. After enabling and syncing the
repositories above, install it with:

```sh
emerge --ask www-client/ladybird
```

The official binary package is available as `www-client/ladybird-bin`.

The overlay supplies ANGLE and Skia because the required libraries are not
packaged in Gentoo or GURU. The Ladybird ebuild builds upstream's pinned FFmpeg
with its codec selection and Vulkan decoder patches, and installs the renamed
libraries privately under `/usr/lib64/ladybird` (or `/usr/lib/ladybird`).
Gentoo's FFmpeg remains available for additional media codecs. There is no
separate FFmpeg package to install or maintain in this overlay.
The source build uses upstream's pinned mimalloc 2 and PDF.js
distributions because the available repository versions are incompatible.

