# Slopinux website

This repository contains the official website for [Slopinux](https://slopinux.github.io/). The [OS repository](https://github.com/Slopinux/slopinux) owns the source, specifications, test evidence and download status.

## Local preview

Run `python3 -m http.server 8000` from the repository root and visit <http://localhost:8000/>. The site has no installation or build step. Its content and graphics are served locally. Links to GitHub require connectivity.

## Updating the snapshot

`index.html` holds the published snapshot. Review upstream `docs/STATUS.md`, `docs/ROADMAP.md`, `docs/SLOPSH.md`, `docs/SLOPNET.md`, `docs/SPAM.md`, `docs/SPAM-HANDOFF.md`, `docs/DEPENDENCIES.md`, `README.md`, `Makefile`, and the repository’s release page before updating the dated status band, architecture stack, component list, roadmap and any affected FAQ or quick-start copy. Use the date in upstream status and the evidence recorded for each component. The current public-main snapshot has Stages 1–6 complete, Stage 8 work items 1–6 done and #7 implemented/merged (signed .slpkg archives, the CLI, dependency resolution, multiple versions, alias trees, selection and pinning), Stage 9 networking implemented and tested with owner completion declaration pending, and Stage 7 deferred. Next is Stage 8 #8: user/system scopes and independent profiles. The first #13 TLS primitives are merged; repositories, system/named profiles, the complete TLS client and the compiler remain planned. Database format 3 explicitly refuses development formats 1/2 without conversion (D-090). Preserve the Rust runtime exceptions; D-099 now permits stable Rust >= 1.96.0 with matching Clippy. Verify toolchain claims against DEPENDENCIES and check-env as README/STATUS retain historical pinned-toolchain notes.

Snapshot checked 2026-12-07 against fetched `origin/main`, OS revision `00927f7b4fc5d9d9288c3a9c5beac3d4a13ba9cc`. It adds PR #106 (SPAM versions/alias trees/pinning) and #107 (TLS primitives) to the prior snapshot. STATUS records targeted local checks for these features; the older full host/22-suite KVM result belongs to PR #99 and predates these merges. GitHub CI run [47733213390](https://github.com/Slopinux/slopinux/actions/runs/47733213390) on this exact revision passed all three jobs: `make check`, `make check (root)` in the isolated CI container, and `make run-tests` (22 suites). Do not treat the earlier full pass as validation of the new code. These are upstream results, not OS tests rerun for this site update. The SPAM handoff’s PR-stack status is historical; STATUS’s next tasks and ROADMAP take precedence. Branch-only Stage 7 security commits and the OS working tree’s uncommitted penetration-test claims are excluded from this public-main snapshot.

The default development boot now uses kernel-specific virtio drivers and QEMU NAT; the plain shell initramfs stays kernel-independent. Verify kernel/module requirements and command targets against README, Makefile and SLOPNET. For slopctl, check slopinit’s system suites. Component badges require documented evidence, not just a source directory. Keep fixed review findings distinct from residual policy and independent-review gaps.

## Documentation

The guides under `docs/` are plain HTML served from their own URLs. `docs/slopsh/` covers the shell language and current limits; `docs/networking/` covers slopnet, the shared resolver and TCP APIs, guest test requirements and open follow-ups. Update guide content alongside changes to the corresponding upstream interfaces or commands. If you add or rename a guide, update the topic navigation and adjacent-guide links in the affected pages. Section IDs power the “On this page” links.

## Files

- `index.html` contains the content and semantic markup, including the project snapshot.
- `site.css` contains layout, visual tokens and responsive styles.
- `site.js` enhances mobile navigation and copy controls.
- `assets/brand/` contains the official OS logo files from `assets/logo/`. The standalone SVGs have transparent backgrounds for use on the site. `assets/social.png` is the static social card composed using the official drop.

## Checks and deployment

Run `node --check site.js` to validate JavaScript syntax. In the local preview, check desktop and mobile layouts, keyboard navigation, the FAQ, all copy buttons and the static mascot under reduced-motion emulation. Check that the content and links remain usable with JavaScript disabled.

Validation performed for the initial 2026-12-07 update: all eight pages at 1440 px and 390 px, desktop homepage and mobile networking visual previews, 56 local URLs/assets/fragments, and 26 GitHub source links checked against fetched git objects. One stale upstream roadmap fragment was removed. All 11 copy controls matched clipboard contents; denied-clipboard fallback, keyboard skip/menu/Escape/FAQ controls, reduced-motion static mascot and JavaScript-disabled mobile navigation passed. No page or console errors were observed during the page sweep. `node --check site.js` and `git diff --check` passed. GitHub’s releases API returned an empty list. OS binaries and suites were not run for this website update.

Follow-up refresh to `00927f7` on 2026-12-07: repeated all eight page checks at 1440 px and 390 px, visually reviewed the desktop status band and mobile package/version section, checked 58 local URLs/assets/fragments and 26 upstream source links, and repeated all 11 clipboard controls, denied-clipboard fallback, keyboard skip/menu/Escape/FAQ and reduced-motion checks. No overflow or page/console errors were observed in the page sweep. JavaScript syntax and diff whitespace checks passed. Exact-revision upstream CI passed all three jobs; OS suites were not rerun locally.

GitHub Pages is configured to deploy from the root of `main` in this website repository. Merge the changes into `main` to publish them. `.nojekyll` serves the static files directly. The repository’s MIT license is in `LICENSE`.
