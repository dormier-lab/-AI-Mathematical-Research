#!/usr/bin/env python3
"""Offline project-001 local replay; never a Mathesis receipt. Python >= 3.10."""
import argparse, datetime, hashlib, json, os, re, resource, subprocess, sys, time
from pathlib import Path

REPO = "lean4human/L4H-20261211-184607-F467-SahbiRectangularGridSubQuorumConjecture"
BASE = "a3a50c998c2228e5d111b0f025d580d6375966de"
TARGET = "e1c6c2f5d3389c2c6247017d73e8f87d4b70384e41d6688553b6e41f36d997d8"
REGISTRY = "bf3c018fa668bef494f9b00e52ff1d7246b6b038a6fa4a9479c3fbfe06f80b15"
BRIDGE = "4a73444796550f12be99e43eed2895fe912c179dd76db4c7fe202580de3241fa"
LEAN = "leanprover/lean4:v4.35.0"
LEAN_COMMIT = "eb6cafb7290e8bd5f2937522d8d804f58f02bafc"
MATHLIB = "56a005855ea17e0b0958f73ec801ae140b0a1679"
HARNESS = "d1b183641e0034958572fd9d11ea0f424bd7d938"
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
FORBIDDEN = set("""axiom constant opaque sorry sorryAx admit implemented_by extern unsafe
macro macro_rules notation syntax elab elab_rules initialize init builtin_init
builtin_initialize set_option run_cmd run_tac run_elab run_meta by_elab eval_expr
attribute declare_syntax_cat export""".split())
IDENT = re.compile(r"[A-Za-z_][A-Za-z0-9_]{0,63}")
MIB = 1024 * 1024
CLOCK = time.monotonic
def log(*s):
    print(*s, flush=True)
def require(cond, msg):
    if not cond:
        raise ValueError(msg)
def digest(b):
    return hashlib.sha256(b).hexdigest()
def pinned(path, sha):
    raw = path.read_bytes()
    require(digest(raw) == sha, f"unexpected SHA-256: {path.name}")
    log(f"{sha}  {path.name}")
    return raw.decode("utf-8")
def git_pin(root, expected):
    def git(*args):
        return subprocess.check_output(["git", "-C", root, *args], text=True).strip()
    require(git("rev-parse", "HEAD") == expected, f"wrong Git revision: {root.name}")
    require(not git("status", "--porcelain", "--untracked-files=no"), f"dirty tracked files: {root.name}")
    log(f"{expected}  {root.name}  tracked files clean")
def valid_name(s):
    return len(s) <= 240 and all(IDENT.fullmatch(part) for part in s.split("."))
def check_text(name, text, helper=True):
    # Stricter than the published rules: reject # even in helper comments;
    # all our helpers use only Mathlib or other local Sahbi modules.
    require(text.strip() and len(text.encode()) <= MIB, f"{name}: empty or over 1 MiB")
    ban = FORBIDDEN if helper else FORBIDDEN | {"namespace", "section", "end"}
    bad = [w for w in re.findall(r"\w+", text) if w in ban or "skipKernelTC" in w]
    require(not bad, f"{name}: forbidden tokens {bad}")
    for s in ("#", "«", "»", "eval%", "\u202e", "trureturing-ref:"):
        require(s not in text, f"{name}: forbidden or unsupported text: {s!r}")
    imports = []
    for line in text.splitlines():
        if "import" not in line:
            continue
        a = line.split()
        require(len(a) == 2 and a[0] == "import" and valid_name(a[1]), f"{name}: malformed import {line}")
        mod = a[1]
        require(mod == "Mathlib" or mod.startswith(("Mathlib.", "Sahbi.")) or
                (not helper and mod == "Target"), f"{name}: unsupported import {mod}")
        imports.append(mod)
    if helper:
        require(not any(s in text for s in ("wishpool_target_prop", "wishpool_solution", "wishpool_disproof")),
                f"{name}: reserved declaration name")
    else:
        require(text.splitlines().count("import Target") == 1, "expected exactly one import Target")
        require(text.count("theorem wishpool_solution") == 1 and "wishpool_disproof" not in text,
                "expected the proof declaration only")
    return [s for s in imports if s.startswith("Sahbi.")]
