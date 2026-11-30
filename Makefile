BUILD_DIR := ./build
SOURCES := ./src

DEPS := $(foreach dir, $(SOURCES), $(wildcard $(dir)/*))


README.md: madlib.json
	pilcrow -i README.md --repo brekk/spirit-gum --auto


src/Version.mad: madlib.json
	cat madlib.json | jq ".version" | sed '1s@^@export VERSION = @' > src/Version.mad

version.lock:
	madlib install

.PHONY: clean
clean:
	rm -r $(BUILD_DIR)
