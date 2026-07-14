PACKAGE_NAME := parch-grub-theme
VERSION := 1.0.0

SRC := theme.txt background.png logo.png \
       unifont-16.pf2 \
       din2014_regular_18.pf2 din2014_regular_20.pf2 din2014_regular_23.pf2 \
       terminus-14.pf2 terminus-16.pf2 \
       select_w.png select_c.png select_e.png

.PHONY: all dist install clean

all: dist

dist:
	@echo "Creating tarball..."
	@mkdir -p /tmp/$(PACKAGE_NAME)-$(VERSION)/icons
	@cp $(SRC) /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp PKGBUILD /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp install.sh /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp icons/*.png /tmp/$(PACKAGE_NAME)-$(VERSION)/icons/
	@cd /tmp && tar czf $(PACKAGE_NAME)-$(VERSION).tar.gz $(PACKAGE_NAME)-$(VERSION)
	@mv /tmp/$(PACKAGE_NAME)-$(VERSION).tar.gz .
	@rm -rf /tmp/$(PACKAGE_NAME)-$(VERSION)
	@echo "Created $(PACKAGE_NAME)-$(VERSION).tar.gz"

install:
	@echo "Installing locally..."
	@bash install.sh

clean:
	@rm -f $(PACKAGE_NAME)-$(VERSION).tar.gz
	@echo "Cleaned"
