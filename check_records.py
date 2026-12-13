"""Cross-check a published verification record offline. Does not run Lean."""
import hashlib
import os
from pathlib import Path
import re
import subprocess
import sys

os.chdir(Path(__file__).resolve().parent)

def require(condition, reason):
    if not condition:
        raise SystemExit(reason)

def digest(name):
    return hashlib.sha256(Path(name).read_bytes()).hexdigest()

def inputs():
    return {p.as_posix() for p in Path("Rainbow").glob("*.lean")} | {
        "lean-toolchain", "lakefile.toml", "lake-manifest.json", "Replay.lean",
        "Audit.lean", "Rainbow.lean", "verify.py"}

log = Path("verification/check.txt").read_text("utf8")
require(log.endswith("PASS all checks\n"), "incomplete verification record")
record = re.findall(r"^([0-9a-f]{64})  (.+)$", log, re.M)
require(len(record) == len(inputs()) and {p for _,p in record} == inputs(), "incomplete digest list")
for d,p in record:
    require(digest(p)==d, "verification input changed: "+p)
print("PASS", len(record), "verification input hashes")

up = Path("verification/upstream.tsv").read_text("utf8").splitlines()[1:]
old = {p.as_posix() for p in Path("Rainbow").glob("*.lean") if not p.name.endswith("100.lean")}
old |= {"lean-toolchain","lakefile.toml","lake-manifest.json","LICENSE","Replay.lean",".gitignore",".gitattributes"}
require(len(up) == len(old) and {s.split("\t")[0] for s in up} == old, "unexpected upstream list")
for row in up:
    p,d=row.split("\t")
    require(digest(p)==d, "upstream file changed: "+p)
print("PASS", len(up), "upstream file hashes")

audit=Path("Audit.lean").read_text("utf8")
symbols=re.findall(r"^#print axioms (\S+)",audit,re.M)
require(len(set(symbols))==len(symbols)==673, "unexpected symbol list")
require(symbols==re.findall(r"^#check (\S+)",audit,re.M), "unequal check and axiom lists")
lines=log.splitlines()
entries=[]
for s in symbols:
    ends=[j for j,l in enumerate(lines) if l.startswith("'"+s+"' ")]
    require(len(ends)==1, "missing or duplicated axiom check for "+s)
    if not s.startswith("Rainbow.Substitution."):
        continue
    start=next(j for j,l in enumerate(lines) if re.match(re.escape(s)+r"(\.\{| |$)",l))
    entries.append("\n".join(lines[start:ends[0]+1]))
require(len(entries)==79, "unexpected local statement count")
require("\n\n".join(entries)+"\n" == Path("verification/statements.txt").read_text("utf8"),
        "statement extract differs")
require("PASS transitive axiom audit for 3035 declarations" in log and
        "PASS kernel replay, 153 modules, 3035 declarations, 2456 theorem declarations" in log,
        "missing kernel or axiom record")
print("PASS",len(symbols),"axiom reports and",len(entries),"extracted statements")
subprocess.run([sys.executable,"examples.py"],check=True,stdout=subprocess.DEVNULL)
subprocess.run([sys.executable,"classify.py"],check=True,stdout=subprocess.DEVNULL)
print("PASS structural regressions")
