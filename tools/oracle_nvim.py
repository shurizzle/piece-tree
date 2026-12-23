"""The Neovim the oracle tools record from: `NVIM=<path>` (and `VIMRUNTIME=<runtime>`) name a 0.13.0 build; any other version stops the tool."""
import os, subprocess, sys

ORACLE = "NVIM v0.13.0"
NVIM = os.environ.get("NVIM", "nvim")
_version = subprocess.run([NVIM, "--version"], check=True, capture_output=True, text=True).stdout.splitlines()[0]
if _version != ORACLE:
    sys.exit(f"{NVIM} is {_version!r}, not {ORACLE!r}: set NVIM=<path> (and VIMRUNTIME=<runtime>) to a 0.13.0 build")
