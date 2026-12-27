#!/usr/bin/env python3
"""Search the offline Agent Master Skills directory index. Python 3, stdlib only."""
import argparse
import json
import re
from pathlib import Path

INDEX = Path(__file__).resolve().parents[1] / "catalog" / "agent-master-skills.json"

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("query", nargs="*", help="Words to match against skill directory names")
    parser.add_argument("--limit", type=int, default=12, help="Maximum results (default 12)")
    parser.add_argument("--count", action="store_true", help="Print the number of indexed directories")
    args = parser.parse_args()
    if args.limit < 1:
        parser.error("--limit must be positive")
    data = json.loads(INDEX.read_text(encoding="utf-8"))
    names = data["names"]
    if args.count:
        print(len(names))
        return
    terms = re.findall(r"[a-z0-9]+", " ".join(args.query).lower())
    if not terms:
        parser.error("provide search terms or --count")
    def score(name):
        normalized = name.lower()
        return sum(3 if normalized == t else 1 if t in normalized else 0 for t in terms)
    matches = sorted((n for n in names if all(t in n.lower() for t in terms)),
                     key=lambda n: (-score(n), len(n), n))
    for name in matches[:args.limit]:
        print(f"{name}\t{data['source']}/tree/main/skills/{name}")
    if not matches:
        print("No name matches. Try a shorter query or a synonym.")

if __name__ == "__main__":
    main()
