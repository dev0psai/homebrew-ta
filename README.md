<img src="img/ta-icon.png" width="80" align="right" alt="ta icon">

# homebrew-ta

ta (formerly tim-agent): a coding agent for the terminal.

**macOS / Linux (Homebrew):**

```
brew install dev0psai/ta/ta
```

**Windows:** `ta-<version>-setup.exe` from https://github.com/dev0psai/ta/releases (needs Node.js 22+), or `winget install ta` once it is listed.

Updates: `ta update` (or `/update` in a session) runs `brew upgrade` and reopens the session. An
install from the old tap (`dev0psai/tim-agent`) moves here by itself on its next `ta update`.

The formula installs the release tarball from https://github.com/dev0psai/ta/releases (checksum
pinned in the formula); ta's release workflow updates the formula for each release. Every release
passes a security gate first: secret scan, a check of what the package contains, `npm audit`,
registry signatures, OSV; the dependency tree is pinned (`npm-shrinkwrap.json`).
