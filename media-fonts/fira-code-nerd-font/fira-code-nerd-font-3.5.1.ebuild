EAPI=8

inherit font

DESCRIPTION="Fira Code patched with the Nerd Fonts glyphs"
HOMEPAGE="
	https://www.nerdfonts.com/
	https://github.com/ryanoasis/nerd-fonts/
"
SRC_URI="https://github.com/ryanoasis/nerd-fonts/releases/download/v${PV}/FiraCode.tar.xz -> ${P}.tar.xz"
S="${WORKDIR}"

LICENSE="OFL-1.1 MIT"
SLOT="0"
KEYWORDS="amd64"
RESTRICT="binchecks mirror strip"

DOCS=( README.md )

# font.eclass installs every *.ttf in ${S} to /usr/share/fonts/${PN}
# and runs fc-cache in pkg_postinst and pkg_postrm
FONT_SUFFIX="ttf"

