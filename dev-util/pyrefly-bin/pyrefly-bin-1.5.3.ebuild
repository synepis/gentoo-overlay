EAPI=8

DESCRIPTION="A fast type checker and language server for Python (upstream binary)"
HOMEPAGE="
	https://pyrefly.org/
	https://github.com/pyrefly-org/pyrefly
"
SRC_URI="amd64? ( https://github.com/pyrefly-org/pyrefly/releases/download/${PV}/pyrefly-linux-x86_64.tar.gz -> ${P}-amd64.tar.gz )"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror strip"

RDEPEND="!dev-python/pyrefly"

QA_PREBUILT="usr/bin/pyrefly"

src_install() {
	dobin pyrefly
}
