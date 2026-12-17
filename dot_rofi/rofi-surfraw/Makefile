ifndef PREFIX
  PREFIX=/usr/local
endif

.PHONY: all clean install test

all:

clean:

test:
	bash -n rofi-surfraw

install:
	install -Dm755 rofi-surfraw $(DESTDIR)$(PREFIX)/bin/rofi-surfraw
	install -Dm644 searchengines $(DESTDIR)$(PREFIX)/share/doc/searchengines
	install -Dm644 config $(DESTDIR)/etc/rofi-surfraw.conf
