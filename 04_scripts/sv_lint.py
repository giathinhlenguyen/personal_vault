#!/usr/bin/env python3
"""Lightweight SystemVerilog style checker based on the lowRISC style guide.

This checker deliberately uses text rules, not a SystemVerilog parser. It is a
fast pre-review check and complements, rather than replaces, Verible and the
project's official lint flow.

Rules with objective formatting requirements are errors. Heuristic language and
design rules are warnings. Add a justified inline waiver when needed:

  // lowrisc-lint: waive=SVL007,SVL010 reason for the exception
"""

from __future__ import annotations

import argparse
import json
import re
import sys
from dataclasses import asdict, dataclass
from pathlib import Path
from typing import Iterable


SOURCE_SUFFIXES = {".sv", ".svh", ".v", ".vh"}
TICK = chr(96)
BRANCH_DIRECTIVE = re.compile(r"^\s+" + TICK + r"(?:ifdef|ifndef|elsif|else|endif)\b")
MACRO_DEFINE = re.compile(r"^\s*" + TICK + r"define\s+([A-Za-z_][A-Za-z0-9_]*)\b")
MODULE_NAME = re.compile(r"^\s*module\s+(?:automatic\s+)?([A-Za-z_][A-Za-z0-9_]*)\b")
KEYWORD_PAREN = re.compile(r"\b(?:if|for|while|case|casex|casez)\(")
WAIVER = re.compile(r"//\s*lowrisc-lint:\s*waive=([A-Za-z0-9_, -]+)")


@dataclass(frozen=True)
class Finding:
    path: str
    line: int
    column: int
    severity: str
    rule: str
    message: str


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(
        description="Check lowRISC-inspired SystemVerilog style rules."
    )
    parser.add_argument("paths", nargs="+", help="SystemVerilog file or directory")
    parser.add_argument(
        "--max-line-length",
        type=int,
        default=100,
        help="maximum source-line length (default: 100)",
    )
    parser.add_argument(
        "--fail-on",
        choices=("error", "warning"),
        default="error",
        help="lowest severity that produces exit status 1 (default: error)",
    )
    parser.add_argument(
        "--format",
        choices=("text", "json"),
        default="text",
        help="output format (default: text)",
    )
    parser.add_argument("--quiet", action="store_true", help="suppress findings")
    return parser.parse_args()


def source_files(paths: Iterable[str]) -> tuple[list[Path], list[Finding]]:
    files: list[Path] = []
    findings: list[Finding] = []

    for raw_path in paths:
        path = Path(raw_path)
        if not path.exists():
            findings.append(
                Finding(str(path), 0, 0, "error", "SVL000", "path does not exist")
            )
            continue
        if path.is_dir():
            files.extend(
                child
                for child in path.rglob("*")
                if child.is_file() and child.suffix.lower() in SOURCE_SUFFIXES
            )
        elif path.suffix.lower() in SOURCE_SUFFIXES:
            files.append(path)
        else:
            findings.append(
                Finding(
                    str(path),
                    0,
                    0,
                    "warning",
                    "SVL001",
                    "unsupported extension; expected .sv, .svh, .v, or .vh",
                )
            )

    return sorted(set(files)), findings


def waived_rules(line: str) -> set[str]:
    match = WAIVER.search(line)
    if not match:
        return set()
    return {
        rule.upper()
        for rule in re.findall(r"SVL\d{3}", match.group(1), flags=re.IGNORECASE)
    }


def add(
    findings: list[Finding],
    path: Path,
    line: int,
    column: int,
    severity: str,
    rule: str,
    message: str,
    waived: set[str],
) -> None:
    if rule not in waived:
        findings.append(Finding(str(path), line, column, severity, rule, message))


def strip_line_comment(line: str) -> str:
    quote = ""
    escaped = False
    index = 0
    while index < len(line) - 1:
        char = line[index]
        next_char = line[index + 1]
        if quote:
            if escaped:
                escaped = False
            elif char == "\\":
                escaped = True
            elif char == quote:
                quote = ""
        elif char in {"'", '"'}:
            quote = char
        elif char == "/" and next_char == "/":
            return line[:index]
        index += 1
    return line


