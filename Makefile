PACKAGE_NAME := parch-grub-theme
VERSION := 1.0.0

.PHONY: all dist clean

all: dist

dist:
	@echo "Creating tarball..."
	@mkdir -p /tmp/$(PACKAGE_NAME)-$(VERSION)/src/icons
	@cp -r src/* /tmp/$(PACKAGE_NAME)-$(VERSION)/src/
	@cp install.sh /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp LICENSE /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp README.md /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp PKGBUILD /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cp parch-grub-theme.install /tmp/$(PACKAGE_NAME)-$(VERSION)/
	@cd /tmp && tar czf $(PACKAGE_NAME)-$(VERSION).tar.gz $(PACKAGE_NAME)-$(VERSION)
	@mv /tmp/$(PACKAGE_NAME)-$(VERSION).tar.gz .
	@rm -rf /tmp/$(PACKAGE_NAME)-$(VERSION)
	@echo "Created $(PACKAGE_NAME)-$(VERSION).tar.gz"

clean:
	@rm -f $(PACKAGE_NAME)-$(VERSION).tar.gz
	@echo "Cleaned"
