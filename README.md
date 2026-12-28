# Slopinux website

This repository contains the official website for [Slopinux](https://slopinux.github.io/). The [main repository](https://github.com/Slopinux/slopinux) owns the images, the SDK, the whole-system documents and the download status. Each component’s source, reference, tests and status are in [its own repository](https://github.com/Slopinux/slopinux/blob/main/docs/DECENTRALIZATION.md#the-repository-of-each-program).

## Local preview

The root site is plain HTML, CSS and JavaScript. The wiki under `/wiki/` is generated from the `wiki` submodule ([Slopinux/slopinux-wiki](https://github.com/Slopinux/slopinux-wiki)) by the `slopwiki` generator, which is a second submodule. After cloning, initialize both and build the deployable tree:

```sh
git submodule update --init --recursive
make check
make site
python3 -m http.server 8000 --directory _site
```

Visit <http://localhost:8000/> for the main site and <http://localhost:8000/wiki/> for the wiki. `make site` writes the deployable tree to `_site/`; `make check` validates `site.js` and runs the wiki's deterministic build and link checks. The checks need Python 3.10+, `make` and Node.js; the wiki build itself needs only Python. Links to GitHub require connectivity.

## Updating the snapshot

`index.html` holds the published snapshot. Before updating the dated status band, architecture stack, component list, roadmap and any affected FAQ or quick-start copy, review:

- in the main repository: `README.md`, `Makefile`, the CI workflow, and in `docs/`: `STATUS.md`, `ROADMAP.md`, `DECENTRALIZATION.md`, `DEPENDENCIES.md`, `TESTING.md`, `ARCHITECTURE.md`, `stage10/STATUS.md`, `slopuser/STATUS.md` and `spam/LIVE-REPO.md`;
- in each component’s repository: `docs/COMPONENT/README.md` where it exists, `docs/COMPONENT/STATUS.md`, tags and releases. The main repository’s copies of moved components can be older;
- merged pull requests, open issues and the release pages of all of them.

Use the evidence recorded for each component. A directory can establish a source link; status badges require documented evidence. Pin links to files by commit, in the repository that owns the file. The repository table in `docs/contributing/index.html` lists the latest release of each component.

The 2026-12-28 snapshot tracks the main repository at [22baa53b](https://github.com/Slopinux/slopinux/commit/22baa53b98cebef6de4372f36e2e04b10abc8808) and the `main` branch of each component’s repository on that day. Stages 1–6 are complete. Stage 9 networking is implemented and tested, with the owner’s completion declaration pending. Stage 7 is deferred; audit issues #131–#143 and policy issues #115–#119 are closed. Stage 8 is current: SPAM items #1–#13 and compiler items 14a–14n are merged, and 14k–14n await owner acceptance. The Stage 10 disk, installer and Live media are system-tested in QEMU. There is no image release.

Some upstream text was behind the code when checked. The main README still calls package repositories later work, and SPAM’s `STATUS.md` still lists `install --build NAME` and HTTPS recipe sources as missing, although SPAM’s README documents both and its source accepts the options. Several documents say that the kernel has no release, but [v7.4-1](https://github.com/Slopinux/kernel/releases/tag/v7.4-1) was published on 2026-12-28. The site follows the code and the release pages in these cases.

[CI run 52207772163](https://github.com/Slopinux/slopinux/actions/runs/52207772163) at 18a25523 was the last completed run on `main` and passed all five jobs. [Run 52289416972](https://github.com/Slopinux/slopinux/actions/runs/52289416972) for the snapshot was pending when checked. Keep test results tied to their specific revisions. No OS tests were run for this site update.

The wiki and generator are pinned as submodules. Refresh their pointers with `git submodule update --remote wiki slopwiki` when the wiki or generator changes, review the diff and rerun `make check`.

## Documentation

The guides under `docs/` are plain HTML served from their own URLs. `docs/slopsh/` covers the shell language and current limits; `docs/build/` covers the development images and the disk, installer and Live media; `docs/contributing/` has the table of repositories; `docs/slopcc/` covers the compiler, `cc`, self-hosting checks and package builds; `docs/slopgfx/` covers the graphics image, desktop and its apps, graphical login, scripted controls, KMS/benchmark, host-only labs and limits; `docs/networking/` covers slopnet, the shared resolver and TCP APIs, guest test requirements and open follow-ups. Update guide content alongside changes to the corresponding upstream interfaces or commands. If you add or rename a guide, update the topic navigation and adjacent-guide links in the affected pages. Section IDs power the “On this page” links.

The wiki lives in the `wiki/` submodule and is built into `/wiki/`. Edit its `pages/*.md` files in the [Slopinux/slopinux-wiki](https://github.com/Slopinux/slopinux-wiki) repository and follow its `pages/editing.md` guide. The generated wiki uses relative links, so it works unchanged under the `/wiki/` subpath.

## Files

- `index.html` contains the content and semantic markup, including the project snapshot.
- `site.css` contains layout, visual tokens and responsive styles.
- `site.js` enhances mobile navigation and copy controls.
- `assets/brand/` contains the official OS logo files from `assets/logo/`. The standalone SVGs have transparent backgrounds for use on the site. `assets/social.png` is the static social card composed using the official drop.
- `Makefile` checks and builds the deployable `_site/` tree.
- `wiki/` is the `Slopinux/slopinux-wiki` submodule; `slopwiki/` is the generator submodule used at build time.
- `.github/workflows/pages.yml` builds `_site/` and deploys it to GitHub Pages.

## Checks and deployment

Run `node --check site.js` to validate JavaScript syntax. In the local preview, check desktop and mobile layouts, keyboard navigation, the FAQ, all copy buttons and the static mascot under reduced-motion emulation. Check that the content and links remain usable with JavaScript disabled.

On 2026-12-28, headless Chrome checks covered all ten pages at 1440 and 390 px with no horizontal overflow, console errors or page errors. All 20 copy controls passed the text of their block to a stubbed clipboard. The mobile menu’s keyboard controls and focus return, the reduced-motion mascot and the homepage with JavaScript disabled passed. The homepage, build guide and contributing guide were reviewed as screenshots. Local links and anchors, and the paths and anchors of all pinned links, were checked against the website and the source trees, and the other links returned 200. `node --check site.js` and `git diff --check` passed.

Those headless layout checks predate the wiki integration. After adding the wiki on the same day, `make check`, `make site`, `git diff --check` and an offline HTTP crawl of all 33 HTML pages, their local links and anchors, stylesheets and wiki assets passed.

GitHub Pages deploys the `_site/` artifact from the `Deploy website` GitHub Actions workflow. The workflow checks out both submodules, runs `make check` and `make site`, and uploads the result with `actions/deploy-pages`; the repository’s Pages publishing source must be set to GitHub Actions. Merge the changes into `main` to publish them. `.nojekyll` is included in the artifact to serve the static files directly. The repository’s MIT license is in `LICENSE`; the wiki submodule is also MIT-licensed.
