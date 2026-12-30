.PHONY: install update uninstall where

install:
	@./install.sh install

update:
	@git pull --ff-only
	@./install.sh install

uninstall:
	@./install.sh uninstall

# Shows which Mods folder will be used
where:
	@./install.sh where
