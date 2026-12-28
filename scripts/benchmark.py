#!/usr/bin/env python3
"""Record and summarize the M1 productivity baseline without sending prompts."""
from __future__ import annotations

import argparse
import json
import statistics
import time
from pathlib import Path

SCENARIOS = [f"B{i:02d}" for i in range(1, 21)]


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=Path("reports/benchmark.jsonl"))
    parser.add_argument("--summary", type=Path, default=Path("reports/benchmark-summary.json"))
    parser.add_argument("--route", default="unrecorded")
    parser.add_argument("--status", choices=("planned", "passed", "failed", "blocked"), default="planned")
    parser.add_argument("--scenario", choices=SCENARIOS, action="append")
    parser.add_argument("--elapsed-ms", type=float, default=0)
    args = parser.parse_args()
    scenarios = args.scenario or SCENARIOS
    args.output.parent.mkdir(parents=True, exist_ok=True)
    now = time.time()
    with args.output.open("a", encoding="utf-8") as stream:
        for scenario in scenarios:
            stream.write(json.dumps({"scenario": scenario, "route": args.route,
                                     "status": args.status, "elapsed_ms": args.elapsed_ms,
                                     "human_ms": None, "machine_ms": args.elapsed_ms,
                                     "interventions": [], "duplicate_effects": 0,
                                     "recorded_at": now}, ensure_ascii=False) + "\n")
    rows = [json.loads(line) for line in args.output.read_text(encoding="utf-8").splitlines() if line.strip()]
    durations = [float(row["elapsed_ms"]) for row in rows if float(row["elapsed_ms"]) >= 0]
    durations.sort()
    p95 = durations[min(len(durations) - 1, round(.95 * (len(durations) - 1)))] if durations else None
    summary = {"scenarios": SCENARIOS, "records": len(rows),
               "passed": sum(row["status"] == "passed" for row in rows),
               "blocked": sum(row["status"] == "blocked" for row in rows),
               "failed": sum(row["status"] == "failed" for row in rows),
               "median_elapsed_ms": statistics.median(durations) if durations else None,
               "p95_elapsed_ms": p95, "route": args.route,
               "note": "A baseline is not claimed until each scenario has a recorded evidence reference."}
    args.summary.parent.mkdir(parents=True, exist_ok=True)
    args.summary.write_text(json.dumps(summary, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    print(json.dumps(summary, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
