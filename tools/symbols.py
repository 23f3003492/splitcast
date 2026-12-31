"""Rewrites the `symbols` list in the manifests from the calls the source declares."""
import pathlib, re
root = pathlib.Path(__file__).resolve().parent.parent
names = set()
for f in (root / "src").rglob("*.blood"):
    text = f.read_text(encoding="utf8")
    names |= set(re.findall(r'^\s+fn \w+\(.*\).*= "(\w+)"$', text, re.M)) | set(re.findall(r'@c_symbol\("(\w+)"\)', text))
rows = ["@indirect"] + sorted(names, key=str.lower)
for m in [root / "package.blood", root / "measure" / "package.blood"]:
    if m.exists():
        t = m.read_text(encoding="utf8")
        body = "".join(f'            "{n}",\n' for n in rows)
        m.write_text(re.sub(r"symbols: \[.*?\n        \]", lambda _: "symbols: [\n" + body + "        ]", t, flags=re.S), encoding="utf8", newline="\n")
print(len(rows), "symbols")
