CC ?= gcc
PKG_CONFIG ?= pkg-config
TARGET ?= zlibrary-gtk2
CFLAGS += -O2 -Wall -Wextra $(shell $(PKG_CONFIG) --cflags gtk+-2.0 libcurl json-c)
LDLIBS += $(shell $(PKG_CONFIG) --libs gtk+-2.0 libcurl json-c)
all: $(TARGET)
$(TARGET): src/main.c
	$(CC) $(CFLAGS) -o $@ $< $(LDLIBS)
clean:
	rm -f $(TARGET)
.PHONY: all clean
