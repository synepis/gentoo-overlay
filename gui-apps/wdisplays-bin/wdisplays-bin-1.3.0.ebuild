EAPI=8

DESCRIPTION="GUI display configurator for wlroots compositors"
HOMEPAGE="https://github.com/artizirk/wdisplays"
SRC_URI="amd64? ( https://github.com/artizirk/wdisplays/releases/download/v${PV}/wdisplays_${PV}_linux_x86_64.tar.gz -> ${P}-amd64.tar.gz )"
S="${WORKDIR}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror"

RDEPEND="
	!gui-apps/wdisplays
	dev-libs/glib
	dev-libs/wayland
	media-libs/libepoxy
	x11-libs/gtk+:3[wayland]
	x11-libs/cairo
	x11-libs/pango
"

QA_PREBUILT="usr/bin/wdisplays"

src_install() {
	dobin wdisplays
	dodoc README.md
}
