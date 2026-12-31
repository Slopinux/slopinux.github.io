#!/usr/bin/env python3
"""The download page must describe exactly the files that images.lock names.

A new pin changes the lock and the page, and one is easily forgotten.
"""
from pathlib import Path
import re
import sys

ROOT = Path(__file__).resolve().parents[1]
FILES = {"slopinux.iso", "slopinux.iso.report", "slopinux.iso.disk.report",
         "slopinux-live.iso", "slopinux-live.iso.report"}

lock = [line for line in (ROOT / "images.lock").read_text().splitlines() if not line.startswith("#")]
page = (ROOT / "download/index.html").read_text()
commits = [match[1] for line in lock if (match := re.fullmatch(r"commit ([0-9a-f]{40})", line))]
sums = {match[2]: match[1] for line in lock if (match := re.fullmatch(r"([0-9a-f]{64})  (\S+)", line))}
problems = []
if len(commits) != 1 or sums.keys() != FILES or len(lock) != 1 + len(FILES):
    problems.append(f"images.lock does not have one commit and the SHA-256 of {', '.join(sorted(FILES))}")
linked = set(re.findall(r"github\.com/Slopinux/slopinux/blob/(\w+)/", page))
if linked != set(commits):
    problems.append(f"the page links to {', '.join(sorted(linked))} and not only to {', '.join(commits)}")
shown = re.findall(r'<code class="sum">(\w+)</code>', page)
if shown != [sums.get("slopinux-live.iso"), sums.get("slopinux.iso")]:
    problems.append("the page does not show the SHA-256 of the Live ISO and then of the installer")
problems += [f"the page has no link to {name}" for name in sorted(FILES) if f'href="{name}"' not in page]
# The licences of what is in the ISOs (Slopinux/slopinux#641).
problems += [f"the page has no link to {path.name}" for path in sorted((ROOT / "download").glob("*.txt"))
             if f'href="{path.name}"' not in page]
problems += [f"there is no download/{name}" for name in ("GPL-2.0.txt", "MIT-slopinux.txt", "MIT-rust.txt", "Unicode-3.0.txt")
             if not (ROOT / "download" / name).is_file()]
if problems:
    sys.exit("\n".join(f"check_images: {problem}" for problem in problems))
print("check_images: PASS")
