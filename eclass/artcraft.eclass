# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

# @ECLASS: artcraft.eclass
# @MAINTAINER:
# FlyingWaffle <flyingwaffle@pm.me>
# @SUPPORTED_EAPIS: 8
# @PROVIDES: cargo
# @BLURB: Source and official binary builds of ArtCraft applications
# @DESCRIPTION:
# Provides cargo.eclass with release LTO controlled by USE=lto and release
# debuginfo disabled for non-debug builds. Incremental compilation is already
# disabled by cargo.eclass. USE=binary installs upstream's matching Debian package
# without requiring Rust. Ebuilds overriding source phases must skip source
# preparation and compilation in binary mode, call artcraft_src_configure from
# src_configure, and call artcraft_install_binary from src_install.

case ${EAPI} in
	8) ;;
	*) die "${ECLASS}: EAPI ${EAPI} not supported" ;;
esac

if [[ -z ${_ARTCRAFT_ECLASS} ]]; then
_ARTCRAFT_ECLASS=1

# @ECLASS_VARIABLE: CARGO_OPTIONAL
# @INTERNAL
# @DESCRIPTION:
# Keep Cargo dependencies and phase exports optional so USE=binary can avoid
# selecting or depending on a Rust toolchain.
CARGO_OPTIONAL=1
inherit cargo unpacker

IUSE="big-endian binary lto"
REQUIRED_USE="binary? ( || ( amd64 arm64 riscv ) elibc_glibc !big-endian )"
RESTRICT="binary? ( strip test )"
BDEPEND="!binary? ( ${RUST_DEPEND} )"
RDEPEND="
	binary? (
		elibc_glibc? (
			riscv? ( >=sys-libs/glibc-2.39 )
			!riscv? ( >=sys-libs/glibc-2.35 )
		)
		sys-devel/gcc:*
		x11-libs/libxcb
	)
"

# @FUNCTION: artcraft_pkg_setup
# @DESCRIPTION:
# Only select a Rust toolchain for source builds.
artcraft_pkg_setup() {
	if use binary; then
		if use riscv && [[ ${ABI} != lp64d ]]; then
			die "Upstream riscv64 binaries require the 64-bit LP64D ABI"
		fi
	else
		rust_pkg_setup
	fi
}

# @FUNCTION: artcraft_src_unpack
# @DESCRIPTION:
# Unpack only the selected release package or Cargo source archives. Keep the
# binary payload in S so both modes use the same working directory.
artcraft_src_unpack() {
	if use binary; then
		local arch
		case ${ARCH} in
			amd64) arch=x86_64 ;;
			arm64) arch=aarch64 ;;
			riscv) arch=riscv64 ;;
			*) die "No upstream binary package for ARCH=${ARCH}" ;;
		esac
		mkdir -p "${S}" || die
		pushd "${S}" >/dev/null || die
		unpack_deb "${P}-linux-${arch}.deb"
		popd >/dev/null || die
	else
		cargo_src_unpack
	fi
}

# @FUNCTION: artcraft_src_configure
# @DESCRIPTION:
# Configure release builds without LTO by default to avoid retaining LLVM
# bitcode and running the additional LTO link step. USE=lto enables ThinLTO.
# Leave debug builds and user RUSTFLAGS under cargo.eclass control, and let
# Portage perform the final stripping and split-debug handling.
artcraft_src_configure() {
	use binary && return

	export CARGO_PROFILE_RELEASE_LTO=$(usex lto thin false)
	if ! use debug; then
		export CARGO_PROFILE_RELEASE_DEBUG=0
	fi

	cargo_src_configure "$@"
}

# @FUNCTION: artcraft_src_compile
# @DESCRIPTION:
# Default compilation for applications without an ebuild-specific src_compile.
artcraft_src_compile() {
	use binary && return
	cargo_src_compile
}

# @FUNCTION: artcraft_src_test
# @DESCRIPTION:
# Run Cargo tests only for source builds.
artcraft_src_test() {
	use binary && return
	cargo_src_test
}

# @FUNCTION: artcraft_install_binary
# @DESCRIPTION:
# Install the official package payload, including launchers, desktop files,
# icons, MIME types, completions, and license notices. Debian maintainer
# scripts are not run; xdg.eclass updates desktop caches on Gentoo.
artcraft_install_binary() {
	QA_PREBUILT="usr/bin/* usr/lib*/*"
	dodir /usr
	cp -a usr/. "${ED}/usr/" || die

	# Gentoo versions documentation directories and uses zsh/site-functions.
	if [[ -d ${ED}/usr/share/doc/${PN} ]]; then
		mv "${ED}/usr/share/doc/${PN}" "${ED}/usr/share/doc/${PF}" || die
	fi
	if [[ -d ${ED}/usr/share/zsh/vendor-completions ]]; then
		rm -r "${ED}/usr/share/zsh/vendor-completions" || die
	fi

	# Some releases include optional Breakpad crash symbols alongside the app.
	if [[ -d ${ED}/usr/lib ]] && ! use debug; then
		find "${ED}/usr/lib" -type f -name '*.sym.gz' -delete || die
		find "${ED}/usr/lib" -depth -type d -empty -delete || die
	fi
}

fi

EXPORT_FUNCTIONS pkg_setup src_unpack src_configure src_compile src_test
