PYTHON ?= python3
NODE ?= node
OUT := _site

.PHONY: site images check clean

# The ISOs that images.lock names, in images/: from the website, or built with Docker. `make site` works
# without them, but then the links to them on the download page lead nowhere.
images:
	sh scripts/images.sh

site:
	rm -rf "$(OUT)"
	mkdir -p "$(OUT)/wiki"
	cp -R index.html docs download assets site.css site.js .nojekyll LICENSE "$(OUT)/"
	grep -E '^[0-9a-f]{64}  ' images.lock >"$(OUT)/download/SHA256SUMS"
	if [ -d images ]; then cp images/* "$(OUT)/download/" && cd "$(OUT)/download" && sha256sum --check --strict --quiet SHA256SUMS; fi
	"$(PYTHON)" slopwiki/slopwiki.py wiki/pages --theme wiki/theme --search full -o "$(OUT)/wiki"
	rm -f "$(OUT)/wiki/.slopwiki"

check:
	"$(NODE)" --check site.js
	"$(PYTHON)" tests/check_images.py
	"$(PYTHON)" -B tests/check_examples.py
	$(MAKE) -C wiki check

clean:
	rm -rf "$(OUT)" images
