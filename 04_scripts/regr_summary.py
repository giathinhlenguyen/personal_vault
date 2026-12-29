#!/usr/bin/env python3
"""Summarise normalised regression results without assuming a company log format.

Input is CSV with at least test,status columns, or JSON containing a list of
records (or an object with a results list). Optional fields are seed, runtime_s,
config, commit, log, wave, and job_id.
"""

from __future__ import annotations

import argparse
import csv
import json
import sys
from collections import Counter
from pathlib import Path
from typing import Any


FAIL_STATUSES = {"FAIL", "ERROR", "TIMEOUT", "KILLED"}


def parse_args() -> argparse.Namespace:
    parser = argparse.ArgumentParser(description="Summarise normalised regression results.")
    parser.add_argument("input", type=Path, help="CSV or JSON result file")
    parser.add_argument("--format", choices=("text", "json"), default="text")
    parser.add_argument(
        "--fail-on",
        choices=("none", "failure"),
        default="failure",
        help="exit 1 when a failure status is present (default: failure)",
    )
    return parser.parse_args()


def load_records(path: Path) -> list[dict[str, Any]]:
    if not path.is_file():
        raise ValueError(f"input file does not exist: {path}")
    if path.suffix.lower() == ".csv":
        with path.open(encoding="utf-8", newline="") as source:
            records = list(csv.DictReader(source))
    elif path.suffix.lower() == ".json":
        with path.open(encoding="utf-8") as source:
            payload = json.load(source)
        records = payload.get("results", []) if isinstance(payload, dict) else payload
    else:
        raise ValueError("input must use .csv or .json")

    if not isinstance(records, list):
        raise ValueError("results must be a list of records")
    normalised: list[dict[str, Any]] = []
    for index, record in enumerate(records, start=1):
        if not isinstance(record, dict):
            raise ValueError(f"record {index} is not an object")
        test = str(record.get("test", "")).strip()
        status = str(record.get("status", "")).strip().upper()
        if not test or not status:
            raise ValueError(f"record {index} needs non-empty test and status")
        normalised.append({str(key): value for key, value in record.items()} | {
            "test": test,
            "status": status,
        })
    return normalised


def summary(records: list[dict[str, Any]]) -> dict[str, Any]:
    statuses = Counter(record["status"] for record in records)
    failures = [
        {
            key: record[key]
            for key in ("test", "status", "seed", "config", "commit", "job_id", "log", "wave")
            if key in record and record[key] not in ("", None)
        }
        for record in records
        if record["status"] in FAIL_STATUSES
    ]
    runtime = sum(
        float(record.get("runtime_s", 0) or 0)
        for record in records
        if str(record.get("runtime_s", "")).strip() not in ("", "None")
    )
    return {
        "total": len(records),
        "statuses": dict(sorted(statuses.items())),
        "runtime_s": runtime,
        "failures": failures,
    }


def print_text(report: dict[str, Any]) -> None:
    print(f"total: {report['total']}")
    print(f"runtime_s: {report['runtime_s']:.3f}")
    for status, count in report["statuses"].items():
        print(f"{status}: {count}")
    if report["failures"]:
        print("failures:")
        for failure in report["failures"]:
            detail = " ".join(f"{key}={value}" for key, value in failure.items())
            print(f"  {detail}")


def main() -> int:
    args = parse_args()
    try:
        report = summary(load_records(args.input))
    except (OSError, ValueError, json.JSONDecodeError) as error:
        print(f"regr_summary: {error}", file=sys.stderr)
        return 2

    if args.format == "json":
        print(json.dumps(report, indent=2, sort_keys=True))
    else:
        print_text(report)
    return 1 if args.fail_on == "failure" and report["failures"] else 0


if __name__ == "__main__":
    raise SystemExit(main())
