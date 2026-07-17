.PHONY: run clean rebuild rr

BUILDDIR := build
SRCDIR   := src
DEPSDIR  := deps

TARGET   := $(BUILDDIR)/abc
MAIN     := $(SRCDIR)/main.pas

all: $(TARGET)

$(TARGET): $(MAIN)
	mkdir -p $(dir $@)
	fpc $< -Fu$(DEPSDIR)/raylib/src -o$@

run: $(TARGET)
	$(TARGET)

clean:
	rm -rf $(BUILDDIR)

rebuild: clean $(TARGET)
rr: rebuild run
