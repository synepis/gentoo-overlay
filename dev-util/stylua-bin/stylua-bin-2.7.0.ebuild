EAPI=8

DESCRIPTION="An opinionated Lua code formatter (upstream binary)"
HOMEPAGE="https://github.com/JohnnyMorganz/StyLua"
SRC_URI="amd64? ( https://github.com/JohnnyMorganz/StyLua/releases/download/v${PV}/stylua-linux-x86_64.zip -> ${P}-amd64.zip )"
S="${WORKDIR}"

LICENSE="MPL-2.0"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror strip"

RDEPEND="!dev-util/stylua"
BDEPEND="app-arch/unzip"

QA_PREBUILT="usr/bin/stylua"

src_install() {
	dobin stylua
}
