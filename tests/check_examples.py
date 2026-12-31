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
        sums, live, install, disk, later = examples.by_id(
            page, "check-code", "live-code", "install-code", "disk-code", "later-code")
        self.downloaded(f"{sums}\n{live}\n", "slopinux-live.iso")
        self.downloaded(f"{sums}\n{install}\n{disk}\n", "slopinux.iso", starts=2)
        self.assertEqual(self.paste(f"{install}\n{disk}\n", mktemp="yes"), [])
        # A second try in the same terminal, which still knows the first machine. When a step of it fails, nothing
        # starts any more, also not with the box for the installed disk.
        self.assertEqual(len(self.paste(f"{install}\n{install}\n")), 2)
        for failure in ("printf changed >>slopinux.iso", "mktemp() { return 1; }", "truncate() { return 1; }"):
            with self.subTest(failure=failure):
                again = f"{install}\n{failure}\n{install}\nprintf slopinux.iso >slopinux.iso\n{disk}\n"
                self.assertEqual(len(self.paste(again)), 1)
        # On another day, in a terminal that knows neither boot nor vm.
        starts = self.paste(f"{sums}\n{install}\nunset -f boot; unset vm\n{later}\n")
        self.assertEqual(len(starts), 2)
        self.assertRegex(starts[1], r"file=\S+/slopinux-vm\.\w+/disk\.img,")
        self.assertEqual(self.paste(f"{later}\n"), [])


if __name__ == "__main__":
    unittest.main()
