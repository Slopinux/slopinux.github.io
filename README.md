# Slopinux website

This repository contains the official website for [Slopinux](https://slopinux.github.io/). The [OS repository](https://github.com/Slopinux/slopinux) owns the source, specifications, test evidence and download status.

## Local preview

Run `python3 -m http.server 8000` from the repository root and visit <http://localhost:8000/>. The site has no installation or build step. Its content and graphics are served locally. Links to GitHub require connectivity.

## Updating the snapshot

`index.html` holds the published snapshot. Review upstream `docs/STATUS.md`, `docs/ROADMAP.md`, `docs/DEPENDENCIES.md`, `docs/TESTING.md`, `docs/ARCHITECTURE.md`, `docs/slopsh/README.md`, `docs/slopnet/README.md`, `docs/slopgfx/README.md`, `docs/sloptls/README.md`, `docs/spam/README.md`, `docs/spam/LIVE-REPO.md`, `README.md`, `Makefile`, `docs/slopcc/README.md`, the CI workflow, merged pull requests and open review issues, and the repository’s release page before updating the dated status band, architecture stack, component list, roadmap and any affected FAQ or quick-start copy. Use the date in upstream status and the evidence recorded for each component. A directory can establish a source link; status badges require documented evidence.

The 2026-12-20 snapshot tracks public [main at 9a9de1cb](https://github.com/Slopinux/slopinux/commit/9a9de1cbe9236c1d91c7ca39d5590c6d886f88aa). Stages 1–6 are complete. Stage 9 networking is implemented and tested, with the owner’s completion declaration pending. Stage 7 is deferred. Ten of the 13 December 8 audit issues have closed, including [#135](https://github.com/Slopinux/slopinux/issues/135). Issues #131–#133 and policy questions #115–#119 remain open.

Stage 8 is current. SPAM items #1–#13 and compiler items 14a–14n are merged. The first-parent history confirms the merges through [#387](https://github.com/Slopinux/slopinux/pull/387), even where the roadmap still describes review branches. STATUS rates slopcc unit-tested. Owner acceptance remains open for UBSan instrumentation, self-hosting and package delivery. The QEMU package test uses a local repository. Live test publication requires a key holder. Both the compiler and the optional Rust toolchain stay outside default images. GitHub listed no releases.

[Snapshot CI run 50644792249](https://github.com/Slopinux/slopinux/actions/runs/50644792249) was pending when checked. The workflow defines six jobs covering ordinary and isolated root host checks, 45 QEMU suites, component tests and two stage-2 compiler suites. Keep earlier test results tied to their specific revisions. No OS tests were run for this site update.

## Documentation

The guides under `docs/` are plain HTML served from their own URLs. `docs/slopsh/` covers the shell language and current limits; `docs/slopcc/` covers the merged compiler, self-hosting checks, package builds and open review findings; `docs/slopgfx/` covers the graphics image, desktop, PTY terminal, scripted controls, KMS/benchmark, host-only labs and limits; `docs/networking/` covers slopnet, the shared resolver and TCP APIs, guest test requirements and open follow-ups. Update guide content alongside changes to the corresponding upstream interfaces or commands. If you add or rename a guide, update the topic navigation and adjacent-guide links in the affected pages. Section IDs power the “On this page” links.

## Files

- `index.html` contains the content and semantic markup, including the project snapshot.
- `site.css` contains layout, visual tokens and responsive styles.
- `site.js` enhances mobile navigation and copy controls.
- `assets/brand/` contains the official OS logo files from `assets/logo/`. The standalone SVGs have transparent backgrounds for use on the site. `assets/social.png` is the static social card composed using the official drop.

## Checks and deployment

Run `node --check site.js` to validate JavaScript syntax. In the local preview, check desktop and mobile layouts, keyboard navigation, the FAQ, all copy buttons and the static mascot under reduced-motion emulation. Check that the content and links remain usable with JavaScript disabled.

On 2026-12-20, Chromium checks covered all ten pages at 1440 and 390 px with no horizontal overflow, console errors or page errors. Homepage and compiler guide screenshots were reviewed at both widths. All 17 copy controls matched the clipboard. The selection fallback, mobile menu keyboard controls and focus return, skip link, compiler FAQ, reduced-motion mascot and JavaScript-disabled homepage and compiler guide passed. Local links and snapshot paths were checked against the website and OS trees. `node --check site.js` and `git diff --check` passed.

GitHub Pages is configured to deploy from the root of `main` in this website repository. Merge the changes into `main` to publish them. `.nojekyll` serves the static files directly. The repository’s MIT license is in `LICENSE`.
