from __future__ import annotations

import contextlib
import io
import pathlib
import re
import subprocess
import sys
import textwrap
import unittest
from unittest import mock


ROOT = pathlib.Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / ".github" / "scripts"))
import generate_cask_api
import update_formula


REQUIRED = {"formula": "example", "tag": "v1.0.0", "repository": "example/tool"}
OPTIONAL = (
    "assets-json", "description", "macos-artifact", "linux-url", "artifact-template",
    "artifact-url", "target-aliases", "cask", "cask-artifact",
)


class CliInputsTest(unittest.TestCase):
    def check_options(self, main, required, optional):
        for key in [*required, *optional]:
            option = f"--{key}"
            other = [f"--{name}={value}" for name, value in required.items() if name != key]
            for tail in ([option], [option, ""], [option, " \t"], [f"{option}="]):
                with self.subTest(tail=tail):
                    stderr = io.StringIO()
                    with (
                        mock.patch.object(sys, "argv", ["tool", *other, *tail]),
                        contextlib.redirect_stderr(stderr),
                        self.assertRaises(SystemExit) as error,
                    ):
                        main()
                    self.assertEqual(error.exception.code, 2)
                    self.assertIn(option, stderr.getvalue())

    def test_blank_tap_stops_before_metadata(self):
        with mock.patch.object(generate_cask_api, "generate") as generate:
            self.check_options(generate_cask_api.main, {}, ["tap"])
            generate.assert_not_called()

    def test_blank_inputs_stop_before_downloads(self):
        with mock.patch.object(update_formula, "sha256", side_effect=AssertionError("unexpected download")):
            self.check_options(update_formula.main, REQUIRED, OPTIONAL)

    def test_cask_artifact_needs_a_cask(self):
        args = [f"--{name}={value}" for name, value in REQUIRED.items()]
        errors = io.StringIO()
        with (
            mock.patch.object(sys, "argv", ["tool", *args, "--cask-artifact=demo.zip"]),
            mock.patch.object(update_formula, "sha256", side_effect=AssertionError("unexpected download")),
            contextlib.redirect_stderr(errors),
            self.assertRaises(SystemExit),
        ):
            update_formula.main()
        self.assertIn("--cask is required", errors.getvalue())

    def test_empty_alias_does_not_choose_a_default_target(self):
        for aliases in ("darwin_arm64=", "  =mac", "darwin_arm64= \t", ","):
            with self.subTest(aliases=aliases), self.assertRaisesRegex(SystemExit, "alias"):
                update_formula.parse_target_aliases(aliases)

    def test_dispatch_omits_absent_inputs_and_preserves_supplied_values(self):
        workflow = (ROOT / ".github/workflows/update-formula.yml").read_text()
        step = workflow.split("      - name: Update formula\n", 1)[1].split("      - name:", 1)[0]
        script = textwrap.dedent(step.split("        run: |\n", 1)[1])
        bindings = re.findall(r"^ +([A-Z_]+): \$\{\{ inputs\.(\w+) \}\}$", workflow, re.MULTILINE)
        self.assertIn(("ASSETS_JSON", "assets"), bindings)
        for value in ("", " ", "text with spaces *"):
            with self.subTest(value=value):
                inputs = {**REQUIRED, **dict.fromkeys(OPTIONAL, value)}
                dispatch = {k.replace("-", "_"): v for k, v in inputs.items()}
                dispatch["assets"] = dispatch.pop("assets_json")
                result = subprocess.run(
                    ["bash", "-ec", r"""python3() { printf '%s\n' "$@"; }
""" + script],
                    env={name: dispatch[source] for name, source in bindings},
                    capture_output=True, text=True, check=True,
                )
                self.assertEqual(result.stdout.splitlines(), [
                    ".github/scripts/update_formula.py",
                    *(f"--{k}={v}" for k, v in inputs.items() if v),
                ])
