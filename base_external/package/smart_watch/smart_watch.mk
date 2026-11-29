##############################################################
#
# SMART_WATCH
#
##############################################################

SMART_WATCH_VERSION = a67253749ac3fe9f43f62ddad5c15bbd0102772e

# Note: Be sure to reference the *ssh* repository URL here (not https) to work properly
# with ssh keys and the automated build/test system.
# Your site should start with git@github.com:
SMART_WATCH_SITE = git@github.com:cu-ecen-aeld/final-project-0xBEE5-ClintFurrer.git
SMART_WATCH_SITE_METHOD = git
SMART_WATCH_GIT_SUBMODULES = NO

define SMART_WATCH_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) $(TARGET_CONFIGURE_OPTS) -C $(@D)/Application all
endef


define SMART_WATCH_INSTALL_TARGET_CMDS
	$(INSTALL) -m 0755 $(@D)/Application/user_int $(TARGET_DIR)/usr/bin
	
endef

$(eval $(generic-package))
