GL4ES_VERSION = 81547d986798e876de8b434193920b606a72363f
GL4ES_SITE = https://github.com/ptitSeb/gl4es.git
GL4ES_SITE_METHOD = git
GL4ES_LICENSE = MIT
GL4ES_LICENSE_FILES = LICENSE
GL4ES_INSTALL_STAGING = YES
GL4ES_DEPENDENCIES = pandora-mali

GL4ES_CONF_OPTS = \
	-DNOX11=1 \
	-DNOEGL=1 \
	-DDEFAULT_ES=2 \
	-DUSE_CLOCK=ON

define GL4ES_INSTALL_STAGING_CMDS
	$(INSTALL) -D -m 0755 $(@D)/lib/libGL.so.1 $(STAGING_DIR)/usr/lib/libGL.so.1
	ln -sf libGL.so.1 $(STAGING_DIR)/usr/lib/libGL.so
	cp -a $(@D)/include/GL $(STAGING_DIR)/usr/include/
endef

define GL4ES_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/lib/libGL.so.1 $(TARGET_DIR)/usr/lib/libGL.so.1
	ln -sf libGL.so.1 $(TARGET_DIR)/usr/lib/libGL.so
endef

$(eval $(cmake-package))