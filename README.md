# homebrew-ta

ta (formerly tim-agent): a coding agent for the terminal, built on pi's core packages.

**macOS / Linux (Homebrew):**

```
brew install dev0psai/ta/ta
```

**Windows:** `tim-agent-<version>-setup.exe` from this repo's releases (needs Node.js 22+).

Updates: `ta update` (or `/update` in a session) runs `brew upgrade` and reopens the session. An
install from the old tap (`dev0psai/tim-agent`) moves here by itself on its next `ta update`.

Releases are published here by ta's release workflow: the npm tarball (still named `tim-agent-*`,
the package name) and its sha256, the formula (`Formula/ta.rb`), and the Windows installer. Every
release passes a security gate first: secret scan, a check of what the package contains,
`npm audit`, registry signatures, OSV; the dependency tree is pinned (`npm-shrinkwrap.json`).
