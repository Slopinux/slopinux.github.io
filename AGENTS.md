# Maintaining the Slopinux website

- Make website changes in this repository. Read the OS repository for evidence and official assets.
- Keep the implementation and copy AI-written, with human direction and review.
- Use upstream STATUS and ROADMAP as the authority for project state. Record the snapshot date. Preserve distinctions between implemented, tested, complete and planned work, including open review follow-ups.
- Verify build commands against upstream README and Makefile. Keep privileged Slopinux tools inside QEMU. Label illustrative output and link to evidence for claims about tests.
- Keep the content in semantic HTML and use JavaScript as progressive enhancement. Preserve keyboard access, visible focus, contrast and the static mascot for reduced motion.
- Host the official artwork locally. Keep the root site static and deployable to GitHub Pages, and preserve the MIT license. The wiki is generated from the pinned `wiki` and `slopwiki` submodules into `/wiki/`; keep its links relative.
- Keep platform documentation in the `wiki` submodule (`Slopinux/slopinux-wiki`). The `docs/` directory in this repository contains only redirects for retired `/docs/...` URLs; do not add guides there. Link to wiki pages instead of duplicating their content.
- Run `make check` and `make site`, then preview the `_site/` tree at desktop and mobile sizes. Check links, keyboard controls, clipboard behavior and console errors. Report checks actually performed.
