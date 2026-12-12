#!/usr/bin/env python3
"""Read-only precheck for this project's plain Mathlib submission.

This is an independent, deliberately conservative screen, NOT an official
receipt or a kernel check. Supply the directory with Solution.lean and
Modules/, then the unchanged target. Never put this script in a proof PR.

Reference: the-omega-institute/mathesis, revision
d1b183641e0034958572fd9d11ea0f424bd7d938, api/crates/verifier/src/lib.rs
(forbidden_in, imports, validate_solution_imports, validate_project_with,
solution_digest), sdk/proof-harness/src/lib.rs (project scope and byte caps).
The screen disallows all helper hash signs, even inside comments, and
requires all present helpers to be statically reachable from Solution.
These two restrictions are extra local hygiene checks.
"""
from __future__ import annotations
from hashlib import sha256
import json
from pathlib import Path
import re
import sys
from graphlib import TopologicalSorter

EXPECTED = "e1c6c2f5d3389c2c6247017d73e8f87d4b70384e41d6688553b6e41f36d997d8"
BANNED = set(("axiom constant opaque sorry sorryAx admit implemented_by extern unsafe "
              "macro macro_rules notation syntax elab elab_rules initialize init builtin_init "
              "builtin_initialize set_option run_cmd run_tac run_elab run_meta by_elab eval_expr "
              "attribute declare_syntax_cat export").split())
DENY_ROOT = {"target", "solution", "check", "mathlib", "init", "lean", "std", "lake", "challenge"}
FIXED = ("wishpool_target_prop", "wishpool_solution", "wishpool_disproof")
MB = 1 << 20

def req(condition, issue):
    if not condition:
        raise ValueError(issue)

def source(path):
    req(path.is_file() and not path.is_symlink(), f"Not a regular source: {path}")
    blob = path.read_bytes()
    req(0 < len(blob) <= MB, f"Source byte cap or empty: {path}")
    text = blob.decode("utf-8")
    req(text.strip() and "\x00" not in text, f"Invalid text: {path}")
    return text

def check(name, text, modules):
    disallowed = BANNED | ({"namespace", "section", "end"} if name == "Solution" else set())
    for item in re.findall(r"\w+", text):
        req(item not in disallowed and "skipKernelTC" not in item,
            f"{name}: disallowed word {item!r}")
    for item in ("#", "«", "»", "eval%", "\u202e"):
        req(item not in text, f"{name}: forbidden text {item!r}")
    if name != "Solution":
        req(not any(word in text for word in FIXED), f"{name}: reserved identifier")
    deps = set()
    for line in text.splitlines():
        if "import" not in line:
            continue
        parts = line.split()
        req(len(parts) == 2 and parts[0] == "import", f"{name}: import-line violation: {line}")
        dep = parts[1]
        if dep in modules:
            deps.add(dep)
        elif dep not in {"Mathlib", "Target"}:
            req(dep.startswith("Mathlib.") and all(
                re.fullmatch(r"[A-Za-z_][A-Za-z0-9_']{0,63}", p)
                for p in dep.split(".")), f"{name}: unknown import: {dep}")
    return deps

def run(root, target):
    req(sha256(target.read_bytes()).hexdigest() == EXPECTED, "Frozen target mismatch")
    sol = source(root / "Solution.lean")
    req(any(s.strip() == "import Target" for s in sol.splitlines()), "Missing Target")
    req(sol.count("theorem wishpool_solution") == 1 and
        "theorem wishpool_disproof" not in sol, "Submission is not our expected proof")
    mods = {}
    names = set()
    for path in sorted((root / "Modules").rglob("*.lean")):
        name = ".".join(path.relative_to(root / "Modules").with_suffix("").parts)
        req(name.casefold() not in names and len(name) <= 240, f"Name collision/length: {name}")
        req(name.split(".")[0].lower() not in DENY_ROOT and all(
            re.fullmatch("[A-Za-z_][A-Za-z_0-9]{0,63}", p) for p in name.split(".")),
            f"Reserved or invalid module name: {name}")
        names.add(name.casefold())
        mods[name] = source(path)
    total = sum(len(s.encode("utf-8")) for s in [sol, *mods.values()])
    req(len(mods) <= 512 and total <= 8 * MB, "Project size cap")
    edges = {k: check(k, v, mods) for k, v in mods.items()}
    todo = list(check("Solution", sol, mods))
    reached = set()
    while todo:
        key = todo.pop()
        if key not in reached:
            reached.add(key)
            todo.extend(edges[key])
    req(reached == mods.keys(), f"Unused helper modules: {sorted(mods.keys() - reached)}")
    order = tuple(TopologicalSorter(edges).static_order())
    digest_input = (json.dumps(["mathesis-project-v1", sol, mods], separators=(",", ":"),
                               ensure_ascii=False, sort_keys=True) if mods else sol)
    print("Local source screen: PASS (not an official receipt)")
    print("Frozen target SHA256:", EXPECTED)
    print("Helpers:", len(mods), "reachable:", len(reached), "DAG nodes:", len(order))
    print("UTF-8 source bytes:", total)
    print("Solution.lean SHA256:", sha256(sol.encode("utf-8")).hexdigest())
    print("Predicted project digest:", sha256(digest_input.encode("utf-8")).hexdigest())

if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("usage: python3 preflight.py PROOF_DIRECTORY Target.lean")
    run(Path(sys.argv[1]), Path(sys.argv[2]))