def collect(roots, entry):
    # Visit exactly the transitive import closure, not every experimental file.
    modules, deps, pending, seen = {}, {}, set(), set()
    def visit(name):
        if name in modules:
            return
        require(valid_name(name) and name.startswith("Sahbi."), f"bad module: {name}")
        require(name not in pending, f"cyclic import: {name}")
        require(name.lower() not in seen, f"case collision: {name}")
        seen.add(name.lower())
        pending.add(name)
        rel = Path(*name.split(".")).with_suffix(".lean")
        files = [root/rel for root in roots if (root/rel).is_file()]
        require(files, f"missing module {name}")
        blobs = {f.read_bytes() for f in files}
        require(len(blobs) == 1, f"conflicting copies of {name}")
        src = blobs.pop().decode("utf-8")
        deps[name] = check_text(name, src)
        for child in deps[name]:
            visit(child)
        pending.remove(name)
        modules[name] = src
    visit(entry)
    require(len(modules) <= 512, "more than 512 supporting modules")
    return modules, deps
def report_axioms(output, name):
    key = f"'{name}' depends on axioms:"
    require(output.count(key) == 1, f"expected one axiom report for {name}")
    match = re.match(r"\s*\[([^\]]*)\]", output.split(key)[1])
    require(match, "malformed axiom report")
    axioms = {s.strip() for s in match[1].split(",") if s.strip()}
    require(axioms <= AXIOMS, f"unexpected axioms: {axioms-AXIOMS}")
    return axioms
