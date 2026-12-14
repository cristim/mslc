#!/usr/bin/env python3
"""Checks that src/stdlib_names.inc is what scripts/gen_stdlib_names.py generates.

The generator reads the Metal toolchain's headers, which only a machine with Apple's
toolchain has; without them (or with headers of another version than the file was
generated from) the check is skipped, exit code 77.

Usage: stdlib_names_test.py <scripts/gen_stdlib_names.py> <src/stdlib_names.inc>
"""

import glob
import os
import re
import subprocess
import sys


def headers():
    try:
        metal = subprocess.run(["xcrun", "-sdk", "macosx", "-f", "metal"], capture_output=True, text=True, check=True)
    except (OSError, subprocess.CalledProcessError):
        return None
    root = os.path.dirname(os.path.dirname(os.path.realpath(metal.stdout.strip())))
    found = sorted(glob.glob(os.path.join(root, "metal", "*", "lib", "clang", "*", "include", "metal")))
    return found[-1] if found else None


def main():
    generator, committed = sys.argv[1], sys.argv[2]
    directory = headers()
    if not directory:
        print("skipped: no Metal toolchain headers on this machine")
        return 77
    have = open(committed).read()
    version = re.search(r"clang/([0-9.]+)/", directory + "/")
    if not version or "(metalfe-%s)" % version.group(1) not in have:
        print("skipped: the headers here are not the version the file was generated from")
        return 77
    want = subprocess.run([sys.executable, generator, directory], capture_output=True, text=True, check=True).stdout
    if want != have:
        print("src/stdlib_names.inc is stale: regenerate it with scripts/gen_stdlib_names.py %s" % directory)
        return 1
    return 0


sys.exit(main())
