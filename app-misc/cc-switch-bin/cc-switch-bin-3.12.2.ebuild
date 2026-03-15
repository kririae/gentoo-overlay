# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit unpacker xdg

DESCRIPTION="A cross-platform desktop all-in-one assistant tool for Claude Code, Codex, and Gemini CLI"
HOMEPAGE="https://github.com/farion1231/cc-switch"
SRC_URI="
	amd64? (
		https://github.com/farion1231/cc-switch/releases/download/v${PV}/CC-Switch-v${PV}-Linux-x86_64.deb
	)
	arm64? (
		https://github.com/farion1231/cc-switch/releases/download/v${PV}/CC-Switch-v${PV}-Linux-arm64.deb
	)
"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"
RESTRICT="mirror strip"

RDEPEND="
	net-libs/webkit-gtk:4.1
	x11-libs/gtk+:3
"

QA_PREBUILT="*"

src_unpack() {
	if use amd64; then
		ar p "${DISTDIR}/CC-Switch-v${PV}-Linux-x86_64.deb" data.tar.gz | tar xz -C "${WORKDIR}" || die
	elif use arm64; then
		ar p "${DISTDIR}/CC-Switch-v${PV}-Linux-arm64.deb" data.tar.gz | tar xz -C "${WORKDIR}" || die
	fi
}

src_install() {
	cp -a "${WORKDIR}/usr" "${D}/" || die
}

pkg_postinst() {
	xdg_pkg_postinst
}

pkg_postrm() {
	xdg_pkg_postrm
}
