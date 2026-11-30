# iclirius/homebrew-tap

Public Homebrew tap for Iclirius.

## Install RC74 (macOS Apple Silicon)

```bash
brew tap iclirius/tap
brew install iclirius/tap/iclirius
iclirius --version
```

The formula installs the `1.0.0-rc.74` prerelease from the signed-by-checksum
offline bundle. Bundle SHA-256:
`c29522a63da7d1029484ae88936f3de2346fd713453f0a7bd2b50db45f3e56f4`.
Wheel SHA-256:
`e0940bdd247de8c1902ded56ae452f1c2601a755086e9db2d2dbc6bb1a41c37c`.
Distribution release and installation instructions:
https://github.com/iclirius/iclirius-distribution/releases/tag/v1.0.0-rc.74

RC74 is a prerelease, not V1 STABLE and not a certification of all 71
requirements. The starter profile enables Agent and local Qwen. Historical
MEMORY, Telegram, Council, WRITE/EXECUTE, external model escalation, web,
runtime bridge and bulk BOOK ingestion remain disabled. It does not migrate
production data or create a replacement MEMORY vault. Real BOOK, CORE-4 and
Ledger compatibility is not certified; P03/D1 remains NO-GO and F12-R02 is
pending.

The prior RC55 release and historical Git data remain intact.
