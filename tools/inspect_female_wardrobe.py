"""Blender background inspection; do not change source FBX or master."""
import bpy, json, sys
from pathlib import Path
from mathutils import Vector
manifest=json.loads(Path(sys.argv[sys.argv.index("--")+1]).read_text())
report={}
for outfit, paths in manifest["models"].items():
    report[outfit]=[]
    for file in paths:
        bpy.ops.wm.read_factory_settings(use_empty=True)
        bpy.ops.import_scene.fbx(filepath=file)
        entry={"file":Path(file).name,"meshes":[],"armatures":[]}
        for obj in bpy.context.scene.objects:
            if obj.type=="ARMATURE":
                entry["armatures"].append(obj.name)
            if obj.type!="MESH": continue
            corners=[obj.matrix_world @ Vector(v) for v in obj.bound_box]
            entry["meshes"].append({"name":obj.name,"vertices":len(obj.data.vertices),"min":[min(v[i] for v in corners) for i in range(3)],"max":[max(v[i] for v in corners) for i in range(3)],"materials":[s.material.name if s.material else "" for s in obj.material_slots],"uv_layers":len(obj.data.uv_layers)})
        assert entry["meshes"],file
        report[outfit].append(entry)
result=json.dumps(report,indent=2)
print(result)
Path("docs/female_wardrobe_import_manifest.json").write_text(result+"\n")
