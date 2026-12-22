# Copyright 2026 Joe Agnostic
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="An extremely fast Python linter and formatter (upstream binary)"
HOMEPAGE="
	https://docs.astral.sh/ruff/
	https://github.com/astral-sh/ruff
"
SRC_URI="
	amd64? ( https://github.com/astral-sh/ruff/releases/download/${PV}/ruff-x86_64-unknown-linux-gnu.tar.gz -> ${P}-amd64.tar.gz )
"
S="${WORKDIR}"

LICENSE="MIT"
SLOT="0"
KEYWORDS="-* amd64"
RESTRICT="mirror strip"

RDEPEND="!dev-util/ruff"

QA_PREBUILT="usr/bin/ruff"

src_install() {
	# tarball holds a single ruff-<triple>/ directory
	dobin ruff-*-unknown-linux-gnu/ruff
}
