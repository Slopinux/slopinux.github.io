# Slopinux website

This repository contains the official website for [Slopinux](https://slopinux.github.io/). The [OS repository](https://github.com/Slopinux/slopinux) owns the source, specifications, test evidence and download status.

## Local preview

Run `python3 -m http.server 8000` from the repository root and visit <http://localhost:8000/>. The site has no installation or build step. Its content and graphics are served locally. Links to GitHub require connectivity.

## Updating the snapshot

`index.html` holds the published snapshot. Review upstream `docs/STATUS.md`, `docs/ROADMAP.md`, `docs/DEPENDENCIES.md`, `docs/TESTING.md`, `docs/ARCHITECTURE.md`, `docs/slopsh/README.md`, `docs/slopnet/README.md`, `docs/slopgfx/README.md`, `docs/sloptls/README.md`, `docs/spam/README.md`, `docs/spam/LIVE-REPO.md`, `README.md`, `Makefile`, the open pull requests/issues for branch-only work, and the repository’s release page before updating the dated status band, architecture stack, component list, roadmap and any affected FAQ or quick-start copy. Use the date in upstream status and the evidence recorded for each component. A directory can establish a source link; status badges require documented evidence.

The snapshot was checked on 2026-12-19 against public `main` at OS revision `4e47f405912b33399cc84a145b4e166ad4217707`. The state at that revision: Stages 1–6 are complete; Stage 9 networking is implemented and tested with the owner’s completion declaration pending; Stage 8 is current with SPAM items #1–#13 merged (local/HTTP/HTTPS repositories, TLS 1.3, recipes/build sandbox, history/rollback, lockfiles, configuration, doctor, completion and cache clean) and remaining gaps (`install --build NAME`, HTTPS recipe sources, seccomp, build-cache cleanup, named groups); the display workstream is merged through prototype desktop, terminal, KMS, benchmark and host-only compatibility labs; the Rust host workstream merged native pthreads/thread-local storage and opt-in R5/R6 packages outside default images; Stage 7 is deferred and a 2026-12-08 security audit produced 13 public issues (#131–#143) of which nine are closed and #131–#133 and #135 remain open alongside policy issues #115–#119. The original `slopcc` compiler’s 14a–14m are implemented on open stacked branches/PRs and 14n is planned; none of that stack is merged into `main`. Database format 4 is current (format 3 is rewritten as 4; development formats 1/2 are refused), and stable Rust >= 1.96.0 with matching Clippy is permitted by D-099. Preserve the runtime and optional-package distinctions from AGENTS.md and STATUS.md.

GitHub CI run [50450793246](https://github.com/Slopinux/slopinux/actions/runs/50450793246) on `4e47f405` passed all three jobs: `make check` as an ordinary user, `make check (root)` in the isolated CI container, and `make run-tests` across the 32 QEMU suite targets listed by the Makefile. These are upstream results, not OS tests rerun for this site update. Branch-only compiler, display-lab and Rust package work stays distinct from the public-main state; release images and an installer remain Stage 10 goals.

## Documentation

The guides under `docs/` are plain HTML served from their own URLs. `docs/slopsh/` covers the shell language and current limits; `docs/slopcc/` covers the original compiler plan and its open branch stack; `docs/slopgfx/` covers the graphics image, desktop, PTY terminal, scripted controls, KMS/benchmark, host-only labs and limits; `docs/networking/` covers slopnet, the shared resolver and TCP APIs, guest test requirements and open follow-ups. Update guide content alongside changes to the corresponding upstream interfaces or commands. If you add or rename a guide, update the topic navigation and adjacent-guide links in the affected pages. Section IDs power the “On this page” links.

## Files

- `index.html` contains the content and semantic markup, including the project snapshot.
- `site.css` contains layout, visual tokens and responsive styles.
- `site.js` enhances mobile navigation and copy controls.
- `assets/brand/` contains the official OS logo files from `assets/logo/`. The standalone SVGs have transparent backgrounds for use on the site. `assets/social.png` is the static social card composed using the official drop.

## Checks and deployment

Run `node --check site.js` to validate JavaScript syntax. In the local preview, check desktop and mobile layouts, keyboard navigation, the FAQ, all copy buttons and the static mascot under reduced-motion emulation. Check that the content and links remain usable with JavaScript disabled.

Validation performed for the 2026-12-19 update: all 10 HTML pages at 1440, 1000 and 390 px had no horizontal overflow, console errors or page errors; screenshots of the homepage and new slopgfx guide at 1440 and 390 px were reviewed. The local HTML parser checked 281 local references (files and fragments) with zero errors, and 59 unique GitHub `Slopinux/slopinux` links were checked: snapshot blob/tree paths and fragments against upstream git objects, the 13 open slopcc PR links returned HTTP 200, and the CI run was read through GitHub’s API. All 17 copy controls matched the clipboard text; the denied-clipboard fallback selected the code and reported its status. Mobile menu keyboard open/Escape/focus handling, the skip link, FAQ disclosure, reduced-motion static mascot versus normal motion blink asset, and JavaScript-disabled homepage/slopgfx content all passed. Upstream’s exact-revision CI passed all three jobs on the snapshot; the GitHub releases API returned an empty list. `node --check site.js` and `git diff --check` passed. OS binaries and suites were not run for this website update.

GitHub Pages is configured to deploy from the root of `main` in this website repository. Merge the changes into `main` to publish them. `.nojekyll` serves the static files directly. The repository’s MIT license is in `LICENSE`.
