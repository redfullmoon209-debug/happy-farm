"""Prepare the owner's wardrobe archives on an isolated checkout.
Never edit existing character models. Produce a manifest for the next rigging stage.
"""
import json, re, shutil, subprocess, tempfile, zipfile, sys
from pathlib import Path, PurePosixPath

ROOT = Path.cwd()
OUT = ROOT / "assets/ui/wardrobe"
TMP = Path(tempfile.mkdtemp(prefix="farmflex-wardrobe-"))
STYLES = {"villager":"Villager", "darkrune":"DarkRune", "kungfu":"KungFu",
          "orangesurvivor":"OrangeSurvivor", "blackred":"BlackRed", "pink":"Pink"}
SLOTS = {"head":"Head","shirt":"Shirt","gloves":"Gloves","pants":"Pants","boots":"Boots"}
MANIFEST = {"models":{}, "icons":[]}

def safe_entries(archive, dest):
    dest.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(archive) as z:
        for member in z.infolist():
            path = PurePosixPath(member.filename.replace(chr(92), "/"))
            if path.is_absolute() or ".." in path.parts or any(":" in x for x in path.parts):
                raise ValueError("Unsafe archive path: " + member.filename)
            if member.is_dir(): continue
            target = dest.joinpath(*path.parts)
            target.parent.mkdir(parents=True, exist_ok=True)
            with z.open(member) as src, target.open("wb") as dst:
                shutil.copyfileobj(src, dst)

def unpack_model(key, outer_names):
    folder = TMP / key
    folder.mkdir()
    for idx, name in enumerate(outer_names):
        safe_entries(ROOT / name, folder / ("outer_" + str(idx)))
    volumes = sorted(folder.rglob("*.7z.*"))
    archives = sorted(folder.rglob("*.7z"))
    if volumes or archives:
        combined = folder / "volumes"
        combined.mkdir()
        for path in volumes + archives:
            target = combined / path.name
            assert not target.exists(), f"Duplicate volume {path.name}"
            shutil.copy2(path, target)
        first = sorted(combined.glob("*.7z.001")) + sorted(combined.glob("*.7z"))
        assert len(first) == 1, f"Expected one first archive: {list(combined.iterdir())}"
        subprocess.run(["7z","t",str(first[0])], check=True)
        subprocess.run(["7z","x","-y","-o"+str(folder/"extracted"),str(first[0])],check=True)
    fbx = sorted(p for p in folder.rglob("*") if p.is_file() and p.suffix.lower()==".fbx")
    assert fbx, f"No FBX in {key}"
    MANIFEST["models"][key] = [str(p) for p in fbx]
    print(key, [str(p.relative_to(folder)) for p in fbx], flush=True)

def copy_ui():
    dest = TMP / "icons"
    safe_entries(ROOT / "UI.zip", dest)
    seen=set()
    for src in sorted(dest.rglob("*")):
        if not src.is_file() or src.suffix.lower() != ".png": continue
        match=re.fullmatch(r"UI_([A-Za-z0-9]+)_([A-Za-z0-9]+)",src.stem,re.I)
        if not match:
            print("Unrecognized UI file (skipped):",src.name)
            continue
        set_id, part = (x.lower() for x in match.groups())
        if set_id=="back":
            back={"darkcloak":"DarkCloak","rainbowwings":"RainbowWings"}
            if part not in back: continue
            folder="Back"; label=back[part]
        elif set_id in STYLES and part in SLOTS:
            folder=STYLES[set_id]; label=SLOTS[part]
        else: continue
        target=OUT/folder/f"UI_{folder}_{label}.png"
        assert target not in seen, f"Duplicate icon {target}"
        seen.add(target)
        raw=src.read_bytes()
        assert raw.startswith(b"\x89PNG\r\n\x1a\n"),src
        width=int.from_bytes(raw[16:20],"big"); height=int.from_bytes(raw[20:24],"big")
        target.parent.mkdir(parents=True,exist_ok=True)
        target.write_bytes(raw)
        MANIFEST["icons"].append({"path":str(target.relative_to(ROOT)),"size":[width,height]})
    assert MANIFEST["icons"], "No named wardrobe PNG icons found"

unpack_model("F_Villager",["F_Villager.zip"])
unpack_model("F_DarkRune",["F_DarkRune.7z.zip","F_DarkRune.7z (2).zip"])
unpack_model("Back_DarkCloak",["Back_DarkCloak.7z.zip","Back_DarkCloak.7z (2).zip"])
copy_ui()
Path(sys.argv[1] if len(sys.argv)>1 else "/tmp/farmflex-outfits.json").write_text(json.dumps(MANIFEST,indent=2))
print(json.dumps(MANIFEST,indent=2))
