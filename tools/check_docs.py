"""Checks the documentation: links between files work, every README lists every language, and the version agrees everywhere."""
import pathlib, re, sys

root = pathlib.Path(__file__).resolve().parent.parent
wrong = []
read = lambda p: p.read_text(encoding="utf8")

def anchors(text):
    """The names GitHub gives headings."""
    heads = re.findall(r"^#+ (.+)$", re.sub(r"```.*?```", "", text, flags=re.S), re.M)
    return {re.sub(r"[^\w\- ]", "", re.sub(r"\[([^\]]*)\]\([^)]*\)", r"\1", h).strip().lower()).replace(" ", "-") for h in heads}

pages = [p for folder in (root, root / "docs", root / ".github") for p in sorted(folder.glob("*.md"))]
for page in pages:
    text = read(page)
    for a, b in re.findall(r"\]\(([^)\s]+)\)|(?:src|href)=\"([^\"]+)\"", text):
        link = a or b
        if re.match(r"\w+:", link): continue
        path, _, anchor = link.partition("#")
        target = (page.parent / path).resolve() if path else page
        if not target.exists(): wrong.append(f"{page.name}: {link} does not exist")
        elif anchor and target.suffix == ".md" and anchor not in anchors(read(target)): wrong.append(f"{page.name}: no heading for {link}")

languages = sorted((root / "docs").glob("README.*.md"))
for page in [root / "README.md", *languages]:
    text = read(page)
    for other in languages:
        if other != page and other.name not in text: wrong.append(f"{page.name}: does not link to {other.name}")

version = re.search(r'version: "([^"]+)"', read(root / "package.blood"))[1]
if f'VERSION: str = "{version}"' not in read(root / "src/ui/view.blood"): wrong.append(f"view.blood: VERSION is not {version}")
if f"\n## {version}\n" not in read(root / "CHANGELOG.md"): wrong.append(f"CHANGELOG.md: no section for {version}")

print("\n".join(wrong) or f"{len(pages)} pages, {len(languages) + 1} languages, version {version}: all good")
sys.exit(bool(wrong))
