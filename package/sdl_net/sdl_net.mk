################################################################################
#
# sdl_net
#
################################################################################

SDL_NET_VERSION = 620b0ba7dd84a0fdbd4cc8ef1b2be1cc10f90ae3
SDL_NET_SITE = $(call github,libsdl-org,SDL_net,$(SDL_NET_VERSION))
SDL_NET_SOURCE = SDL_net-$(SDL_NET_VERSION).tar.gz
SDL_NET_LICENSE = Zlib
SDL_NET_LICENSE_FILES = COPYING

SDL_NET_INSTALL_STAGING = YES

ifeq ($(BR2_PACKAGE_SDL12_COMPAT),y)

SDL_NET_DEPENDENCIES = sdl12-compat

# sdl12-compat installs the SDL 1.2 compatibility headers under
# /usr/include/SDL.
SDL_NET_CONF_ENV += \
	CPPFLAGS="$(TARGET_CPPFLAGS) -I$(STAGING_DIR)/usr/include/SDL" \
	LIBS="-L$(STAGING_DIR)/usr/lib -lSDL"

else

SDL_NET_DEPENDENCIES = sdl

endif

SDL_NET_CONF_OPTS = \
	--with-sdl-prefix=$(STAGING_DIR)/usr \
	--with-sdl-exec-prefix=$(STAGING_DIR)/usr

$(eval $(autotools-package))
