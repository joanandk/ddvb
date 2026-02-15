# Copyright 2024 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit linux-mod-r1

DESCRIPTION="Kernel module for Digital Devices hardware"
HOMEPAGE="https://www.digital-devices.eu/"
#MY_PV=${PV/_/}
SRC_URI="https://github.com/DigitalDevices/dddvb/archive/refs/tags/${PV}.tar.gz"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

PATCHES=(
	"${FILESDIR}"/new_kernel.patch
)

src_configure() {
#	set_arch_to_kernel
	true
}

src_compile() {
	local modlist=(
		ddbridge/ddbridge=dddvb/ddbridge
		ddbridge/octonet=dddvb/ddbridge
		dvb-core/dvb-core=dddvb/dvb-core
		frontends/stv0910=dddvb/frontends
		frontends/stv090x=dddvb/frontends
		frontends/cxd2843=dddvb/frontends
		frontends/cxd2099=dddvb/frontends
		frontends/lnbp21=dddvb/frontends
		frontends/tda18271c2dd=dddvb/frontends
		frontends/tda18212dd=dddvb/frontends
		frontends/drxk=dddvb/frontends
		frontends/mxl5xx=dddvb/frontends
		frontends/stv0367dd=dddvb/frontends
		frontends/stv6111=dddvb/frontends
		frontends/lnbh25=dddvb/frontends
	)
	local modargs=( KERNEL_DIR="${KV_OUT_DIR}" MODULES_DIR="/lib/modules/${KV_FULL}" )
	linux-mod-r1_src_compile
}

src_install() {
	linux-mod-r1_src_install
}
