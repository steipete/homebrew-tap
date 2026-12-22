# steipete’s Homebrew Tap

Install command-line tools and macOS apps from this tap.

## Install

```bash
brew tap steipete/tap
brew trust --tap steipete/tap
```

## Install Packages

```bash
# formula
brew install steipete/tap/<name>

# cask
brew install --cask steipete/tap/<name>
```

## Moved Packages

`clawdex`, `crabbox`, `discrawl`, `gogcli`, `goplaces`, `octopool`, `peekaboo`, `telecrawl`, `wacli` and `wacrawl` now live in `openclaw/tap`. Homebrew moves an existing installation by itself only if you already use and trust that tap. Otherwise, the old version stays installed. Move it once by hand, for example:

```bash
brew tap openclaw/tap
brew trust openclaw/tap/peekaboo
brew uninstall peekaboo
brew install openclaw/tap/peekaboo
```

`summarize` moved to Homebrew itself: `brew uninstall summarize && brew install summarize`.

## Packages

### Formulae

- `blucli` — Play, group, and automate BluOS
- `birdclaw` — Local Twitter memory for archives, DMs, likes, bookmarks, and moderation
- `camsnap` — One command to grab frames, clips, or motion alerts from RTSP/ONVIF cams
- `canvas` — Visual workspace for agents
- `codexbar` — CodexBar CLI for macOS and Linux
- `eightctl` — Control Eight Sleep Pods from the terminal
- `gifgrep` — Search for GIFs from the command line
- `imsg` — Send and read iMessage / SMS from the terminal
- `mcporter` — Model Context Protocol runtime and CLI generator
- `nameplate` — Click-through identity overlays for Linux remote-desktop fleets
- `oracle` — Bundle prompts + files for second-model review
- `ordercli` — Multi-provider order CLI (Foodora, Deliveroo)
- `poltergeist` — Universal file watcher with auto-rebuild for any language or build system
- `remindctl` — Manage Apple Reminders
- `sag` — Command-line ElevenLabs TTS with mac-style flags
- `sonoscli` — Control Sonos speakers from the command line
- `songsee` — Spectral visualization CLI for audio files
- `spogo` — Control Spotify from the terminal
- `tmuxwatch` — Live tmux dashboard with Bubble Tea UI

### Casks

- `blackbar` — Menu bar app for Blacksmith CI status and live vCPU usage
- `codexbar` — Menu bar usage monitor for Codex and Claude
- `nameplate` — Identity overlays for Apple Silicon Macs
- `repobar` — Menu bar GitHub repo status at a glance
- `trimmy` — Paste-once, run-once clipboard cleaner for terminal snippets

## Updating Formulae

The `Update Formula` workflow accepts these inputs.

- `formula`: formula name, e.g. `tmuxwatch`
- `tag`: release tag, e.g. `v0.7.0`
- `repository`: source repository, e.g. `steipete/tmuxwatch`
- `assets`: optional JSON object containing exact `name` and `sha256` values for `darwin_amd64`, `darwin_arm64`, `linux_amd64`, and `linux_arm64`

When `assets` is present, the updater uses each filename and checksum verbatim, downloads every release asset, and refuses to commit unless the downloaded SHA-256 matches. Without it, the workflow preserves the legacy single-URL, template, alias, and filename-guessing paths for older callers. Formulae with unsupported custom platform layouts still need manual updates.

When a formula combines macOS binaries with a Linux source archive, pass `linux_url` to update the Linux URL and checksum together. Converting platform blocks with `artifact_template` preserves following directives such as `skip_clean`.

When calling `update_formula.py` directly, omit unused options. Empty and whitespace-only values are errors. Supply `--cask` and `--cask-artifact` together. Each target alias needs both a name and a value. The workflow omits unused optional inputs when invoking the script.

The updater verifies downloads and renders the formula and optional cask before writing either file. Each download has a 30-second socket inactivity timeout. It retries missing release assets with exponential backoff. Concurrent formula updates rebase onto the latest `main` before retrying their push.

## Cask API Metadata

Raw metadata for API-based consumers such as mise is published at `api/cask/<token>.json`. The `Update Cask API Metadata` workflow regenerates every cask after direct cask changes and after the release updater completes, including casks changed by that workflow's GitHub token.

To regenerate locally, first make sure `steipete/tap` is tapped at the same commit as this checkout and trusted with `brew trust --tap steipete/tap`, then run:

```bash
python3 .github/scripts/generate_cask_api.py
```

The generator defaults to `steipete/tap` when `--tap` is omitted. An explicit blank tap is an error.

OpenClaw-owned formulae live in `openclaw/tap`; migrated names are listed in `tap_migrations.json`. See [Moved Packages](#moved-packages) for what users need to do.

## Validation

Both macOS workflows use the Apple Silicon `xcode-27` runner and explicitly trust the checked-out tap before loading casks. Changes to the cask API updater workflow are also validated on pull requests; those runs generate metadata without committing or pushing it.

Run `python3 -B -m unittest discover -s tests -v` and `brew style Formula/*.rb Casks/*.rb` before submitting changes. The `Tap Tests` workflow also loads every cask with Homebrew and generates its API metadata on pull requests and pushes to `main`.

With this checkout tapped and trusted, run `brew ruby tests/test_codexbar_upgrade.rb` to check CodexBar upgrade detection. CodexBar disables Sparkle in Homebrew installations, so its cask must leave `auto_updates` unset and let Homebrew offer upgrades, including for users who skip self-updating casks. Release updates preserve this policy.

Run `brew ruby tests/test_poltergeist_platform.rb` to check that Poltergeist's macOS-only universal release binaries reject Linux installations. The release archive supplies both executables with their execute bits set. The release updater preserves this platform requirement.

Use a plain `url` stanza for casks; Homebrew handles URL verification by default and has deprecated the `verified:` parameter.

## Update / Uninstall

```bash
brew update
brew upgrade

brew uninstall <formula>
brew uninstall --cask <cask>

# casks only: remove user data
brew uninstall --cask --zap steipete/tap/codexbar
```

## Notes

- Run `brew info steipete/tap/<name>` for per-tool caveats (permissions, setup steps, etc.).

## Manual Cleanup (formulae)

Homebrew formulae don’t support `--zap`. Delete these to “factory reset”:

- `blucli`: `~/Library/Application Support/blu/` + `~/Library/Caches/blu/`
- `birdclaw`: `~/.birdclaw/`
- `camsnap`: `~/.config/camsnap/config.yaml`
- `eightctl`: `~/.config/eightctl/config.yaml`
- `mcporter`: `~/.mcporter/`
- `oracle`: `~/.oracle/`
- `ordercli`: `~/Library/Application Support/ordercli/config.json`
- `sonoscli`: `~/Library/Application Support/sonoscli/config.json`
