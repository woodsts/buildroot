################################################################################
#
# azmq
#
################################################################################

AZMQ_VERSION = v1.0.3-54-g819b24035cfa5b73081e21f5867445f2344f680d
AZMQ_SITE = $(call github,zeromq,azmq,$(AZMQ_VERSION))
AZMQ_DEPENDENCIES = boost zeromq
AZMQ_LICENSE = BSL-1.0
AZMQ_LICENSE_FILES = LICENSE-BOOST_1_0

# AZMQ is a header only library, so it does not need to be installed on the
# target.
AZMQ_INSTALL_STAGING = YES
AZMQ_INSTALL_TARGET = NO

AZMQ_CONF_OPTS = \
	-DAZMQ_BUILD_DOC=OFF \
	-DAZMQ_BUILD_TESTS=OFF

# In static-only builds, Boost is built with runtime-link=static, and
# its CMake config files then reject the libraries unless this is set.
ifeq ($(BR2_STATIC_LIBS),y)
AZMQ_CONF_OPTS += -DBoost_USE_STATIC_RUNTIME=ON
endif

$(eval $(cmake-package))
