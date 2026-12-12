#!/usr/bin/env python3
"""Read only the exported Lean evidence for this fixed rectangular-grid theorem.

This structural cross-check does NOT type-check terms or issue a CI receipt.
Run after replay.py has checked the very same export with both kernels.
"""
import argparse, hashlib, json
from pathlib import Path

def check(ok, reason):
    if not ok:
        raise ValueError(reason)

def inspect(path):
    name_map = {0: ""}
    target_name = "wishpool_target_prop"
    result_name = "wishpool_solution"
    target_def, type_indices, found = [], set(), []
    axioms = set()
    declarations = set()
    stream_hash = hashlib.sha256()
    with path.open("rb") as stream:
        for i, line in enumerate(stream):
            stream_hash.update(line)
            if i == 0:
                header = json.loads(line)["meta"]
                check(header["format"]["version"] == "3.1.0", "unsupported export format")
                print("Export metadata:", json.dumps(header, sort_keys=True))
            if line.startswith(b'{"in":'):
                obj = json.loads(line)
                if "str" in obj:
                    s = obj["str"]
                    name_map[obj["in"]] = (name_map.get(s["pre"], "?")+"."+s["str"]).lstrip(".")
            elif line.startswith(b'{"const":'):
                obj = json.loads(line)
                if name_map.get(obj["const"]["name"]) == target_name:
                    check(obj["const"]["us"] == [], "unexpected target universe arguments")
                    type_indices.add(obj["ie"])
            elif line.startswith((b'{"thm":', b'{"def":', b'{"axiom":')):
                ((kind,d),) = json.loads(line).items()
                name = name_map.get(d["name"], "?")
                if kind == "axiom":
                    axioms.add(name)
                if name == target_name:
                    check(kind == "def" and d["safety"] == "safe", "target is not a safe definition")
                    target_def.append(d)
                if name == result_name:
                    check(kind == "thm" and d["levelParams"] == [], "wrong declaration category")
                    found.append(d)
                if name.startswith("Sahbi."):
                    declarations.add(name)
    check(len(found) == 1 and len(target_def) == 1, "wrong target or solution multiplicity")
    check(found[0]["type"] in type_indices, "type is not the literal fixed target")
    check(axioms == {"propext","Classical.choice","Quot.sound"}, "unexpected axioms")
    witness = [
        "Sahbi.Assembly.all_grids", "Sahbi.Assembly.all_of_quota",
        "Sahbi.Assembly.quota_on_walk", "Sahbi.Crossing.Board.quota",
        "Sahbi.Crossing.Board.dichotomy", "Sahbi.Crossing.board_lift",
        "Sahbi.Crossing.Board.flip", "Sahbi.Crossing.upper_of_even",
        "Sahbi.Crossing.core_le_zero", "Sahbi.one_row", "Sahbi.one_column",
        "Sahbi.bound_diss", "Sahbi.goal_of_upper",
    ]
    check(not (set(witness)-declarations), f"missing dependencies: {set(witness)-declarations}")
    print("SHA256:", stream_hash.hexdigest())
    print("Literal theorem type: wishpool_solution : wishpool_target_prop")
    print("Target definition:", target_def[0])
    print("Solution theorem:", found[0])
    print("Exported axioms:", sorted(axioms))
    print("Selected transitive dependencies present:", ", ".join(witness))
    print("Structural inspection passed. This is not a kernel check or official receipt.")

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("export", type=Path)
    inspect(ap.parse_args().export)
