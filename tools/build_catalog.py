"""Generate a self-contained, searchable inventory. Never execute the scripts."""
import argparse
import json
from html import escape
from pathlib import Path
from urllib.parse import quote

tools = Path(__file__).resolve().parent
root = tools.parent
repo = "https://github.com/JayRHa/intune-remediation-scripts"
notes = json.loads((tools / "notes.json").read_text(encoding="utf-8"))
topics = json.loads((tools / "topics.json").read_text(encoding="utf-8"))


def render(folder):
    files = sorted((p.name for p in folder.iterdir() if p.is_file()), key=str.casefold)
    scripts = [p.lower() for p in files if p.lower().endswith(".ps1")]
    if not scripts:
        return None
    if len(scripts) == 2 and any(p.startswith("detect") for p in scripts) and any(
            p.startswith("remediat") for p in scripts):
        kind = "One pair"
    elif folder.name == "Check-WinRE-Health":
        kind = "Detection only"
    else:
        kind = "Single file" if len(scripts) == 1 else "Multiple files"
    docs = int(any(p.lower() == "readme.md" for p in files))
    topic = escape(topics.get(folder.name, "Windows & devices"))
    info = ""
    if folder.name in notes:
        info = (f'<p>{escape(notes[folder.name])}</p>'
                '<p class="minor">Source reviewed · Windows pilot pending</p>')
    name = quote(folder.name)
    attrs = 'target="_blank" rel="noopener noreferrer"'
    links = "".join(f'<p><a {attrs} href="{repo}/blob/main/{name}/{quote(p)}">{escape(p)}</a></p>'
                    for p in files if p.lower().endswith((".ps1", ".md", ".json")))
    return (f'<article data-topic="{topic}" data-type="{kind}" data-doc="{docs}">'
            f'<div class="eyebrow">{topic}</div><h3><a href="{repo}/tree/main/{name}" {attrs}>'
            f'{escape(folder.name)} <span>↗</span></a></h3><p class="minor">{kind}</p>{info}'
            f'<details><summary>View source files</summary><div class="body">{links}</div></details></article>')


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    cards = []
    for path in sorted(root.iterdir(), key=lambda p: p.name.casefold()):
        if (not path.is_dir() or path.is_symlink() or path.name.startswith((".", "0 -", "_"))
                or path.name in {"assets", "tools", "tests", "docs"}):
            continue
        if card := render(path):
            cards.append(card)
    page = (tools / "catalog-template.html").read_text(encoding="utf-8")
    page = page.replace("@@count@@", str(len(cards))).replace("<!-- CATALOG -->", "\n".join(cards))
    output = root / "docs" / "index.html"
    if args.check:
        if not cards or page != output.read_text(encoding="utf-8"):
            raise SystemExit("Catalog out of date. Run python tools/build_catalog.py")
    else:
        output.parent.mkdir(exist_ok=True)
        output.write_text(page, encoding="utf-8")
    print(f"{len(cards)} folders")


if __name__ == "__main__":
    main()
