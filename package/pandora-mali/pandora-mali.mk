################################################################################
#
# pandora-mali
#
################################################################################

PANDORA_MALI_VERSION = 1.0
PANDORA_MALI_SITE = $(TOPDIR)/board/pandora/rk3128/mali
PANDORA_MALI_SITE_METHOD = local
PANDORA_MALI_INSTALL_STAGING = YES


################################################################################
# Install to staging
################################################################################

define PANDORA_MALI_INSTALL_STAGING_CMDS

	# Mali library
	$(INSTALL) -D -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libmali-utgard-400-r7p0-r1p1-wayland.so


	# EGL / GLES / GBM / Wayland libraries
	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libmali.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libMali.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libEGL.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libEGL.so.1

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libGLESv1_CM.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libGLESv1_CM.so.1

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libGLESv2.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libGLESv2.so.2

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libgbm.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libgbm.so.1

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libwayland-egl.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(STAGING_DIR)/usr/lib/libwayland-egl.so.1


	# pkg-config files
	$(INSTALL) -d $(STAGING_DIR)/usr/lib/pkgconfig

	printf '%s\n' \
		'prefix=/usr' \
		'exec_prefix=$${prefix}' \
		'libdir=$${exec_prefix}/lib' \
		'includedir=$${prefix}/include' \
		'' \
		'Name: EGL' \
		'Description: EGL library' \
		'Version: 1.5' \
		'Libs: -L$${libdir} -lEGL' \
		'Cflags: -I$${includedir}' \
		> $(STAGING_DIR)/usr/lib/pkgconfig/egl.pc

	printf '%s\n' \
		'prefix=/usr' \
		'exec_prefix=$${prefix}' \
		'libdir=$${exec_prefix}/lib' \
		'includedir=$${prefix}/include' \
		'' \
		'Name: GBM' \
		'Description: Generic Buffer Management' \
		'Version: 11.1.0' \
		'Libs: -L$${libdir} -lgbm' \
		'Cflags: -I$${includedir}' \
		> $(STAGING_DIR)/usr/lib/pkgconfig/gbm.pc


	# EGL headers
	$(INSTALL) -d $(STAGING_DIR)/usr/include/EGL

	cp -a \
		$(@D)/include/EGL/. \
		$(STAGING_DIR)/usr/include/EGL/


	# GLES2 headers
	$(INSTALL) -d $(STAGING_DIR)/usr/include/GLES2

	cp -a \
		$(@D)/include/GLES2/. \
		$(STAGING_DIR)/usr/include/GLES2/


	# KHR headers
	$(INSTALL) -d $(STAGING_DIR)/usr/include/KHR

	cp -a \
		$(@D)/include/KHR/. \
		$(STAGING_DIR)/usr/include/KHR/


	# GBM header
	$(INSTALL) -D -m 0644 \
		$(@D)/include/gbm.h \
		$(STAGING_DIR)/usr/include/gbm.h


	# Wayland client header
	$(INSTALL) -D -m 0644 \
		$(@D)/include/wayland-client.h \
		$(STAGING_DIR)/usr/include/wayland-client.h

endef


################################################################################
# Install to target
################################################################################

define PANDORA_MALI_INSTALL_TARGET_CMDS

	# Mali library
	$(INSTALL) -D -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libmali-utgard-400-r7p0-r1p1-wayland.so


	# EGL / GLES / GBM / Wayland libraries
	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libmali.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libMali.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libEGL.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libEGL.so.1

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libGLESv1_CM.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libGLESv1_CM.so.1

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libGLESv2.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libGLESv2.so.2

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libgbm.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libgbm.so.1

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libwayland-egl.so

	$(INSTALL) -m 0755 \
		$(@D)/libmali-utgard-400-r7p0-r1p1-wayland.so \
		$(TARGET_DIR)/usr/lib/libwayland-egl.so.1

	# install libwayland client (apparently needed for compiling retroarch)

	$(INSTALL) -m 0755 \
		$(@D)/libwayland-client.so \
		$(STAGING_DIR)/usr/lib/libwayland-client.so

	$(INSTALL) -m 0755 \
		$(@D)/libwayland-client.so.0 \
		$(STAGING_DIR)/usr/lib/libwayland-client.so.0

	$(INSTALL) -m 0755 \
		$(@D)/libwayland-client.so.0.3.0 \
		$(STAGING_DIR)/usr/lib/libwayland-client.so.0.3.0

	# Wayland server libraries
	$(INSTALL) -m 0755 \
		$(@D)/libwayland-server.so \
		$(STAGING_DIR)/usr/lib/libwayland-server.so

	$(INSTALL) -m 0755 \
		$(@D)/libwayland-server.so.0 \
		$(STAGING_DIR)/usr/lib/libwayland-server.so.0

	$(INSTALL) -m 0755 \
		$(@D)/libwayland-server.so.0.1.0 \
		$(STAGING_DIR)/usr/lib/libwayland-server.so.0.1.0




	# EGL headers
	$(INSTALL) -d $(TARGET_DIR)/usr/include/EGL

	cp -a \
		$(@D)/include/EGL/. \
		$(TARGET_DIR)/usr/include/EGL/


	# GLES2 headers
	$(INSTALL) -d $(TARGET_DIR)/usr/include/GLES2

	cp -a \
		$(@D)/include/GLES2/. \
		$(TARGET_DIR)/usr/include/GLES2/


	# KHR headers
	$(INSTALL) -d $(TARGET_DIR)/usr/include/KHR

	cp -a \
		$(@D)/include/KHR/. \
		$(TARGET_DIR)/usr/include/KHR/


	# Wayland client header
	$(INSTALL) -D -m 0644 \
		$(@D)/include/wayland-client.h \
		$(TARGET_DIR)/usr/include/wayland-client.h

endef


################################################################################

$(eval $(generic-package))