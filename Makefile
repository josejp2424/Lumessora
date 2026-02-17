PREFIX ?= /usr/local
DESTDIR ?=

APPDIR := $(DESTDIR)$(PREFIX)/brightness-control
BINDIR_USR := $(DESTDIR)/usr/bin
BINDIR_LOCAL := $(DESTDIR)$(PREFIX)/bin
DESKTOPDIR := $(DESTDIR)/usr/share/applications

install:
	install -d "$(APPDIR)" "$(APPDIR)/icons" "$(BINDIR_USR)" "$(BINDIR_LOCAL)" "$(DESKTOPDIR)" "docs/screenshots"
	install -m 755 usr/local/brightness-control/Lumessora.py "$(APPDIR)/Lumessora.py"
	install -m 755 usr/local/brightness-control/gksu "$(APPDIR)/gksu"
	install -m 644 usr/local/brightness-control/Lumessora.svg "$(APPDIR)/Lumessora.svg"
	install -m 644 usr/local/brightness-control/icons/gksu.svg "$(APPDIR)/icons/gksu.svg"
	install -m 644 usr/local/brightness-control/brightness-control.desktop "$(APPDIR)/brightness-control.desktop"
	install -m 755 usr/local/bin/brightness-control-start "$(BINDIR_LOCAL)/brightness-control-start"
	install -m 755 usr/bin/brightness-control "$(BINDIR_USR)/brightness-control"
	install -m 644 usr/share/applications/brightness-control.desktop "$(DESKTOPDIR)/brightness-control.desktop"
	@echo "Installed Lumessora."

uninstall:
	rm -f "$(BINDIR_USR)/brightness-control"
	rm -f "$(BINDIR_LOCAL)/brightness-control-start"
	rm -f "$(DESKTOPDIR)/brightness-control.desktop"
	rm -rf "$(APPDIR)"
	@echo "Removed Lumessora."
