#!/usr/bin/env python3
"""Check this package, and optionally rebuild and replay the whole proof.

    python3 -IB scripts/replay.py preflight NEW_DIRECTORY
    python3 -IB scripts/replay.py run NEW_DIRECTORY [--batch 36]

Both commands work on a copy in NEW_DIRECTORY, which must not exist yet.
`preflight` needs only the Python standard library (3.9 or later). It checks
hashes, inventory, pins, the import closure and the batch plan. It runs no Lean.
`run` also needs git, bash, elan and network access. It builds every module,
replays them with leanchecker in batches, and runs the statement checks.

The replay is batched because one leanchecker process over a whole project of
this size stalled near 160 GiB. Every batch must exit with status 0 and report
exactly its own modules, and the batches together must cover all modules once.
"""
import argparse
import hashlib
import json
import os
import re
import shutil
import subprocess
import sys
import time
from collections import Counter
from pathlib import Path

PACKAGE = Path(__file__).resolve().parent.parent
SOURCE_LIST_SHA256 = "c4c59eb62db8905fb4635be97d5ea06a55e1638fa3c6c2762a63fb6d05a39480"
TARGET = "Spencer.Empirical.P22Final"
MODULES = 2489
TOOLCHAIN = "leanprover/lean4:v4.33.1"
LEAN_COMMIT = "819816b2e0a3bf405af45ae5c7af2491d8f5bee6"
MATHLIB = "0df444a360eaa60ab8c11dca51a86af692955474"
AXIOMS = "[propext, Classical.choice, Quot.sound]"
IGNORED = {".git", ".lake", "__pycache__", ".DS_Store"}
FORBIDDEN = re.compile(
    r"(?<![\w.])(sorry|admit|axiom|native_decide|unsafe|implemented_by|extern|csimp|opaque)(?![\w])")


def need(condition, message):
    if not condition:
        raise SystemExit(f"FAIL {message}")


