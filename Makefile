HOST ?= disbelieff-pc

.PHONY: build switch

build:
	darwin-rebuild build --flake "path:.#$(HOST)"

switch:
	sudo darwin-rebuild switch --flake "path:.#$(HOST)"
