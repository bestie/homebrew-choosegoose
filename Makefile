FORMULA    = choosegoose
TAP        = bestie/$(FORMULA)
LOCAL_PATH = $(shell pwd)

### Validate the tap locally

retap: untap tap

tap:
	brew tap --force $(TAP) $(LOCAL_PATH)
	@echo "Tap now reading from $(LOCAL_PATH)"

untap:
	brew untap --force $(TAP)

audit:
	brew audit --strict --online $(TAP)/$(FORMULA)

### Try installing

install:
	brew install --verbose --debug $(TAP)/$(FORMULA)

install-build:
	brew install --build-from-source --verbose --debug $(TAP)/$(FORMULA)

reinstall:
	brew uninstall --force $(FORMULA) 2>/dev/null || true
	brew install --build-from-source $(TAP)/$(FORMULA)

uninstall:
	brew uninstall --force $(FORMULA) 2>/dev/null || true

test: # requires installation
	brew test $(TAP)/$(FORMULA)

### Utilities

clean: uninstall untap clean-cache

clean-cache:
	brew cleanup --prune=all $(FORMULA)
