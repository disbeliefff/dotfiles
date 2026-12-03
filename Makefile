HOST ?= disbelieff-pc
CONFIG_PATHS := Makefile flake.nix flake.lock .gitignore .sops.yaml hosts modules home dotfiles secrets

.PHONY: build switch sync help

build:
	darwin-rebuild build --flake "path:.#$(HOST)"

switch:
	sudo darwin-rebuild switch --flake "path:.#$(HOST)"

sync: switch
	@git diff --quiet HEAD -- $(CONFIG_PATHS) || { \
		status=$$?; \
		[ "$$status" -eq 1 ] || exit "$$status"; \
		git diff --name-only --no-renames -z HEAD -- $(CONFIG_PATHS) | \
			git --literal-pathspecs commit --only -m "Update macOS configuration" \
				--pathspec-from-file=- --pathspec-file-nul; \
	}
	git push

help:
	@printf '%s\n' \
		'make build   Build without applying (default).' \
		'make switch  Apply the configuration without Git actions.' \
		'make sync    Apply, commit configuration changes, then push.' \
		'' \
		'sync commits changed tracked or explicitly staged files under CONFIG_PATHS.' \
		'Stage new configuration files explicitly to include them in the commit.' \
		'Unrelated staged files remain untouched. Push failure does not undo switch.'
