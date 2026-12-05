# Slopinux website

This repository contains the official website for [Slopinux](https://slopinux.github.io/). The [OS repository](https://github.com/Slopinux/slopinux) owns the source, specifications, test evidence and download status.

## Local preview

Run `python3 -m http.server 8000` from the repository root and visit <http://localhost:8000/>. The site has no installation or build step. Its content and graphics are served locally. Links to GitHub require connectivity.

## Updating the snapshot

`index.html` holds the published snapshot. Review upstream `docs/STATUS.md`, `docs/ROADMAP.md`, `docs/SLOPSH.md`, `docs/SLOPNET.md`, `docs/SPAM.md`, `docs/SPAM-HANDOFF.md`, `docs/DEPENDENCIES.md`, `README.md`, `Makefile`, and the repository’s release page before updating the dated status band, architecture stack, component list, roadmap and any affected FAQ or quick-start copy. Use the date in upstream status and the evidence recorded for each component. The current snapshot has Stages 1–6 complete, Stage 8 SPAM foundations tested, Stage 9 networking merged and tested (owner completion declaration pending), and Stage 7 deferred; the SPAM CLI remains planned. Preserve the Rust runtime exceptions and pinned toolchain requirements. For slopctl, check the slopinit system tests because upstream tracks the client under slopinit. Slopbox and slopsh are tracked as components; review their host suites, QEMU smoke checks and documented subsets before changing their badges or copy. A directory can establish a source link. Status requires documented evidence.

The snapshot was checked against the public default branch and the matching documentation at OS revision `fc9f93ca72cc28c4d7025cde30a6a28edfa825fc` (2026-12-05). This includes PR #67 (networking) and #89 (the updated SPAM handoff). STATUS retains older emulated-run notes; the later handoff records native x86_64 host checks and 19 QEMU suites passing at `8c02245`. Updates preserve the distinction between tested work and owner-declared stage completion.

## Documentation

The guides under `docs/` are plain HTML served from their own URLs. `docs/slopsh/` covers the shell language and current limits; `docs/networking/` covers slopnet, the shared resolver and TCP APIs, guest test requirements and open follow-ups. Update guide content alongside changes to the corresponding upstream interfaces or commands. If you add or rename a guide, update the topic navigation and adjacent-guide links in the affected pages. Section IDs power the “On this page” links.

## Files

- `index.html` contains the content and semantic markup, including the project snapshot.
- `site.css` contains layout, visual tokens and responsive styles.
- `site.js` enhances mobile navigation and copy controls.
- `assets/brand/` contains the official OS logo files from `assets/logo/`. The standalone SVGs have transparent backgrounds for use on the site. `assets/social.png` is the static social card composed using the official drop.

## Checks and deployment

Run `node --check site.js` to validate JavaScript syntax. In the local preview, check desktop and mobile layouts, keyboard navigation, the FAQ, all copy buttons and the static mascot under reduced-motion emulation. Check that the content and links remain usable with JavaScript disabled.

GitHub Pages is configured to deploy from the root of `main` in this website repository. Merge the changes into `main` to publish them. `.nojekyll` serves the static files directly. The repository’s MIT license is in `LICENSE`.
