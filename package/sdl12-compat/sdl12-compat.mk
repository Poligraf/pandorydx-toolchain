################################################################################
#
# sdl12-compat
#
################################################################################

SDL12_COMPAT_VERSION = 1.2.64 
SDL12_COMPAT_SITE = $(call github,libsdl-org,sdl12-compat,release-$(SDL12_COMPAT_VERSION))
SDL12_COMPAT_LICENSE = Zlib
SDL12_COMPAT_LICENSE_FILES = LICENSE.txt
SDL12_COMPAT_INSTALL_STAGING = YES
SDL12_COMPAT_DEPENDENCIES = sdl2

# SDL12DEVEL is left OFF on purpose: this release's CMakeLists.txt has been
# observed to also drop an unprefixed, incomplete copy of the SDL 1.2
# headers directly into usr/include (e.g. a flat usr/include/SDL.h that
# doesn't have usr/include/SDL_main.h alongside it), which then shadows
# the correct, complete usr/include/SDL/*.h set for any consumer that
# picks it up via the compiler's default sysroot search path instead of
# an explicit -I flag. We install the dev headers and sdl-config ourselves
# below, so we don't need CMake's SDL12DEVEL install step at all.
SDL12_COMPAT_CONF_OPTS = \
	-DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
	-DSDL12DEVEL=OFF \
	-DSDL12TESTS=OFF

define SDL12_COMPAT_INSTALL_STAGING_HEADERS
	# Remove any flat/unprefixed SDL headers that may have ended up
	# directly under usr/include (from a previous build, or from
	# SDL12DEVEL if it's ever re-enabled), so nothing can shadow the
	# correctly-prefixed set below.
	rm -f $(STAGING_DIR)/usr/include/SDL.h
	rm -f $(STAGING_DIR)/usr/include/SDL_*.h
	$(INSTALL) -d $(STAGING_DIR)/usr/include/SDL
	cp -a $(@D)/include/SDL/. $(STAGING_DIR)/usr/include/SDL/
endef
SDL12_COMPAT_POST_INSTALL_STAGING_HOOKS += SDL12_COMPAT_INSTALL_STAGING_HEADERS

define SDL12_COMPAT_INSTALL_SDL_CONFIG
	$(INSTALL) -D -m 0755 $(SDL12_COMPAT_PKGDIR)/sdl-config \
		$(STAGING_DIR)/usr/bin/sdl-config
endef
SDL12_COMPAT_POST_INSTALL_STAGING_HOOKS += SDL12_COMPAT_INSTALL_SDL_CONFIG

$(eval $(cmake-package))