"""Validate the public documentation and build a reproducible installation archive."""
import hashlib
import re
import xml.etree.ElementTree as ET
import zipfile
from pathlib import Path

root = Path(__file__).resolve().parents[1]
name = "JustOneMoreAdventure"
addon = root / name
toc = addon / (name + ".toc")
manifest = toc.read_text()
assert "## Interface: 16001" in manifest and "## Version: 0.4.0" in manifest
modules = [line for line in manifest.splitlines() if line.endswith(".lua")]
assert set(modules) == {p.name for p in addon.glob("*.lua")}
for binding in ET.parse(addon / "Bindings.xml").getroot():
    assert "BINDING_NAME_" + binding.attrib["name"] in (addon / "Core.lua").read_text()
for doc in [*root.glob("*.md"), *root.glob("docs/*.md")]:
    for ref in re.findall(r'\]\(([^)]+)\)|(?:src|href)="([^"]+)"', doc.read_text()):
        path = (ref[0] or ref[1]).split("#")[0]
        if path and not path.startswith("https://"):
            assert (doc.parent / path).is_file(), (doc, path)
for readme in ["README.md", "README.de.md"]:
    body = (root / readme).read_text()
    assert "https://youtu.be/zeDIl9EBjvQ" in body
    for shot in (root / "docs/screenshots").glob("*.webp"):
        assert shot.name in body
files = [toc, addon / "Bindings.xml", *(addon / x for x in modules),
         *sorted((addon / "Media").glob("*.tga")), root / "LICENSE", root / "THIRD_PARTY.md"]
assert len([p for p in files if p.suffix == ".tga"]) == 6
dist = root / "dist"
dist.mkdir(exist_ok=True)
archive = dist / (name + "-v0.4.0.zip")
with zipfile.ZipFile(archive, "w") as out:
    for source in files:
        dest = name + "/" + (source.relative_to(addon).as_posix() if addon in source.parents else source.name)
        info = zipfile.ZipInfo(dest)
        info.external_attr = 0o100644 << 16
        out.writestr(info, source.read_bytes(), compress_type=zipfile.ZIP_DEFLATED)
with zipfile.ZipFile(archive) as check:
    assert check.testzip() is None
    assert len(set(check.namelist())) == len(files)
checksum = hashlib.sha256(archive.read_bytes()).hexdigest()
archive.with_suffix(".zip.sha256").write_text(f"{checksum}  {archive.name}\n")
print(archive.name, checksum)
