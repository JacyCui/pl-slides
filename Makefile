PROJECT_ROOT := .
BUILD_DIR    := ./build
FONT_DIR     := ./fonts
TC    	     := typst compile
TC_FLAGS     := --root $(PROJECT_ROOT)

SRC_DIRS := $(patsubst %/main.typ,%,$(wildcard */main.typ))
SRC_TYPS := $(shell find $(PROJECT_ROOT) -name '*.typ')
TARGETS  := $(addprefix $(BUILD_DIR)/,$(addsuffix .pdf,$(SRC_DIRS)))

$(BUILD_DIR)/%.pdf: %/main.typ $(SRC_TYPS)
	@mkdir -p $(dir $@)
	@echo "$< ==> $@"
	@$(TC) $< $@ $(TC_FLAGS)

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
