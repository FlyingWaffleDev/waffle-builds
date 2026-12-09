# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DISTUTILS_SINGLE_IMPL=1
DISTUTILS_USE_PEP517=setuptools
LLVM_COMPAT=( {20..24} )
LLVM_OPTIONAL=1
PYTHON_COMPAT=( python3_{12..15} )

inherit desktop linux-info llvm-r2 toolchain-funcs udev xdg distutils-r1

DESCRIPTION="Native Linux GUI and CLI configurator for GameSir controllers"
HOMEPAGE="https://github.com/FlyingWaffleDev/OpenSir"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/FlyingWaffleDev/OpenSir.git"
else
	SRC_URI="https://github.com/FlyingWaffleDev/OpenSir/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	S="${WORKDIR}/OpenSir-${PV}"
	KEYWORDS="~amd64"
fi

LICENSE="GPL-2"
SLOT="0"
IUSE="+firmware +gui +hid-bpf"
REQUIRED_USE="hid-bpf? ( ${LLVM_REQUIRED_USE} )"

DEPEND="
	hid-bpf? ( dev-libs/libbpf:= )
"
RDEPEND="
	${DEPEND}
	firmware? ( app-arch/7zip )
	gui? (
		$(python_gen_cond_dep '
			>=dev-python/pyqt6-6.4[gui,widgets,${PYTHON_USEDEP}]
		')
		dev-qt/qtsvg:6
	)
"
BDEPEND="
	hid-bpf? (
		virtual/pkgconfig
		$(llvm_gen_dep '
			llvm-core/clang:${LLVM_SLOT}[llvm_targets_BPF]
			llvm-core/llvm:${LLVM_SLOT}[llvm_targets_BPF]
		')
	)
"

# Relocatable kernel eBPF bytecode loaded by libbpf (no PT_GNU_STACK).
QA_EXECSTACK="lib/firmware/hid/bpf/opensir_cyclone2.bpf.o"

pkg_setup() {
	CONFIG_CHECK="~HIDRAW"
	if use firmware; then
		CONFIG_CHECK+=" ~CHR_DEV_SG ~USB_STORAGE"
	fi
	if use hid-bpf; then
		CONFIG_CHECK+=" ~HID_BPF ~DEBUG_INFO_BTF"
	fi
	linux-info_pkg_setup
	python-single-r1_pkg_setup
	use hid-bpf && llvm-r2_pkg_setup
}

python_prepare_all() {
	xdg_environment_reset

	if ! use gui; then
		sed -i -e '/"PyQt6>=6.4",/d' pyproject.toml || die
	fi

	distutils-r1_python_prepare_all
}

python_compile_all() {
	if use hid-bpf; then
		emake -C hid-bpf \
			CC="$(tc-getCC)" \
			CLANG="clang" \
			LLVM_STRIP="llvm-strip" \
			PKG_CONFIG="$(tc-getPKG_CONFIG)" \
			BPF_DIR="${EPREFIX}/lib/firmware/hid/bpf"
	fi
}

python_install_all() {
	distutils-r1_python_install_all

	udev_dorules 60-opensir.rules

	if use gui; then
		domenu opensir.desktop
		newicon -s scalable src/opensir/assets/opensir-icon.svg opensir.svg
		newicon -s 256 src/opensir/assets/opensir-icon.png opensir.png
	fi

	if use hid-bpf; then
		exeinto /usr/libexec
		doexe hid-bpf/opensir-hid-bpf-loader

		insinto /lib/firmware/hid/bpf
		doins hid-bpf/opensir_cyclone2.bpf.o
		dostrip -x /lib/firmware/hid/bpf/opensir_cyclone2.bpf.o

		sed "s|/usr/local/libexec|${EPREFIX}/usr/libexec|g" \
			hid-bpf/61-opensir-hid-bpf.rules > "${T}"/61-opensir-hid-bpf.rules || die
		udev_dorules "${T}"/61-opensir-hid-bpf.rules
	fi
}

pkg_postinst() {
	udev_reload
	xdg_pkg_postinst

	if use firmware; then
		elog "Firmware updating uses Linux SCSI generic (/dev/sg*) passthrough."
		elog "If the 'sg' kernel driver is built as a module, ensure it is loaded"
		elog "before updating firmware (e.g. 'modprobe sg')."
	fi

	if use hid-bpf; then
		elog "To attach OpenSir's HID-BPF fixup to an already-connected Cyclone 2"
		elog "controller without reconnecting it, run as root:"
		elog "  ${EPREFIX}/usr/libexec/opensir-hid-bpf-loader reload"
	fi
}

pkg_postrm() {
	udev_reload
	xdg_pkg_postrm
}
