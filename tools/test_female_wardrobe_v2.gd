extends SceneTree
const Visual = preload("res://scripts/ModularVisual.gd")
const Catalog = preload("res://scripts/WardrobeCatalog.gd")
func _initialize() -> void:
    run.call_deferred()
func run() -> void:
    var v := Visual.new()
    root.add_child(v)
    if not v.initialize("female", {"hair":"03"}):
        push_error("Female init failed")
        quit(1)
        return
    var errors: Array[String] = []
    var sets := {"villager":["top","bottom","shoes"],"darkrune":["headwear","top","gloves","bottom","shoes"]}
    for style in sets:
        var worn := {}
        for slot in sets[style]:
            var id: String = "gear_%s_%s" % [style,slot]
            if not Catalog.all_items().has(id) or not v.has_equipment_mesh(id):
                errors.append("Missing mesh/catalog "+id)
            if not ResourceLoader.exists(Catalog.icon_path(id)):
                errors.append("Missing icon "+id)
            worn = Catalog.wear(worn,id,slot)
        worn = Catalog.wear(worn,"gear_darkcloak_back","back")
        v.apply_equipment(worn)
        for id in worn.values():
            var mesh := v.parts.get(Catalog.mesh_name(id)) as MeshInstance3D
            if mesh == null or not mesh.visible:
                errors.append("Not visible "+id)
        if v.cloak_particles == null or not v.cloak_particles.emitting:
            errors.append("Cloak VFX not active")
        var owned := {}
        for id in worn.values(): owned[id]=1
        if Catalog.restore_equipped(worn,owned,"female") != worn:
            errors.append("Save restoration "+style)
        for slot in sets[style]:
            worn = Catalog.wear(worn,"",slot)
            v.apply_equipment(worn)
            if slot != "headwear" and not v.parts["Starter_"+slot].visible:
                errors.append("Starter missing "+slot)
        v.apply_equipment({})
        if v.cloak_particles != null and (v.cloak_particles.emitting or v.cloak_particles.visible):
            errors.append("Cloak VFX not stopped")
    print("FEMALE WARDROBE V2 CHECK ", errors)
    v.free()
    quit(0 if errors.is_empty() else 1)