def audit_export(path, decl, printed):
    # Check that the exporter actually included the requested theorem, not
    # merely that a kernel accepted some unrelated set of declarations.
    names = {0:""}
    axioms = set()
    seen = 0
    sha = hashlib.sha256()
    with path.open("rb") as f:
        for i, line in enumerate(f):
            sha.update(line)
            if i == 0:
                require(json.loads(line)["meta"]["lean"]["githash"] == LEAN_COMMIT, "wrong leanexport")
            if line.startswith(b'{"in":'):
                obj = json.loads(line)
                if "str" in obj:
                    s = obj["str"]
                    names[obj["in"]] = (names.get(s["pre"], "?") + "." + s["str"]).lstrip(".")
            elif line.startswith(b'{"axiom":'):
                axioms.add(names[json.loads(line)["axiom"]["name"]])
            elif line.startswith(b'{"thm":'):
                seen += int(names.get(json.loads(line)["thm"]["name"]) == decl)
    require(seen == 1, f"missing or repeated theorem in export: {decl}")
    require(axioms == printed, f"export/Lean axiom mismatch: {axioms} versus {printed}")
    log(f"export: {decl}; axioms={sorted(axioms)}; bytes={path.stat().st_size}; sha256={sha.hexdigest()}")

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for key in ["target", "registry", "bridge", "lean-bin", "mathlib", "work"]:
        parser.add_argument("--"+key, required=True, type=Path)
    parser.add_argument("--modules", action="append", type=Path, required=True,
                        help="Directory containing Sahbi/*.lean; may be repeated")
    parser.add_argument("--complete", nargs=2, metavar=("MODULE","THEOREM"),
                        help="Only for a closed proof of every positive-grid Goal")
    parser.add_argument("--stage", type=Path, help="New empty destination; requires --complete")
    a = parser.parse_args()
    require(not a.stage or a.complete, "refusing to stage an incomplete proof")
    if a.stage:
        require(not a.stage.exists(), "stage directory must not already exist")
    start = CLOCK()
    log(datetime.datetime.now(datetime.timezone.utc).isoformat(), "local check only; no official receipt")
    log(f"base={BASE}  harness={HARNESS}")
    if hasattr(os,"sched_getaffinity"):
        log("CPUs available:", sorted(os.sched_getaffinity(0)), "; no container memory limit asserted")
    log("script SHA-256:",digest(Path(__file__).read_bytes()))
    reg = json.loads(pinned(a.registry, REGISTRY))
    target = pinned(a.target, TARGET)
    bridge = pinned(a.bridge, BRIDGE)
    require(reg["repository"] == REPO and reg["branch"] == "main" and
            reg["targets"]["proposition"]["target_digest"] == TARGET and
            reg["targets"]["proposition"]["state"] == "ready" and
            reg["environment"]["lean_toolchain"] == LEAN and
            reg["environment"]["mathlib_revision"] == MATHLIB and reg["harness_revision"] == HARNESS,
            "wrong registered environment, state or target")
    require(a.target.name == "Target.lean", "target filename must be Target.lean")
    entry, proof = a.complete or ("Sahbi.PortClose", "Sahbi.Assembly.all_of_quota")
    require(valid_name(proof) and proof.startswith("Sahbi."), "invalid theorem name")
    modules, deps = collect(a.modules, entry)
    log(f"{len(modules)} modules in {entry} closure; {sum(len(s.encode()) for s in modules.values())} bytes")
    root, tools, work = a.mathlib.resolve(), a.lean_bin.resolve(), a.work.resolve()
    git_pin(root, MATHLIB)
    require((root/"lean-toolchain").read_text().strip() == LEAN, "Mathlib toolchain mismatch")
    lib = Path(".lake/build/lib/lean")
    libs = [root/lib]
    require((libs[0]/"Mathlib.olean").is_file(), "prepare the pinned Mathlib cache first")
    for package in json.loads((root/"lake-manifest.json").read_text())["packages"]:
        loc = root/".lake/packages"/package["name"]
        git_pin(loc, package["rev"])
        if (loc/lib).is_dir():
            libs.append(loc/lib)
    marker = work/".replay-cache"
    if work.exists():
        require(marker.is_file() and marker.read_text() == TARGET, "use a new dedicated --work directory")
    else:
        work.mkdir(parents=True)
        marker.write_text(TARGET)
    env = {"LEAN_PATH":os.pathsep.join(map(str,[work,*libs])), "LEAN_NUM_THREADS":"2",
           "LANG":"C.UTF-8", "LEAN_ABORT_ON_PANIC":"1", "PATH":str(tools)+os.pathsep+os.defpath}
    def run(exe, *args, stdout=None):
        now = CLOCK()
        result = subprocess.run([tools/exe, *args], cwd=work, env=env,
                                stdout=stdout or subprocess.PIPE, stderr=subprocess.PIPE)
        out = "" if stdout else result.stdout.decode()
        if out.strip():
            log(out.rstrip())
        if result.stderr:
            log(result.stderr.decode().rstrip())
        log(f"{exe}: exit={result.returncode} wall={CLOCK()-now:.2f}s "
            f"max_child_rss_so_far_KiB={resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss}")
        require(result.returncode == 0, f"{exe} failed")
        return out
    require(LEAN_COMMIT in run("lean","--version"), "unexpected Lean binary")
    cache_path = work/"local-cache.json"
    cache = json.loads(cache_path.read_text()) if cache_path.exists() else {}
    keys = {}
    def build(name, src, children, external=None, force=False):
        rel = Path(*name.split("."))
        inp = work/rel.with_suffix(".lean")
        obj = work/rel.with_suffix(".olean")
        require(not inp.is_symlink() and not obj.is_symlink(), f"refusing symlink {name}")
        obj.parent.mkdir(parents=True,exist_ok=True)
        sha = digest(src.encode())
        key = digest(repr((LEAN_COMMIT,MATHLIB,sha,[keys[c] for c in children])).encode())
        keys[name] = key
        old = cache.get(name)
        if not force and old and old[0] == key and obj.is_file() and old[1] == digest(obj.read_bytes()):
            log(f"{sha}  {name}  cached")
            return ""
        log(f"{sha}  {name}  compiling")
        if external:
            inp = external.resolve()
        else:
            inp.write_bytes(src.encode())
        out = run("lean","-j","2","-R",str(inp.parent if external else work),"-o",str(obj),str(inp))
        require("declaration uses 'sorry'" not in out, f"incomplete declaration: {name}")
        cache[name] = [key,digest(obj.read_bytes())]
        cache_path.write_text(json.dumps(cache,sort_keys=True,indent=2))
        return out
    build("Target",target,[],a.target)
    for name, src in modules.items():
        build(name,src,deps[name])
    # Preserve the verified bridge body byte for byte. Its trailing
    # inspection command is local-only; its imports are subsumed by entry.
    require("Sahbi.Paths" in modules, "bridge needs Paths")
    body = bridge.split("\n\n",1)[1].removesuffix("\n#print axioms target_bridge\n")
    src = f"import Target\nimport {entry}\n\n{body}\n"
    if a.complete:
        # Validate a genuinely closed Goal theorem BEFORE creating Solution.
        pre = (f"import {entry}\nexample : ∀ m n : ℕ, 1 ≤ m → 1 ≤ n → Sahbi.Goal m n :=\n"
               f"  {proof}\n#print axioms {proof}\n")
        report_axioms(build("Preflight",pre,[entry],force=True),proof)
        mod, decl = "Solution","wishpool_solution"
        src += f"theorem {decl} : wishpool_target_prop :=\n  target_bridge.mpr {proof}\n"
        check_text(mod,src,False)
        require(len(src.encode())+sum(len(s.encode()) for s in modules.values()) <= 8*MIB, "over 8 MiB")
        serial = json.dumps(["mathesis-project-v1",src,modules], ensure_ascii=False,
                            sort_keys=True,separators=(",",":")).encode()
        log("local project digest (Mathesis framing):",digest(serial))
        goal = "wishpool_target_prop"
    else:
        mod, decl = "Conditional", "frozen_of_quota"
        goal = "Sahbi.Assembly.QuotaOnWalk → wishpool_target_prop"
        src += (f"theorem {decl} (hq : Sahbi.Assembly.QuotaOnWalk) : wishpool_target_prop :=\n"
                f"  target_bridge.mpr ({proof} hq)\n")
    build(mod,src,["Target",entry])
    audit = f"import {mod}\nexample : {goal} := {decl}\n#check {decl}\n#print axioms {decl}\n"
    printed = report_axioms(build("Audit",audit,[mod],force=True),decl)
    exported = work/(mod+".export")
    log(f"leanexport {mod} -- {decl}")
    with exported.open("wb") as stream:
        run("leanexport",mod,"--",decl,stdout=stream)
    audit_export(exported,decl,printed)
    cfg = {"use_stdin":False, "export_file_path":exported.name,
           "permitted_axioms":["propext","Classical.choice","Quot.sound"],
           "unpermitted_axiom_hard_error":False, "num_threads":4, "nat_extension":True,
           "string_extension":True}
    (work/"nanoda.json").write_text(json.dumps(cfg,sort_keys=True,indent=2)+"\n")
    log("NanoDa config:",json.dumps(cfg,sort_keys=True))
    run("nanoda_bin","nanoda.json")
    strict = dict(cfg, unpermitted_axiom_hard_error=True, print_success_message=True)
    (work/"nanoda-strict.json").write_text(json.dumps(strict,sort_keys=True,indent=2)+"\n")
    log("Strict NanoDa config:",json.dumps(strict,sort_keys=True))
    run("nanoda_bin","nanoda-strict.json")
    run("leanchecker","--from-export",exported.name)
    if a.stage:
        out = a.stage/"lean/proofs/proposition"
        a.stage.mkdir(parents=True,exist_ok=False)
        out.mkdir(parents=True)
        for name, text in modules.items():
            f = out/"Modules"/Path(*name.split(".")).with_suffix(".lean")
            f.parent.mkdir(parents=True,exist_ok=True)
            f.write_bytes(text.encode())
        (out/"Solution.lean").write_bytes(src.encode())
        log(f"Staged {len(modules)} helpers and Solution.lean, no other files.")
    log(f"LOCAL PASS {decl}; {'closed' if a.complete else 'conditional on QuotaOnWalk'}; "
        f"wall={CLOCK()-start:.2f}s; max child RSS (Linux KiB)={resource.getrusage(resource.RUSAGE_CHILDREN).ru_maxrss}")
    log(datetime.datetime.now(datetime.timezone.utc).isoformat(),"No fork precheck or trusted CI was run.")

if __name__ == "__main__":
    try:
        main()
    except (ValueError, KeyError, OSError, subprocess.SubprocessError) as err:
        sys.exit(f"LOCAL FAILURE: {err}")
