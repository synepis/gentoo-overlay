EAPI=8

DESCRIPTION="Fish-like autosuggestions for zsh"
HOMEPAGE="https://github.com/zsh-users/zsh-autosuggestions"
SRC_URI="https://github.com/zsh-users/zsh-autosuggestions/archive/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="amd64"
RESTRICT="mirror test"

RDEPEND="app-shells/zsh"

# Empty compile step since we just copy a single file
src_compile() { :; }

src_install() {
	insinto /usr/share/zsh/site-functions
	doins zsh-autosuggestions.zsh
	dodoc README.md
}
