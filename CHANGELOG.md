# Changelog

## Unreleased

- Move `clawdex`, `crabbox` and `peekaboo` to `openclaw/tap`. Installations from this tap were stuck on old versions (0.1.0, 0.41.5 and 4.5.0) and would never have been updated. If you don't use `openclaw/tap` yet, follow [Moved Packages](README.md#moved-packages) once.

- Install the published Poltergeist executables without a deprecated post-install hook and use Homebrew’s Watchman path helper.

- Reject blank updater and cask metadata options, incomplete target aliases and cask artifacts without a cask before fetching or writing recipes.
- Stop stalled release downloads after 30 seconds of socket inactivity and report connection failures without changing either recipe.

- Preserve following formula directives when converting platform blocks and keep Linux source URLs paired with their new checksums.

- Leave formulae and casks unchanged if a release download, checksum check or rendering step fails.

- Reject Linux installations of Poltergeist's macOS-only release binaries and verify that release updates preserve the platform requirement. Thanks @SebTardif!

- Let Homebrew offer CodexBar upgrades when self-updating casks are skipped; CodexBar disables Sparkle in Homebrew installations. Thanks @Ninzero!

- Fix tap tests and cask API metadata generation with Homebrew's explicit third-party tap trust requirement.

- Update sonoscli to 0.3.5 with the Go 1.27.3 security fix, signed native macOS archives, Linux support, and compatibility with verified release handoffs.

- Update Trimmy to 0.11.5 with existing-path quoting and synchronized standalone CLI version metadata.

- Run tap tests and cask API generation on Xcode 27 runners; validate updater workflow changes on pull requests without publishing metadata.

- Avoid starting Watchman when verifying the Poltergeist Homebrew dependency.

- Prepare sag for signed releases with native macOS/Linux archives, preserved signatures, and an explicit Linux ALSA runtime path.

- Update BlackBar to 0.3.2 with Sparkle installer security fixes.
- Update Nameplate to 0.4.0 with inward name-tag offsets across macOS, Windows, and Linux. Thanks @Czaruno!
- Remove deprecated Homebrew URL verification parameters from the BlackBar, CodexBar, Nameplate, and RepoBar casks. Thanks @danielbrodie for the fix and @rudironsoni for reporting.