def sha256(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def read_sums(path):
    """Return {relative name: digest} and reject unsafe or repeated names."""
    sums = {}
    for line in path.read_text().splitlines():
        digest, name = line.split("  ", 1)
        parts = Path(name).parts
        need(re.fullmatch(r"[0-9a-f]{64}", digest), f"digest format: {line}")
        need(not Path(name).is_absolute() and ".." not in parts, f"unsafe name: {name}")
        need(name not in sums, f"repeated name: {name}")
        sums[name] = digest
    return sums


def verify(root, sums):
    for name, digest in sums.items():
        path = root / name
        need(path.is_file() and not path.is_symlink(), f"missing file: {name}")
        need(sha256(path) == digest, f"hash mismatch: {name}")


def inventory(root):
    return {
        p.relative_to(root).as_posix() for p in root.rglob("*")
        if (p.is_file() or p.is_symlink()) and not IGNORED & set(p.relative_to(root).parts)
    }


def strip_comments(text):
    """Blank out nested block comments, line comments and string literals."""
    out, i, depth = [], 0, 0
    while i < len(text):
        two = text[i:i + 2]
        if two == "/-":
            depth, i = depth + 1, i + 2
        elif depth and two == "-/":
            depth, i = depth - 1, i + 2
        elif depth:
            i += 1
        elif two == "--":
            end = text.find("\n", i)
            i = len(text) if end < 0 else end
        elif text[i] == '"':
            i += 1
            while i < len(text) and text[i] != '"':
                i += 2 if text[i] == "\\" else 1
            i += 1
        else:
            out.append(text[i])
            i += 1
    return "".join(out)


def closure(lean):
    """Project modules reachable from TARGET, following import lines."""
    seen, stack = set(), [TARGET]
    while stack:
        module = stack.pop()
        if module in seen:
            continue
        seen.add(module)
        source = (lean / (module.replace(".", "/") + ".lean")).read_text()
        imports = re.findall(r"^(?:public )?import (\S+)", source, re.M)
        need(all(x.split(".")[0] in ("Spencer", "Mathlib") for x in imports), f"import in {module}")
        stack += [x for x in imports if x.startswith("Spencer")]
    return seen


def make_batches(modules, size):
    batches = [modules[i:i + size] for i in range(0, len(modules), size)]
    need(Counter(m for b in batches for m in b) == Counter(modules), "batch plan coverage")
    need(all(0 < len(b) <= size for b in batches), "batch plan size")
    return batches


def preflight(out, size):
    """Verify the package, copy the sources and return (project, modules, batches)."""
    package = read_sums(PACKAGE / "PACKAGE.sha256")
    verify(PACKAGE, package)
    extra = inventory(PACKAGE) - set(package) - {"PACKAGE.sha256"}
    need(not extra, f"files not listed in PACKAGE.sha256: {sorted(extra)[:5]}")
    need(sha256(PACKAGE / "SHA256SUMS") == SOURCE_LIST_SHA256, "pinned source list")
    sources = read_sums(PACKAGE / "SHA256SUMS")

    out.mkdir(parents=True, exist_ok=False)
    project = out / "project"
    for name in [*sources, "SHA256SUMS"]:
        (project / name).parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(PACKAGE / name, project / name)
    verify(project, sources)
    need(inventory(project) == set(sources) | {"SHA256SUMS"}, "copied inventory")

    lean = project / "lean"
    files = sorted((lean / "Spencer").rglob("*.lean"))
    modules = sorted(".".join(f.relative_to(lean).with_suffix("").parts) for f in files)
    need(len(modules) == MODULES, f"module count {len(modules)}")
    need(closure(lean) == set(modules), "import closure of the final theorem")
    for f in files:
        found = FORBIDDEN.search(strip_comments(f.read_text()))
        need(not found, f"token {found and found.group()} in {f.relative_to(lean)}")
    need((lean / "lean-toolchain").read_text().strip() == TOOLCHAIN, "toolchain")
    pins = json.loads((lean / "lake-manifest.json").read_text())["packages"]
    need(len(pins) == 9, "dependency count")
    need(any(p["name"] == "mathlib" and p["rev"] == MATHLIB for p in pins), "Mathlib pin")

    batches = make_batches(modules, size)
    (out / "batches.txt").write_text(
        "".join(f"{i:03d} {m}\n" for i, b in enumerate(batches) for m in b))
    print(f"PASS preflight: {len(package)} package files, {len(modules)} modules, "
          f"{len(batches)} batches of at most {size}. No Lean was run.", flush=True)
    return project, modules, batches


class Runner:
    """Run commands in the project, one new log file each, with resource use."""

    def __init__(self, out, lean):
        self.out, self.lean = out, lean

    def __call__(self, name, command, expected=0):
        log = self.out / f"{name}.log"
        start = time.monotonic()
        with log.open("xb") as f:
            child = subprocess.Popen(command, cwd=self.lean, stdout=f, stderr=subprocess.STDOUT)
            _, status, usage = os.wait4(child.pid, 0)
        child.returncode = code = os.waitstatus_to_exitcode(status)
        unit = 1 if sys.platform == "darwin" else 1024  # ru_maxrss: bytes or KiB
        record = {
            "step": name, "exit": code,
            "wall_seconds": round(time.monotonic() - start, 1),
            "cpu_seconds": round(usage.ru_utime + usage.ru_stime, 1),
            "peak_process_gib": round(usage.ru_maxrss * unit / 2**30, 2),
        }
        with (self.out / "steps.jsonl").open("a") as f:
            f.write(json.dumps(record) + "\n")
        print(json.dumps(record), flush=True)
        need(code == expected, f"{name} exited with {code}, see {log}")
        return log.read_text()


def replay(run, modules, batches):
    seen = []
    for i, batch in enumerate(batches):
        log = run(f"replay-{i:03d}", ["lake", "env", "leanchecker", "-v", *batch])
        names = [x[len("replaying "):] for x in log.splitlines() if x.startswith("replaying ")]
        need(sorted(names) == sorted(batch), f"coverage of batch {i:03d}")
        seen += names
    need(sorted(seen) == modules, "coverage of the whole replay")
    print(f"PASS replay: {len(seen)} modules in {len(batches)} batches", flush=True)


def statements(run, lean):
    """Literal statement, separate Mathlib-only benchmark and negative control."""
    report = run("inspect", ["lake", "env", "lean", "../Inspect.lean"])
    for name in ("Benchmark", "Compare", "Negative"):
        shutil.copyfile(PACKAGE / "checks" / f"{name}.lean", lean / f"{name}.lean")
    run("benchmark", ["lake", "env", "lean", "-o", "Benchmark.olean", "Benchmark.lean"])
    # The current directory goes last, so that Lake's objects are found first.
    here = ["lake", "env", "bash", "-c", 'LEAN_PATH="$LEAN_PATH:." lean "$1"', "bash"]
    report += run("compare", [*here, "Compare.lean"])
    for name in ("Spencer.Empirical.A269673.P22.upper", "all_real", "audit_result"):
        need(f"'{name}' depends on axioms: {AXIOMS}" in report.splitlines(), f"axioms of {name}")
    negative = run("negative", [*here, "Negative.lean"], expected=1)
    need("type mismatch" in negative.lower() and "269668845" in negative and "2696 / 1000" in negative,
         "negative control failed for another reason")


def full_run(out, size):
    project, modules, batches = preflight(out, size)
    lean = project / "lean"
    os.environ.setdefault("LEAN_NUM_THREADS", "8")
    run = Runner(out, lean)
    need(LEAN_COMMIT in run("version", ["lean", "--version"]), "Lean commit")
    run("cache", ["lake", "exe", "cache", "get"])
    for pin in json.loads((lean / "lake-manifest.json").read_text())["packages"]:
        revision = subprocess.check_output(
            ["git", "-C", str(lean / ".lake/packages" / pin["name"]), "rev-parse", "HEAD"], text=True)
        need(revision.strip() == pin["rev"], f"revision of {pin['name']}")
    need(not (lean / ".lake/build/lib/lean/Spencer").exists(), "project objects before the build")
    log = run("build", ["lake", "build", TARGET])
    need(sorted(re.findall(r"Built (Spencer[.\w]+) ", log)) == modules, "coverage of the build")
    replay(run, modules, batches)
    statements(run, lean)
    verify(project, read_sums(project / "SHA256SUMS"))
    print("PASS clean build, batched replay, exact statement, axioms and negative control")


def main():
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    parser.add_argument("command", choices=["preflight", "run"])
    parser.add_argument("directory", type=Path)
    parser.add_argument("--batch", type=int, default=36, help="modules per leanchecker process")
    args = parser.parse_args()
    need(args.batch > 0, "batch size must be positive")
    out = args.directory.resolve()
    need(not out.exists(), f"{out} already exists")
    need(PACKAGE != out and PACKAGE not in out.parents, "use a directory outside the package")
    (full_run if args.command == "run" else preflight)(out, args.batch)


if __name__ == "__main__":
    main()
