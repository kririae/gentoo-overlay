# Copyright 1999-2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake git-r3 xdg-utils

DESCRIPTION="High dynamic range (HDR) image viewer for graphics people"
HOMEPAGE="https://github.com/Tom94/tev"
EGIT_REPO_URI="https://github.com/Tom94/tev.git"
EGIT_COMMIT="v${PV}"
EGIT_SUBMODULES=( "*" )

LICENSE="BSD"
SLOT="0"
KEYWORDS="~amd64"
#IUSE=""

#DEPEND=""
RDEPEND="
	media-libs/libglvnd
	media-libs/libpng
	sys-devel/gcc
	sys-libs/zlib
	x11-libs/libX11
	x11-libs/libXau
	x11-libs/libXdmcp
	x11-libs/libxcb"
#BDEPEND=""

DOCS=( README.md )

src_unpack() {
	git-r3_src_unpack
}

src_prepare() {
	cmake_src_prepare
}

src_configure() {
	# Left it empty for now
	local mycmakeargs=()

	cmake_src_configure
}

src_install() {
	cmake_src_install
}

pkg_postinst() {
	xdg_icon_cache_update
	xdg_mimeinfo_database_update
	xdg_desktop_database_update
}

pkg_postrm() {
	xdg_icon_cache_update
	xdg_mimeinfo_database_update
	xdg_desktop_database_update
}
