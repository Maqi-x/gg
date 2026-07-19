.PHONY: run clean rebuild rr

BUILDDIR := build
SRCDIR   := src
DEPSDIR  := deps

TARGET   := $(BUILDDIR)/gg
MAIN     := $(SRCDIR)/main.pas

SOURCES  := $(wildcard src/*.pas)

all: $(TARGET)

$(TARGET): $(SOURCES)
	mkdir -p $(dir $@)
	fpc $(MAIN) -gl -Fu$(DEPSDIR)/raylib/src -o$@

run: $(TARGET)
	$(TARGET)

clean:
	rm -rf $(BUILDDIR)

rebuild: clean $(TARGET)
rr: rebuild run
