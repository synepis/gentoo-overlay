EAPI=8

inherit desktop gnome2-utils xdg

DESCRIPTION="GUI display configurator for wlroots compositors"
HOMEPAGE="https://github.com/artizirk/wdisplays"
SRC_URI="amd64? ( https://github.com/artizirk/wdisplays/releases/download/${PV}/wdisplays-${PV}-x86_64-linux.tar.gz -> ${P}-amd64.tar.gz )"
S="${WORKDIR}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror"

RDEPEND="
	!gui-apps/wdisplays
	dev-libs/glib:2
	dev-libs/wayland
	x11-libs/cairo
	x11-libs/pango
	media-libs/libepoxy
	x11-libs/gtk+:3[wayland]
"

QA_PREBUILT="usr/bin/wdisplays"

src_install() {
	dobin usr/bin/wdisplays

	insinto /usr/share/glib-2.0/schemas
	doins usr/share/glib-2.0/schemas/network.cycles.wdisplays.gschema.xml

	domenu usr/share/applications/network.cycles.wdisplays.desktop
	doicon -s scalable usr/share/icons/hicolor/scalable/apps/network.cycles.wdisplays.svg
}

pkg_postinst() {
	xdg_pkg_postinst
	gnome2_schemas_update
}

pkg_postrm() {
	xdg_pkg_postrm
	gnome2_schemas_update
}
