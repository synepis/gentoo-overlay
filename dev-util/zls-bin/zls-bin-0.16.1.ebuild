EAPI=8

DESCRIPTION="Zig language server (upstream binary)"
HOMEPAGE="
	https://zigtools.org/zls/
	https://github.com/zigtools/zls
"
SRC_URI="amd64? ( https://github.com/zigtools/zls/releases/download/${PV}/zls-x86_64-linux.tar.xz -> ${P}-amd64.tar.xz )"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror strip"

RDEPEND="!dev-util/zls"

QA_PREBUILT="usr/bin/zls"

src_install() {
	dobin zls
	dodoc README.md
}
