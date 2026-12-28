PYTHON ?= python3
NODE ?= node
OUT := _site

.PHONY: site check clean

site:
	rm -rf "$(OUT)"
	mkdir -p "$(OUT)/wiki"
	cp -R index.html docs assets site.css site.js .nojekyll LICENSE "$(OUT)/"
	"$(PYTHON)" slopwiki/slopwiki.py wiki/pages --theme wiki/theme --search full -o "$(OUT)/wiki"
	rm -f "$(OUT)/wiki/.slopwiki"

check:
	"$(NODE)" --check site.js
	$(MAKE) -C wiki check

clean:
	rm -rf "$(OUT)"
