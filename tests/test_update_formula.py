from __future__ import annotations

import importlib.util
import json
import os
import pathlib
import sys
import tempfile
import unittest
import urllib.error
from unittest import mock


ROOT = pathlib.Path(__file__).resolve().parents[1]
SCRIPT = ROOT / ".github" / "scripts" / "update_formula.py"
SPEC = importlib.util.spec_from_file_location("update_formula", SCRIPT)
assert SPEC and SPEC.loader
update_formula = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(update_formula)


class UpdateFormulaTest(unittest.TestCase):
    def setUp(self) -> None:
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.addCleanup(os.chdir, os.getcwd())
        os.chdir(directory.name)
        pathlib.Path("Formula").mkdir()
        pathlib.Path("Casks").mkdir()

    def test_failed_verification_does_not_create_a_formula(self) -> None:
        assets = {
            target: {"name": f"demo-{target}.tar.gz", "sha256": "a" * 64}
            for target in update_formula.RELEASE_TARGETS
        }
        with (
            mock.patch.object(update_formula, "sha256", return_value="b" * 64),
            mock.patch.object(sys, "argv", [
                "update_formula.py", "--formula", "demo", "--repository", "example/demo",
                "--tag", "v1.0.0", "--assets-json", json.dumps(assets),
            ]),
            self.assertRaisesRegex(SystemExit, "SHA-256 mismatch"),
        ):
            update_formula.main()
        self.assertFalse(pathlib.Path("Formula/demo.rb").exists())

    def test_failed_cask_download_preserves_existing_formula_and_cask(self) -> None:
        formula = pathlib.Path("Formula/codexbar.rb")
        cask = pathlib.Path("Casks/codexbar.rb")
        for path in (formula, cask):
            path.write_bytes((ROOT / path).read_bytes())

        def download(url: str) -> str:
            if url.endswith(".zip"):
                raise OSError("cask download failed")
            return "c" * 64

        with (
            mock.patch.object(update_formula, "sha256", side_effect=download),
            mock.patch.object(sys, "argv", [
                "update_formula.py", "--formula", "codexbar", "--repository", "steipete/CodexBar",
                "--tag", "v99.0.0", "--cask", "codexbar", "--cask-artifact", "demo.zip",
            ]),
            self.assertRaisesRegex(OSError, "cask download failed"),
        ):
            update_formula.main()
        for path in (formula, cask):
            self.assertEqual(path.read_bytes(), (ROOT / path).read_bytes())

    def test_poltergeist_release_update_preserves_macos_requirement(self) -> None:
        path = pathlib.Path("Formula/poltergeist.rb")
        path.write_bytes((ROOT / path).read_bytes())
        with (
            mock.patch.object(update_formula, "sha256", return_value="c" * 64) as digest,
            mock.patch.object(sys, "argv", [
                "update_formula.py", "--formula", "poltergeist",
                "--tag", "v99.0.0", "--repository", "steipete/poltergeist",
                "--macos-artifact", "poltergeist-macos-universal-v99.0.0.tar.gz",
            ]),
        ):
            update_formula.main()
        updated = path.read_text()
        digest.assert_called_once_with(
            "https://github.com/steipete/poltergeist/releases/download/v99.0.0/poltergeist-macos-universal-v99.0.0.tar.gz"
        )
        self.assertIn('depends_on :macos', updated)
        self.assertIn('depends_on "watchman"', updated)
        self.assertNotIn("def post_install", updated)
        self.assertIn('formula_opt_bin("watchman")', updated)
        self.assertIn('sha256 "' + "c" * 64 + '"', updated)

    def test_codexbar_release_update_preserves_homebrew_upgrade_policy(self) -> None:
        formula = pathlib.Path("Formula/codexbar.rb")
        cask = pathlib.Path("Casks/codexbar.rb")
        for path in (formula, cask):
            path.write_bytes((ROOT / path).read_bytes())
        with (
            mock.patch.object(update_formula, "sha256", return_value="c" * 64) as digest,
            mock.patch.object(sys, "argv", [
                "update_formula.py", "--formula", "codexbar",
                "--tag", "v99.0.0", "--repository", "steipete/CodexBar",
                "--cask", "codexbar", "--cask-artifact", "CodexBar-macos-universal-{version}.zip",
            ]),
        ):
            update_formula.main()
        digest.assert_called_with(
            "https://github.com/steipete/CodexBar/releases/download/v99.0.0/CodexBar-macos-universal-99.0.0.zip"
        )
        updated = cask.read_text()
        self.assertIn('version "99.0.0"', formula.read_text())
        self.assertIn('version "99.0.0"', updated)
        self.assertIn('sha256 "' + "c" * 64 + '"', updated)
        self.assertNotIn("auto_updates", updated)
        self.assertIn('binary "#{appdir}/CodexBar.app/Contents/Helpers/CodexBarCLI", target: "codexbar"', updated)

    def run_main_in_temp_tap(self, formula_text: str, name: str, *args: str) -> str:
        path = pathlib.Path("Formula") / f"{name}.rb"
        path.write_text(formula_text)
        with (
            mock.patch.object(update_formula, "sha256", return_value="c" * 64),
            mock.patch.object(sys, "argv", ["update_formula.py", "--formula", name, *args]),
        ):
            update_formula.main()
        return path.read_text()

    def test_stalled_download_stops_before_creating_formula(self) -> None:
        with (
            mock.patch.object(update_formula.urllib.request, "urlopen", side_effect=TimeoutError) as download,
            mock.patch.object(sys, "argv", [
                "update_formula.py", "--formula", "demo", "--repository", "example/demo", "--tag", "v1.0.0",
            ]),
            self.assertRaisesRegex(SystemExit, "download timed out"),
        ):
            update_formula.main()
        self.assertEqual(download.call_args.kwargs["timeout"], 30)
        self.assertFalse(pathlib.Path("Formula/demo.rb").exists())

    def test_connection_errors_have_a_download_diagnostic(self) -> None:
        for reason, message in [(TimeoutError(), "download timed out"), ("offline", "download failed: offline")]:
            with (
                self.subTest(message=message),
                mock.patch.object(update_formula.urllib.request, "urlopen", side_effect=urllib.error.URLError(reason)),
                self.assertRaisesRegex(SystemExit, message),
            ):
                update_formula.sha256("https://example.test/demo.tar.gz")

    def test_sha256_retries_missing_release_asset_with_backoff(self) -> None:
        response = mock.MagicMock()
        response.__enter__.return_value.read.side_effect = [b"artifact", b""]
        missing = urllib.error.HTTPError(
            "https://github.com/openclaw/Peekaboo/releases/download/v1.0.0/peekaboo.tar.gz",
            404,
            "Not Found",
            {},
            None,
        )

        with (
            mock.patch.object(update_formula.urllib.request, "urlopen", side_effect=[missing, response]),
            mock.patch.object(update_formula.time, "sleep") as sleep,
        ):
            digest = update_formula.sha256(missing.url, attempts=2, initial_backoff=3)

        self.assertEqual(digest, "c7c5c1d70c5dec4416ab6158afd0b223ef40c29b1dc1f97ed9428b94d4cadb1c")
        sleep.assert_called_once_with(3)

    def test_sha256_does_not_retry_non_release_404(self) -> None:
        missing = urllib.error.HTTPError(
            "https://github.com/openclaw/Peekaboo/archive/refs/tags/v1.0.0.tar.gz",
            404,
            "Not Found",
            {},
            None,
        )

        try:
            with (
                mock.patch.object(update_formula.urllib.request, "urlopen", side_effect=missing),
                mock.patch.object(update_formula.time, "sleep") as sleep,
                self.assertRaises(urllib.error.HTTPError),
            ):
                update_formula.sha256(missing.url, attempts=2, initial_backoff=3)
        finally:
            missing.close()

        sleep.assert_not_called()

    def test_explicit_assets_render_exact_names_after_download_verification(self) -> None:
        formula = '''class Sonoscli < Formula
  homepage "https://github.com/steipete/sonoscli"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/steipete/sonoscli/releases/download/v0.3.1/old-darwin-arm64.tar.gz"
      sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    else
      url "https://github.com/steipete/sonoscli/releases/download/v0.3.1/old-darwin-amd64.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/steipete/sonoscli/releases/download/v0.3.1/old-linux-arm64.tar.gz"
      sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    end
    on_intel do
      url "https://github.com/steipete/sonoscli/releases/download/v0.3.1/old-linux-amd64.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end
  end

  resource "completion" do
    url "https://example.test/completion.tar.gz"
    sha256 "dddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddddd"
  end

  def install
    bin.install "sonoscli"
  end
end
'''
        assets = {
            target: {"name": f"sonoscli_0.3.2_custom_{target}_v8.0.tar.gz", "sha256": "c" * 64}
            for target in update_formula.RELEASE_TARGETS
        }

        updated = self.run_main_in_temp_tap(
            formula,
            "sonoscli",
            "--tag",
            "v0.3.2",
            "--repository",
            "steipete/sonoscli",
            "--assets-json",
            json.dumps(assets),
        )

        self.assertIn('version "0.3.2"', updated)
        self.assertIn('url "https://example.test/completion.tar.gz"', updated)
        self.assertIn('sha256 "' + "d" * 64 + '"', updated)
        for item in assets.values():
            self.assertIn(item["name"], updated)
            self.assertIn(f'sha256 "{item["sha256"]}"', updated)

    def test_explicit_assets_contract_is_atomic_and_must_rehash(self) -> None:
        self.assertIsNone(update_formula.parse_explicit_assets(None))
        assets = {
            target: {"name": f"fixture-{target}.tar.gz", "sha256": "a" * 64}
            for target in update_formula.RELEASE_TARGETS
        }
        incomplete = dict(assets)
        incomplete.pop("linux_arm64")
        with self.assertRaisesRegex(SystemExit, "must contain exactly"):
            update_formula.parse_explicit_assets(json.dumps(incomplete))

        parsed = update_formula.parse_explicit_assets(json.dumps(assets))
        assert parsed is not None
        with (
            mock.patch.object(update_formula, "sha256", return_value="b" * 64),
            self.assertRaisesRegex(SystemExit, "SHA-256 mismatch"),
        ):
            update_formula.verify_explicit_assets("steipete/fixture", "v1.2.3", parsed)

    def test_linux_source_url_tracks_its_checksum_with_macos_binaries(self) -> None:
        formula = (ROOT / "Formula/sonoscli.rb").read_text()
        start = formula.index("  on_linux do\n") + len("  on_linux do\n")
        end = formula.index("\n  end", start)
        archive = "https://github.com/steipete/sonoscli/archive/refs/tags/v0.1.tar.gz"
        new_url = "https://example.test/sonoscli-source.tar.gz"
        body = f'    url "{archive}"\n    sha256 "{"a" * 64}"\n'
        formula = formula[:start] + body + formula[end:]
        updated = self.run_main_in_temp_tap(
            formula, "sonoscli", "--tag", "v99.0.0", "--repository", "steipete/sonoscli",
            "--linux-url", new_url,
        )
        self.assertNotIn(archive, updated)
        self.assertIn(f'url "{new_url}"\n    sha256 "{"c" * 64}"', updated)

    def test_updates_duplicate_source_url_checksums_in_stanza(self) -> None:
        text = '''class Camsnap < Formula
  version "0.2.0"

  on_linux do
    on_intel do
      url "https://github.com/steipete/camsnap/archive/refs/tags/v0.2.0.tar.gz"
      sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    end

    on_arm do
      url "https://github.com/steipete/camsnap/archive/refs/tags/v0.2.0.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end
  end

  def install
  end
end
'''

        updated = update_formula.update_url_and_sha_in_stanza(
            text,
            "on_linux",
            "https://github.com/steipete/camsnap/archive/refs/tags/v0.3.0.tar.gz",
            "cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
            "0.3.0",
        )

        self.assertEqual(updated.count("v0.3.0.tar.gz"), 2)
        self.assertEqual(updated.count("cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc"), 2)

    def test_rejects_different_architecture_urls_in_one_stanza(self) -> None:
        text = '''class Example < Formula
  version "1.0.0"

  on_linux do
    on_intel do
      url "https://github.com/steipete/example/releases/download/v1.0.0/example_1.0.0_linux_amd64.tar.gz"
      sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    end

    on_arm do
      url "https://github.com/steipete/example/releases/download/v1.0.0/example_1.0.0_linux_arm64.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end
  end

  def install
  end
end
'''

        with self.assertRaises(SystemExit) as raised:
            update_formula.update_url_and_sha_in_stanza(
                text,
                "on_linux",
                "https://github.com/steipete/example/archive/refs/tags/v1.0.1.tar.gz",
                "cccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccccc",
                "1.0.1",
            )

        self.assertIn("multiple architecture-specific checksums", str(raised.exception))

    def test_converts_duplicate_platform_stanzas_to_target_urls(self) -> None:
        text = '''class Wacli < Formula
  version "0.9.2"

  on_macos do
    on_arm do
      url "https://github.com/openclaw/wacli/releases/download/v0.9.2/wacli-macos-universal.tar.gz"
      sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    end

    on_intel do
      url "https://github.com/openclaw/wacli/releases/download/v0.9.2/wacli-macos-universal.tar.gz"
      sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/openclaw/wacli/archive/refs/tags/v0.9.2.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end

    on_intel do
      url "https://github.com/openclaw/wacli/archive/refs/tags/v0.9.2.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end
  end

  skip_clean "bin/wacli"

  def install
  end
end
'''

        self.assertTrue(update_formula.uses_stanza_url_mode(text, "0.9.3"))
        updated = self.run_main_in_temp_tap(
            text, "wacli", "--repository", "openclaw/wacli",
            "--tag", "v0.9.3", "--artifact-template", "wacli_{version}_{target}.tar.gz",
        )

        self.assertIn('  skip_clean "bin/wacli"', updated)
        self.assertEqual(updated.count('sha256 "' + "c" * 64 + '"'), 4)
        self.assertIn("wacli_0.9.3_darwin_arm64.tar.gz", updated)
        self.assertIn("wacli_0.9.3_darwin_amd64.tar.gz", updated)
        self.assertIn("wacli_0.9.3_linux_arm64.tar.gz", updated)
        self.assertIn("wacli_0.9.3_linux_amd64.tar.gz", updated)
        self.assertNotIn("wacli-macos-universal.tar.gz", updated)
        self.assertNotIn("/archive/refs/tags/", updated)

    def test_inserts_target_stanzas_for_top_level_formula(self) -> None:
        text = '''class Sag < Formula
  desc "Command-line ElevenLabs TTS with mac-style flags"
  homepage "https://github.com/steipete/sag"
  url "https://github.com/steipete/sag/releases/download/v0.3.0/sag_0.3.0_darwin_universal.tar.gz"
  sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"
  license "MIT"

  on_linux do
    on_intel do
      url "https://github.com/steipete/sag/releases/download/v0.3.0/sag_0.3.0_linux_amd64.tar.gz"
      sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"
    end
  end

  def install
  end
end
'''

        updated = update_formula.insert_target_stanzas(
            text, lambda target: f"https://example.test/sag_0.3.1_{target}.tar.gz", replace_in_place=False,
        )

        self.assertIn("sag_0.3.1_darwin_arm64.tar.gz", updated)
        self.assertIn("sag_0.3.1_darwin_amd64.tar.gz", updated)
        self.assertIn("sag_0.3.1_linux_arm64.tar.gz", updated)
        self.assertIn("sag_0.3.1_linux_amd64.tar.gz", updated)
        self.assertNotIn("darwin_universal", updated)
        self.assertEqual(updated.count("on_linux do"), 1)

    def test_updates_cask_version_and_checksum_preserving_interpolated_url(self) -> None:
        text = '''cask "codexbar" do
  version "0.26.1"
  sha256 "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa"

  url "https://github.com/steipete/CodexBar/releases/download/v#{version}/CodexBar-macos-universal-#{version}.zip"
end
'''

        updated = update_formula.update_version(text, "0.27.0")
        updated = update_formula.update_top_level_url_and_sha(
            updated,
            "https://github.com/steipete/CodexBar/releases/download/v0.27.0/CodexBar-macos-universal-0.27.0.zip",
            "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb",
            "0.27.0",
        )

        self.assertIn('version "0.27.0"', updated)
        self.assertIn('sha256 "bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb"', updated)
        self.assertIn('url "https://github.com/steipete/CodexBar/releases/download/v#{version}/CodexBar-macos-universal-#{version}.zip"\n', updated)

    def update_macos(
        self,
        artifact: str,
        *,
        dependencies: str = "  depends_on arch: :arm64",
        repository: str = "steipete/sonoscli",
        alias: str = "",
    ) -> str:
        text = f'''class Sonoscli < Formula
  homepage "https://github.com/{repository}"
  url "https://github.com/{repository}/releases/download/v0.3.1/sonoscli_0.3.1_darwin_arm64.tar.gz"
  version "0.3.1"
  sha256 "{'a' * 64}"
  license "MIT"

{dependencies}

  def install
    bin.install Dir["**/sonos"].first => "sonos"
  end
end
'''
        return self.run_main_in_temp_tap(
            text, "sonoscli", "--tag", "v0.3.2", "--repository", repository,
            "--macos-artifact", artifact, *(["--target-aliases", alias] if alias else []),
        )

    def test_arm64_artifacts_ignore_universal_in_repo_or_filename_prefix(self) -> None:
        for repository, artifact in (
            ("steipete/sonoscli", "sonoscli_0.3.2_darwin_arm64.tar.gz"),
            ("steipete/macos-universal-tools", "sonoscli_0.3.2_darwin_arm64.tar.gz"),
            ("steipete/sonoscli", "macos-universal-tools_0.3.2_darwin_arm64.tar.gz"),
        ):
            with self.subTest(repository=repository, artifact=artifact):
                updated = self.update_macos(artifact, repository=repository)
                self.assertIn(artifact, updated)
                self.assertIn('sha256 "' + "c" * 64 + '"', updated)
                self.assertIn("depends_on arch: :arm64", updated)

    def test_universal_macos_artifacts_remove_arm64_idempotently(self) -> None:
        for artifact, alias in (
            ("sonoscli_0.3.2_macos-universal.tar.gz", ""),
            ("sonoscli_0.3.2_darwin_universal.tar.zst", ""),
            ("sonoscli_0.3.2_fat.tar.gz", "darwin_universal=fat"),
        ):
            with self.subTest(artifact=artifact):
                updated = self.update_macos(artifact, alias=alias)
                self.assertIn(artifact, updated)
                self.assertIn('version "0.3.2"', updated)
                self.assertIn('sha256 "' + "c" * 64 + '"', updated)
                self.assertNotIn("depends_on arch: :arm64", updated)
                self.assertIn("depends_on :macos", updated)
                self.assertEqual(updated, update_formula.remove_top_level_arm64_dependency_for_universal_macos(
                    updated, artifact, update_formula.parse_target_aliases(alias), "0.3.2",
                ))

    def test_universal_macos_preserves_other_requirements(self) -> None:
        artifact = "sonoscli_0.3.2_macos-universal.tar.gz"
        dependencies = '  depends_on arch: :x86_64\n  depends_on "libusb"'
        self.assertIn(dependencies, self.update_macos(artifact, dependencies=dependencies))

        for requirement in ("depends_on :macos", "depends_on macos: :sonoma"):
            with self.subTest(requirement=requirement):
                updated = self.update_macos(
                    artifact, dependencies=f"  {requirement}\n  depends_on arch: :arm64",
                )
                self.assertEqual(updated.count(requirement), 1)
                self.assertNotIn("depends_on arch: :arm64", updated)
                if requirement.endswith(":sonoma"):
                    self.assertNotIn("depends_on :macos", updated)

    def test_nested_macos_dependency_does_not_count_as_top_level(self) -> None:
        nested = "  on_arm do\n    depends_on macos: :sonoma\n  end"
        updated = self.update_macos(
            "sonoscli_0.3.2_macos-universal.tar.gz",
            dependencies=f"  depends_on arch: :arm64\n\n{nested}",
        )
        self.assertIn("  depends_on :macos", updated)
        self.assertIn(nested, updated)
        self.assertNotIn("depends_on arch: :arm64", updated)


if __name__ == "__main__":
    unittest.main()
