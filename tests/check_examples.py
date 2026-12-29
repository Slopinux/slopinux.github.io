#!/usr/bin/env python3
"""The commands of the download page stop when something is wrong, like those of the wiki (wiki/tests/examples.py)."""
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "wiki/tests"))
import examples


class DownloadPage(examples.Examples):
    def test_commands(self):
        page = ROOT / "download/index.html"
        sums, live, install, disk = examples.by_id(page, "check-code", "live-code", "install-code", "disk-code")
        self.downloaded(f"{sums}\n{live}\n", "slopinux-live.iso")
        self.downloaded(f"{sums}\n{install}\n{disk}\n", "slopinux.iso", starts=2)
        self.assertEqual(self.paste(f"{install}\n{disk}\n", mktemp="yes"), [])


if __name__ == "__main__":
    unittest.main()
