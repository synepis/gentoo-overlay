EAPI=8

DESCRIPTION="Language server for Lua (upstream binary)"
HOMEPAGE="
	https://luals.github.io/
	https://github.com/LuaLS/lua-language-server
"
SRC_URI="amd64? ( https://github.com/LuaLS/lua-language-server/releases/download/${PV}/lua-language-server-${PV}-linux-x64.tar.gz -> ${P}-amd64.tar.gz )"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror strip"

RDEPEND="!dev-util/lua-language-server"

QA_PREBUILT="opt/lua-language-server/bin/lua-language-server"

src_install() {
	# the binary finds main.lua, meta/, locale/ etc. relative to itself,
	# so the whole tree stays together under /opt
	insinto /opt/lua-language-server
	doins -r bin locale meta script main.lua debugger.lua
	fperms 0755 /opt/lua-language-server/bin/lua-language-server

	# by default it writes logs and generated meta files next to itself,
	# which isn't writable under /opt; send them to the user's cache instead
	newbin - lua-language-server <<-'EOF'
		#!/bin/sh
		cache="$HOME/.cache/lua-language-server"
		mkdir -p "$cache/log" "$cache/meta"
		exec /opt/lua-language-server/bin/lua-language-server \
			--logpath="$cache/log" --metapath="$cache/meta" "$@"
	EOF

	dodoc changelog.md
}
