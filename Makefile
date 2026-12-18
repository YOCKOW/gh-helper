PREFIX=/usr/local

path_to_this_file := $(abspath $(lastword $(MAKEFILE_LIST)))
repository_dir := $(shell dirname "$(path_to_this_file)")

build:
	@echo Nothing to build.

clean:
	@echo Nothing to clean.

test: build
	SSTest "$(repository_dir)/tests"

install: build
	@cp -vaf "$(repository_dir)/bin"/* "$(PREFIX)/bin"