def lint_file(path: Path, max_line_length: int) -> list[Finding]:
    findings: list[Finding] = []
    raw = path.read_bytes()
    try:
        text = raw.decode("utf-8")
    except UnicodeDecodeError as error:
        findings.append(
            Finding(
                str(path),
                error.start + 1,
                1,
                "error",
                "SVL002",
                "file is not valid UTF-8/ASCII text",
            )
        )
        text = raw.decode("utf-8", errors="replace")

    if any(byte > 127 for byte in raw):
        findings.append(
            Finding(str(path), 1, 1, "error", "SVL003", "non-ASCII character found")
        )
    if raw and not raw.endswith(b"\n"):
        findings.append(
            Finding(
                str(path),
                text.count("\n") + 1,
                1,
                "error",
                "SVL004",
                "non-empty file must end with a newline",
            )
        )
    if b"\r" in raw:
        findings.append(
            Finding(
                str(path),
                1,
                1,
                "error",
                "SVL005",
                "use POSIX LF line endings, not CRLF",
            )
        )

    module_names: list[tuple[int, str]] = []
    previous_code = ""
    pending_waived: set[str] = set()
    for line_number, line in enumerate(text.splitlines(), start=1):
        line_waived = waived_rules(line)
        waived = pending_waived | line_waived
        source = line.rstrip("\r\n")
        code = strip_line_comment(source)

        if "\t" in source:
            add(
                findings,
                path,
                line_number,
                source.index("\t") + 1,
                "error",
                "SVL006",
                "tabs are forbidden; use spaces",
                waived,
            )
        if source.rstrip(" \t") != source:
            add(
                findings,
                path,
                line_number,
                len(source.rstrip(" \t")) + 1,
                "error",
                "SVL007",
                "trailing whitespace",
                waived,
            )
        if len(source) > max_line_length:
            add(
                findings,
                path,
                line_number,
                max_line_length + 1,
                "error",
                "SVL008",
                f"line exceeds {max_line_length} characters",
                waived,
            )
        if code.strip() and not code.lstrip().startswith(TICK):
            indent = len(code) - len(code.lstrip(" "))
            if indent % 2:
                add(
                    findings,
                    path,
                    line_number,
                    1,
                    "error",
                    "SVL009",
                    "indentation must use multiples of two spaces",
                    waived,
                )
        if BRANCH_DIRECTIVE.match(source):
            add(
                findings,
                path,
                line_number,
                1,
                "error",
                "SVL010",
                "branching preprocessor directives must be left-aligned",
                waived,
            )

        macro = MACRO_DEFINE.match(code)
        if macro and macro.group(1) != macro.group(1).upper():
            add(
                findings,
                path,
                line_number,
                macro.start(1) + 1,
                "warning",
                "SVL011",
                "macro names should use ALL_CAPS",
                waived,
            )
        keyword = KEYWORD_PAREN.search(code)
        if keyword:
            add(
                findings,
                path,
                line_number,
                keyword.start() + 1,
                "warning",
                "SVL012",
                "put a space between a control keyword and its opening parenthesis",
                waived,
            )
        comma = re.search(r",\S", code)
        if comma:
            add(
                findings,
                path,
                line_number,
                comma.start() + 1,
                "warning",
                "SVL013",
                "put one space after a comma in a list",
                waived,
            )
        if re.search(r"\.\s*\*\s*(?:,|\))", code):
            add(
                findings,
                path,
                line_number,
                1,
                "error",
                "SVL014",
                "implicit .* module port connections are prohibited",
                waived,
            )
        if re.search(r"\balways\s*@", code):
            add(
                findings,
                path,
                line_number,
                1,
                "warning",
                "SVL015",
                "prefer always_comb, always_ff, or always_latch to always @",
                waived,
            )
        if re.search(r"\bcasex\b", code):
            add(
                findings,
                path,
                line_number,
                1,
                "warning",
                "SVL016",
                "casex is discouraged because it hides X/Z matching",
                waived,
            )
        if re.search(r"\breg\b", code):
            add(
                findings,
                path,
                line_number,
                1,
                "warning",
                "SVL017",
                "prefer logic for synthesizable variables when applicable",
                waived,
            )
        if re.search(r"^\s*import\s+[A-Za-z_][A-Za-z0-9_]*::\*\s*;", code):
            add(
                findings,
                path,
                line_number,
                1,
                "warning",
                "SVL018",
                "wildcard package import needs an IP-local justification",
                waived,
            )
        if re.match(r"^\s*else\b", code) and re.match(
            r"^\s*end(?:\s*:\s*[A-Za-z_][A-Za-z0-9_]*)?\s*$", previous_code
        ):
            add(
                findings,
                path,
                line_number,
                1,
                "warning",
                "SVL019",
                "use end else begin on one line unless the end block is labelled",
                waived,
            )

        module = MODULE_NAME.match(code)
        if module:
            module_names.append((line_number, module.group(1)))
        if code.strip():
            previous_code = code
            pending_waived = set()
        elif line_waived:
            pending_waived = line_waived
        else:
            pending_waived = set()

    if path.suffix.lower() == ".sv" and module_names:
        if len(module_names) > 1:
            findings.append(
                Finding(
                    str(path),
                    module_names[1][0],
                    1,
                    "warning",
                    "SVL020",
                    "a .sv file should define one module",
                )
            )
        elif path.stem != module_names[0][1]:
            findings.append(
                Finding(
                    str(path),
                    module_names[0][0],
                    1,
                    "warning",
                    "SVL021",
                    f"module {module_names[0][1]} should match file name {path.stem}.sv",
                )
            )
    return findings


def print_findings(findings: list[Finding], output_format: str, quiet: bool) -> None:
    if quiet:
        return
    if output_format == "json":
        print(json.dumps([asdict(finding) for finding in findings], indent=2))
        return
    for finding in findings:
        print(
            f"{finding.path}:{finding.line}:{finding.column}: "
            f"{finding.severity}: {finding.rule}: {finding.message}"
        )


def main() -> int:
    args = parse_args()
    if args.max_line_length < 1:
        print("--max-line-length must be positive", file=sys.stderr)
        return 2

    files, findings = source_files(args.paths)
    for path in files:
        try:
            findings.extend(lint_file(path, args.max_line_length))
        except OSError as error:
            findings.append(Finding(str(path), 0, 0, "error", "SVL000", str(error)))

    findings.sort(key=lambda item: (item.path, item.line, item.column, item.rule))
    print_findings(findings, args.format, args.quiet)
    if any(finding.rule == "SVL000" for finding in findings):
        return 2
    if args.fail_on == "warning":
        return 1 if findings else 0
    return 1 if any(finding.severity == "error" for finding in findings) else 0


if __name__ == "__main__":
    raise SystemExit(main())
