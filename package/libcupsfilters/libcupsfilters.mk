################################################################################
#
# libcupsfilters
#
################################################################################

LIBCUPSFILTERS_VERSION = 2.2.1
LIBCUPSFILTERS_SOURCE = libcupsfilters-$(LIBCUPSFILTERS_VERSION).tar.xz
LIBCUPSFILTERS_SITE = https://github.com/OpenPrinting/libcupsfilters/releases/download/$(LIBCUPSFILTERS_VERSION)
LIBCUPSFILTERS_LICENSE = Apache-2.0 with GPL-2.0/LGPL-2.0 exception
LIBCUPSFILTERS_LICENSE_FILES = LICENSE NOTICE
LIBCUPSFILTERS_CPE_ID_VENDOR = openprinting
LIBCUPSFILTERS_INSTALL_STAGING = YES
# 0001-Makefile.am-Only-generate-test_text_lorem.txt-for-ma.patch
LIBCUPSFILTERS_AUTORECONF = YES
LIBCUPSFILTERS_DEPENDENCIES = host-pkgconf cups lcms2 pdfio

LIBCUPSFILTERS_CONF_OPTS = \
	--with-cups-config=$(STAGING_DIR)/usr/bin/cups-config

ifeq ($(BR2_PACKAGE_JPEG),y)
LIBCUPSFILTERS_CONF_OPTS += --with-jpeg
LIBCUPSFILTERS_DEPENDENCIES += jpeg
else
LIBCUPSFILTERS_CONF_OPTS += --without-jpeg
endif

ifeq ($(BR2_PACKAGE_LIBPNG),y)
LIBCUPSFILTERS_CONF_OPTS += --with-png
LIBCUPSFILTERS_DEPENDENCIES += libpng
else
LIBCUPSFILTERS_CONF_OPTS += --without-png
endif

ifeq ($(BR2_PACKAGE_TIFF),y)
LIBCUPSFILTERS_CONF_OPTS += --with-tiff
LIBCUPSFILTERS_DEPENDENCIES += tiff
else
LIBCUPSFILTERS_CONF_OPTS += --without-tiff
endif

ifeq ($(BR2_PACKAGE_LIBJXL),y)
LIBCUPSFILTERS_CONF_OPTS += --with-jpegxl
LIBCUPSFILTERS_DEPENDENCIES += libjxl
else
LIBCUPSFILTERS_CONF_OPTS += --without-jpegxl
endif

ifeq ($(BR2_PACKAGE_LIBEXIF),y)
LIBCUPSFILTERS_CONF_OPTS += --enable-exif
LIBCUPSFILTERS_DEPENDENCIES += libexif
else
LIBCUPSFILTERS_CONF_OPTS += --disable-exif
endif

# fontconfig is only used by the texttopdf filter
ifeq ($(BR2_PACKAGE_FONTCONFIG),y)
LIBCUPSFILTERS_CONF_OPTS += --with-fontconfig --enable-texttopdf
LIBCUPSFILTERS_DEPENDENCIES += fontconfig
else
LIBCUPSFILTERS_CONF_OPTS += --without-fontconfig --disable-texttopdf
endif

ifeq ($(BR2_PACKAGE_DBUS),y)
LIBCUPSFILTERS_CONF_OPTS += --enable-dbus
LIBCUPSFILTERS_DEPENDENCIES += dbus
else
LIBCUPSFILTERS_CONF_OPTS += --disable-dbus
endif

# The ghostscript, mutool and pdftoppm programs are only run on the
# target, so they are not build dependencies. pdftoppm comes from
# poppler, and there is no configure option to disable its use.
ifeq ($(BR2_PACKAGE_GHOSTSCRIPT),y)
LIBCUPSFILTERS_CONF_OPTS += --enable-ghostscript
else
LIBCUPSFILTERS_CONF_OPTS += --disable-ghostscript
endif

ifeq ($(BR2_PACKAGE_MUPDF),y)
LIBCUPSFILTERS_CONF_OPTS += --enable-mutool
else
LIBCUPSFILTERS_CONF_OPTS += --disable-mutool
endif

$(eval $(autotools-package))
