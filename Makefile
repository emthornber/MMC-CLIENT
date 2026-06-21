################################################################################
#
# Makefile for building the Quasar SPA and creating a tarball for distribution.
#
#   17 June, 2026 - E M Thornber
#   Created
#
################################################################################

APPNAME=${shell npm pkg get name | tr -d '"'}
VERSION=${shell npm pkg get version | tr -d '"'}
OSNAME=${shell uname -s}
ARCH=${shell uname -m}
NODE_VERSION=20
OUTDIR := dist
INPDIR := spa
RM=/bin/rm -f
TS=`date "+%y%m%d-%H%M"`

TARBALL=${APPNAME}_${OSNAME}_${ARCH}

all: tarball

tarball: qbuild
	${RM} ${OUTDIR}/${TARBALL}_*.tar.gz
	(cd ${OUTDIR} && tar -czf ${TARBALL}_${TS}.tar.gz ${INPDIR})

qbuild :
	export NVM_DIR="${HOME}/.nvm" ; \. ${NVM_DIR}/nvm.sh ; nvm use ${NODE_VERSION}
	quasar build
