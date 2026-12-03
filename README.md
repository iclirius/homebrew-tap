# iclirius/homebrew-tap

Public Homebrew tap for Iclirius.

## Install RC76 prerelease (macOS Apple Silicon)

```sh
brew tap iclirius/tap
brew install iclirius/tap/iclirius
iclirius --version
```

The formula installs Iclirius `1.0.0-rc.76` from a hash-verified offline
bundle. Bundle SHA-256:
`357784f289ab47b5491ec1edf3c9eff5fdbdd17274f213c0ec82343540d6c2db`.
Wheel SHA-256:
`e753f8403db5f0065bdd7e5bcfa23934ab84be7e74920cc1c7f4a85dab424a43`.
Release notes, checksums, installation guidance and provenance:
https://github.com/iclirius/iclirius-distribution/releases/tag/v1.0.0-rc.76

RC76 is a prerelease, not V1 STABLE and does not certify all 71 original
requirements. The conservative profile keeps MEMORY, Telegram polling,
Council, WRITE/EXECUTE, WEB research, external inference, runtime bridge and
bulk book ingestion disabled. The independent vault and recovery process
were demonstrated, but Keychain access from the daily sandbox remains
unverified. The generic catalog route has a known author-filter limitation.
This clean-install formula does not migrate personal data.

RC75 remains the private Gandalf rollback baseline. RC74 remains in public
release history; historical release tags are not overwritten.
