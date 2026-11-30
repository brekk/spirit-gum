version.lock:
	madlib install

README.md: madlib.json
	pilcrow --input README.md --repo 'brekk/spirit-gum' --auto


.PHONY: clean
clean:
	rm -r $(BUILD_DIR)
