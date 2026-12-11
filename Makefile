PROJECT_ROOT := .
BUILD_DIR    := build
LIB_DIR      := lib
FONT_DIR     := fonts
SHARED_DIR   := $(LIB_DIR) $(FONT_DIR)

TC    	     := typst compile
TC_FLAGS     := --root $(PROJECT_ROOT) --font-path $(FONT_DIR) --ignore-system-fonts

SRC_DIRS := $(patsubst %/main.typ,%,$(wildcard */main.typ))
TARGETS  := $(addprefix $(BUILD_DIR)/,$(addsuffix .pdf,$(SRC_DIRS)))

all: $(TARGETS)

help:
	@echo 'Run `make help` to see this message.'
	@echo 'Run `make` to build all slides.'
	@echo 'Run `make clean` to clean all build.'
	@echo 'Run `make TARGET` to build the target slide, where TARGET could be:'
	@printf '  * %s\n' $(SRC_DIRS)

clean:
	rm -rf $(BUILD_DIR)

$(SRC_DIRS): %: $(BUILD_DIR)/%.pdf
	@:

.PHONY: all clean help $(SRC_DIRS)

.SECONDEXPANSION:

$(BUILD_DIR)/%.pdf: %/main.typ $$(shell find $$* $(SHARED_DIRS) -type f 2>/dev/null)
	@mkdir -p $(dir $@)
	@echo "$< ==> $@"
	@$(TC) $< $@ $(TC_FLAGS)
