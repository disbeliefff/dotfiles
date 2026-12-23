HOST ?= disbelieff-pc
CONFIG_PATHS := Makefile flake.nix flake.lock .gitignore .sops.yaml hosts modules home dotfiles secrets

.PHONY: build switch commit push sync help

build:
	darwin-rebuild build --flake "path:.#$(HOST)"

switch:
	sudo darwin-rebuild switch --flake "path:.#$(HOST)"

commit:
	@git diff --quiet HEAD -- $(CONFIG_PATHS) || { \
		status=$$?; \
		[ "$$status" -eq 1 ] || exit "$$status"; \
		git diff --name-only --no-renames -z HEAD -- $(CONFIG_PATHS) | \
			git --literal-pathspecs commit --only -m "Update macOS configuration" \
				--pathspec-from-file=- --pathspec-file-nul; \
	}

push: commit
	git push

sync: switch
	@$(MAKE) --no-print-directory push

help:
	@printf '%s\n' \
		'make build   Build without applying (default).' \
		'make switch  Apply the configuration without Git actions.' \
		'make commit  Commit changed configuration files.' \
		'make push    Commit changed configuration files, then push.' \
		'make sync    Apply, commit configuration changes, then push.' \
		'' \
		'make commit and make push commit changed tracked or explicitly staged' \
		'files under CONFIG_PATHS. Stage new configuration files explicitly to' \
		'include them in the commit. Unrelated staged files remain untouched.' \
		'Push failure does not undo switch.'
