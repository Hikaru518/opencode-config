INSTALL_DIR := $(HOME)/.local/bin
SCRIPT      := $(PWD)/bin/opencode-config-init

install:
	mkdir -p "$(INSTALL_DIR)"
	chmod +x "$(SCRIPT)"
	ln -sf "$(SCRIPT)" "$(INSTALL_DIR)/opencode-config-init"
	@echo "Installed: opencode-config-init → $(INSTALL_DIR)/opencode-config-init"
	@echo ""
	@echo "Make sure $(HOME)/.local/bin is in your PATH. Add to ~/.zshrc if needed:"
	@echo '  export PATH="$$HOME/.local/bin:$$PATH"'

uninstall:
	rm -f "$(INSTALL_DIR)/opencode-config-init"
	@echo "Uninstalled opencode-config-init"

.PHONY: install uninstall
