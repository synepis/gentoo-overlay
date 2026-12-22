EAPI=8

DESCRIPTION="Simple terminal UI for git commands (prebuilt binary)"
HOMEPAGE="https://github.com/jesseduffield/lazygit"
SRC_URI="amd64? ( https://github.com/jesseduffield/lazygit/releases/download/v${PV}/lazygit_${PV}_linux_x86_64.tar.gz -> ${P}-amd64.tar.gz )"
S="${WORKDIR}"

LICENSE="MIT"
LICENSE+=" Apache-2.0 BSD ISC Unlicense" # vendored Go deps
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror strip"

RDEPEND="
	dev-vcs/git
	!dev-vcs/lazygit
"

QA_PREBUILT="usr/bin/lazygit"

src_install() {
	dobin lazygit
	dodoc README.md
}
