extends Node3D
# FarmFlex: identical Codex-authored male/female GLB models, including skeleton, hair and face morphs.
# Animation binding can be added when matching Mixamo clips are provided.
const ANIMATION_CONTROLLER = preload("res://scripts/ModularAnimations.gd")
const WARDROBE = preload("res://scripts/WardrobeCatalog.gd")
const FEMALE_PATH = "res://assets/characters/modular/Female/Female_Modular.gltf"
const MALE_PATH = "res://assets/characters/modular/Male/Male_Modular.gltf"
# Player-requested 0.90 scene height; scale the imported GLB uniformly without editing the source model.
# This scales ONLY the scene instance, never modifies the source GLB vertices.
const TARGET_HEIGHT = 0.90
const DEFAULT_SKIN = "#e2b49d"
var imported_character: Node3D = null
var skeleton: Skeleton3D = null
var display_height: float = 0.0
var visual_scale: float = 1.0
var mesh_count: int = 0
var current_state: String = "Idle"
var motion_controller: Node = null
var anim_player: AnimationPlayer = null
var can_prop: Node3D = null
var hoe_prop: Node3D = null
var parts: Dictionary = {}
var mask_bits: Dictionary = {}
var master_body: MeshInstance3D
var original_surfaces: Array[Material] = []
var hidden_skin: ShaderMaterial
var model_gender: String = "female"
var cloak_particles: CPUParticles3D

func _find_meshes(node: Node, out: Array[MeshInstance3D]) -> void:
    if node is Skeleton3D and skeleton == null:
        skeleton = node as Skeleton3D
    if node is MeshInstance3D and (node as MeshInstance3D).mesh != null:
        out.append(node as MeshInstance3D)
    for child in node.get_children():
        _find_meshes(child, out)

func initialize(gender: String, appearance: Dictionary = {}) -> bool:
    model_gender = gender
    var selected_path: String = MALE_PATH if gender == "male" else FEMALE_PATH
    if not ResourceLoader.exists(selected_path):
        push_warning("Modular character model is missing: " + selected_path)
        return false
    var packed: Resource = ResourceLoader.load(selected_path)
    if not (packed is PackedScene):
        push_warning("GLB did not import as PackedScene: " + selected_path)
        return false
    var created: Node = (packed as PackedScene).instantiate()
    if not (created is Node3D):
        created.free()
        return false
    imported_character = created as Node3D
    add_child(imported_character)
    var meshes: Array[MeshInstance3D] = []
    _find_meshes(imported_character, meshes)
    if meshes.is_empty():
        imported_character.queue_free()
        imported_character = null
        return false
    var hair_id: String = str(appearance.get("hair", "01")).pad_zeros(2)
    if hair_id not in ["01", "02", "03"]:
        hair_id = "01"
    var face_index: int = clampi(int(appearance.get("face", 0)), 0, 3)
    for mesh_node in meshes:
        var mesh_name: String = str(mesh_node.name)
        if mesh_name.contains("_Hair_"):
            mesh_node.visible = mesh_name.ends_with("_Hair_" + hair_id)
        elif gender == "female" and mesh_name == "Master_Head":
            master_body = mesh_node
            mesh_node.visible = true
            _apply_skin_tone(mesh_node, str(appearance.get("skin_color", DEFAULT_SKIN)), gender)
        elif mesh_name.contains("_Master_Body"):
            master_body = mesh_node
            _apply_skin_tone(mesh_node, str(appearance.get("skin_color", DEFAULT_SKIN)), gender)
        else:
            parts[mesh_name] = mesh_node
            # Default player appearance uses the starter body, no extra shoes.
            mesh_node.visible = false
        if mesh_name.contains("_Hair_") and mesh_node.visible:
            _tint_hair(mesh_node, str(appearance.get("hair_color", "#78513d")))
    if master_body == null:
        return false
    if gender == "female" and master_body.get_surface_override_material(0) != null:
        var base := master_body.mesh.surface_get_material(0) as StandardMaterial3D
        var tinted := master_body.get_surface_override_material(0) as StandardMaterial3D
        for piece: MeshInstance3D in parts.values():
            for index in piece.mesh.get_surface_count():
                var material := piece.mesh.surface_get_material(index) as StandardMaterial3D
                if material != null and material.albedo_texture == base.albedo_texture:
                    var copy := material.duplicate() as StandardMaterial3D
                    copy.albedo_texture = tinted.albedo_texture
                    piece.set_surface_override_material(index, copy)
    var keys := parts.keys()
    keys.sort()
    for i in keys.size():
        mask_bits[keys[i]] = 1 << i
    for i in master_body.mesh.get_surface_count():
        original_surfaces.append(master_body.get_active_material(i))
    var shader := Shader.new()
    shader.code = "shader_type spatial; void fragment(){discard;}"
    hidden_skin = ShaderMaterial.new()
    hidden_skin.shader = shader
    apply_equipment({})
    var low: Vector3 = Vector3(INF, INF, INF)
    var high: Vector3 = Vector3(-INF, -INF, -INF)
    var inverse_root: Transform3D = imported_character.global_transform.affine_inverse()
    mesh_count = 0
    for m in meshes:
        if not m.visible:
            continue
        var bind_transform := m.global_transform
        if skeleton != null and m.skin != null and m.skin.get_bind_count() > 0:
            var id := skeleton.find_bone(m.skin.get_bind_name(0))
            if id < 0:
                id = m.skin.get_bind_bone(0)
            if id >= 0:
                bind_transform = skeleton.global_transform * skeleton.get_bone_global_rest(id) * m.skin.get_bind_pose(0)
        var bounds: AABB = (inverse_root * bind_transform) * m.mesh.get_aabb()
        low = low.min(bounds.position)
        high = high.max(bounds.end)
        mesh_count += 1
    if mesh_count == 0:
        return false
    var raw_height: float = high.y - low.y
    if not is_finite(raw_height) or raw_height <= 0.01:
        push_warning("Unexpected GLB model height: " + str(raw_height))
        return false
    visual_scale = TARGET_HEIGHT / raw_height
    imported_character.scale = Vector3.ONE * visual_scale
    # Bounds are in the GLB's unrotated local coordinates. Rotate the origin
    # correction too, or the visible avatar will be offset from the farmer axis.
    var rest_origin: Vector3 = Vector3((low.x + high.x) * 0.5, low.y, (low.z + high.z) * 0.5)
    imported_character.rotation.y = PI
    imported_character.position = -(Basis(Vector3.UP, PI) * rest_origin) * visual_scale
    display_height = raw_height * visual_scale
    print("FARMFLEX MODULAR: gender=", gender, " visible_meshes=", mesh_count,
          " height=", display_height, " hair=", hair_id, " face=", face_index)
    if has_visible_avatar() and skeleton != null:
        motion_controller = ANIMATION_CONTROLLER.new()
        motion_controller.name = "Motion_" + gender
        add_child(motion_controller)
        if motion_controller.initialize(self, skeleton, gender):
            anim_player = motion_controller.player
            _create_hand_tools()
        else:
            motion_controller.queue_free()
            motion_controller = null
    return has_visible_avatar() and anim_player != null

func _tint_hair(mesh_node: MeshInstance3D, hex_color: String) -> void:
    if not Color.html_is_valid(hex_color) or hex_color.to_lower() == "#78513d":
        return
    var tint: Color = Color(hex_color)
    for surface_index in range(mesh_node.mesh.get_surface_count()):
        var base: Material = mesh_node.get_active_material(surface_index)
        if base is StandardMaterial3D:
            var recolored: StandardMaterial3D = (base as StandardMaterial3D).duplicate() as StandardMaterial3D
            recolored.albedo_color = tint
            mesh_node.set_surface_override_material(surface_index, recolored)

# Preserve the GLB's PBR material, texture tiling, alpha and shading.
# Only recolor warm skin pixels in the embedded body atlas (dark outfit pixels untouched).
# Default/legacy saves use the ORIGINAL materials exactly: no shader or recoloring.
func _apply_skin_tone(body: MeshInstance3D, hex_color: String, gender: String) -> void:
    if not Color.html_is_valid(hex_color) or hex_color.to_lower() == DEFAULT_SKIN:
        return
    var desired: Color = Color(hex_color)
    var reference: Vector3 = Vector3(201.0, 155.0, 132.0) if gender == "male" else Vector3(207.0, 163.0, 140.0)
    var target: Vector3 = Vector3(desired.r * 255.0, desired.g * 255.0, desired.b * 255.0)
    var gains: Vector3 = Vector3(target.x / reference.x, target.y / reference.y, target.z / reference.z)
    var recolored: Texture2D
    for idx in range(body.mesh.get_surface_count()):
        var surface: Material = body.get_active_material(idx)
        if not (surface is StandardMaterial3D):
            continue
        var original: StandardMaterial3D = surface as StandardMaterial3D
        var texture: Texture2D = original.albedo_texture
        if texture == null:
            continue
        if recolored != null:
            var cached := original.duplicate() as StandardMaterial3D
            cached.albedo_texture = recolored
            body.set_surface_override_material(idx, cached)
            continue
        var pixels: Image = texture.get_image()
        if pixels == null or pixels.is_empty():
            continue
        if pixels.is_compressed() and pixels.decompress() != OK:
            continue
        pixels.convert(Image.FORMAT_RGBA8)
        var source_bytes: PackedByteArray = pixels.get_data()
        var changed: PackedByteArray = source_bytes.duplicate()
        for at in range(0, source_bytes.size(), 4):
            var red: float = float(source_bytes[at])
            var green: float = float(source_bytes[at + 1])
            var blue: float = float(source_bytes[at + 2])
            # Warm skin clusters in original atlas; shirt/shorts are neutral charcoal.
            var warmth: float = clampf((red - green - 12.0) / 18.0, 0.0, 1.0)
            var red_blue: float = clampf((red - blue - 28.0) / 24.0, 0.0, 1.0)
            var skin_brightness: float = clampf((red - 100.0) / 35.0, 0.0, 1.0)
            var mask: float = warmth * red_blue * skin_brightness
            if mask < 0.01:
                continue
            changed[at] = clampi(roundi(lerpf(red, red * gains.x, mask)), 0, 255)
            changed[at + 1] = clampi(roundi(lerpf(green, green * gains.y, mask)), 0, 255)
            changed[at + 2] = clampi(roundi(lerpf(blue, blue * gains.z, mask)), 0, 255)
        var result_image: Image = Image.create_from_data(pixels.get_width(), pixels.get_height(), false, Image.FORMAT_RGBA8, changed)
        var material_copy: StandardMaterial3D = original.duplicate() as StandardMaterial3D
        recolored = ImageTexture.create_from_image(result_image)
        material_copy.albedo_texture = recolored
        body.set_surface_override_material(idx, material_copy)

func apply_equipment(equipped: Dictionary) -> void:
    if master_body == null:
        return
    if model_gender == "female":
        for mesh_node: MeshInstance3D in parts.values():
            mesh_node.visible = false
        for slot: String in WARDROBE.SLOTS:
            var id := str(equipped.get(slot, ""))
            var mesh_name := WARDROBE.mesh_name(id)
            if WARDROBE.full_set(id) and slot in ["top", "bottom"]:
                mesh_name = mesh_name.rsplit("_", true, 1)[0] + "_" + slot
            if not parts.has(mesh_name) and slot != "back":
                mesh_name = "Starter_" + slot
            if parts.has(mesh_name):
                (parts[mesh_name] as MeshInstance3D).visible = true
        _refresh_cloak_sparkles(str(equipped.get("back", "")) == "gear_darkcloak_back")
        return
    var active := {}
    var prefix := model_gender.capitalize() + "_Starter_"
    if not equipped.has("top"):
        active[prefix + "Top"] = true
    if not equipped.has("bottom"):
        active[prefix + "Pants"] = true
    for id in equipped.values():
        active[WARDROBE.mesh_name(str(id))] = true
    var bits := 0
    for key in parts:
        var enabled: bool = active.has(key)
        (parts[key] as MeshInstance3D).visible = enabled
        if enabled:
            bits |= int(mask_bits[key])
    for i in original_surfaces.size():
        var source := master_body.mesh.surface_get_material(i)
        var mask := source.resource_name.get_slice("_Skin_", 1).hex_to_int()
        master_body.set_surface_override_material(i, hidden_skin if (bits & mask) != 0 else original_surfaces[i])

func has_equipment_mesh(item_id: String) -> bool:
    return parts.has(WARDROBE.mesh_name(item_id))

func has_visible_avatar() -> bool:
    return imported_character != null and mesh_count > 0 and display_height >= 0.85 and display_height <= 0.95

func is_model_ready() -> bool:
    return has_visible_avatar()

# Simple tools follow the matching Mixamo hand bone, not the old hidden
# procedural character. Imported skinned gloves remain compatible.
func _tool_part(parent: Node3D, primitive: PrimitiveMesh, local_position: Vector3, tint: Color) -> MeshInstance3D:
    var mesh: MeshInstance3D = MeshInstance3D.new()
    mesh.mesh = primitive
    mesh.position = local_position
    var material: StandardMaterial3D = StandardMaterial3D.new()
    material.albedo_color = tint
    material.roughness = 0.86
    mesh.material_override = material
    parent.add_child(mesh)
    return mesh

func _create_hand_tools() -> void:
    var bone: int = -1
    for i in range(skeleton.get_bone_count()):
        if String(skeleton.get_bone_name(i)).to_lower().ends_with("righthand"):
            bone = i
            break
    if bone < 0:
        return
    var mount: BoneAttachment3D = BoneAttachment3D.new()
    mount.name = "RightHandEquipment"
    mount.bone_name = String(skeleton.get_bone_name(bone))
    skeleton.add_child(mount)
    can_prop = Node3D.new()
    can_prop.name = "WateringCan"
    can_prop.position = Vector3(0.0, 0.03, 0.02)
    mount.add_child(can_prop)
    var body: SphereMesh = SphereMesh.new()
    body.radius = 0.075
    body.height = 0.12
    _tool_part(can_prop, body, Vector3.ZERO, Color("#5ca7a2"))
    var spout: CylinderMesh = CylinderMesh.new()
    spout.top_radius = 0.012
    spout.bottom_radius = 0.021
    spout.height = 0.17
    var spout_part: MeshInstance3D = _tool_part(can_prop, spout, Vector3(0.12, 0.01, 0.0), Color("#87bab8"))
    spout_part.rotation.z = PI * 0.5
    hoe_prop = Node3D.new()
    hoe_prop.name = "DiggingHoe"
    hoe_prop.position = Vector3(0.0, -0.16, 0.03)
    mount.add_child(hoe_prop)
    var shaft: CylinderMesh = CylinderMesh.new()
    shaft.top_radius = 0.014
    shaft.bottom_radius = 0.014
    shaft.height = 0.43
    _tool_part(hoe_prop, shaft, Vector3.ZERO, Color("#936d47"))
    var blade: BoxMesh = BoxMesh.new()
    blade.size = Vector3(0.19, 0.035, 0.07)
    _tool_part(hoe_prop, blade, Vector3(0, -0.21, 0), Color("#a9afb2"))
    can_prop.visible = false
    hoe_prop.visible = false

func set_state(state: String) -> void:
    if state not in ["Idle", "Walk", "Run", "Talk", "Jump", "Water", "Dig"]:
        state = "Idle"
    current_state = state
    if can_prop != null:
        can_prop.visible = state == "Water"
    if hoe_prop != null:
        hoe_prop.visible = state == "Dig"
    if motion_controller != null:
        motion_controller.change_state(state)

# Low-cost additive sprites, supported by Godot Compatibility/Web.
func _refresh_cloak_sparkles(enabled: bool) -> void:
    if not enabled:
        if is_instance_valid(cloak_particles):
            cloak_particles.emitting = false
            cloak_particles.visible = false
        return
    var cape := parts.get("Back_DarkCloak") as MeshInstance3D
    if cape == null:
        return
    if not is_instance_valid(cloak_particles):
        cloak_particles = CPUParticles3D.new()
        cloak_particles.name = "DarkCloakSparkles"
        cloak_particles.emitting = false
        cloak_particles.amount = 72
        cloak_particles.lifetime = 1.7
        cloak_particles.randomness = 0.6
        cloak_particles.local_coords = true
        cloak_particles.emission_shape = CPUParticles3D.EMISSION_SHAPE_POINTS
        var points := PackedVector3Array()
        # The imported skinned cape has its own bind-space transform.
        # Emit in normalized character-root space instead, independent of cape bones.
        # Six evenly distributed elliptical rings surround the body at all angles.
        for ring in range(6):
            var fraction: float = float(ring) / 5.0
            var y: float = lerpf(TARGET_HEIGHT * 0.20, TARGET_HEIGHT * 0.98, fraction)
            var radius: float = lerpf(TARGET_HEIGHT * 0.32, TARGET_HEIGHT * 0.27, fraction)
            for step in range(24):
                var angle: float = TAU * (float(step) / 24.0 + float(ring % 2) / 48.0)
                points.append(Vector3(cos(angle) * radius, y, sin(angle) * radius * 0.90))
        cloak_particles.emission_points = points
        cloak_particles.direction = Vector3.UP
        cloak_particles.spread = 180.0
        cloak_particles.gravity = Vector3.ZERO
        cloak_particles.initial_velocity_min = 0.012
        cloak_particles.initial_velocity_max = 0.038
        cloak_particles.scale_amount_min = 0.45
        cloak_particles.scale_amount_max = 1.2
        var ramp := Gradient.new()
        ramp.set_color(0, Color(0.5,0.75,1.0,0.0))
        ramp.add_point(0.18, Color(0.6,0.85,1.0,0.95))
        ramp.add_point(0.55, Color(0.75,0.4,1.0,0.8))
        ramp.set_color(ramp.get_point_count()-1, Color(0.35,0.2,1.0,0.0))
        cloak_particles.color_ramp = ramp
        var image := Image.create(32,32,false,Image.FORMAT_RGBA8)
        for y in range(32):
            for x in range(32):
                var d := Vector2(x-15.5,y-15.5).length()/15.5
                var opacity := pow(maxf(0.0,1.0-d),2.0)
                image.set_pixel(x,y,Color(1,1,1,opacity))
        var mat := StandardMaterial3D.new()
        mat.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
        mat.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
        mat.blend_mode = BaseMaterial3D.BLEND_MODE_ADD
        mat.billboard_mode = BaseMaterial3D.BILLBOARD_ENABLED
        mat.vertex_color_use_as_albedo = true
        mat.albedo_texture = ImageTexture.create_from_image(image)
        var quad := QuadMesh.new()
        quad.size = Vector2(0.018,0.018)
        quad.material = mat
        cloak_particles.mesh = quad
        add_child(cloak_particles)
        cloak_particles.transform = Transform3D.IDENTITY
    if not cloak_particles.emitting:
        cloak_particles.visible = true
        cloak_particles.restart()
        cloak_particles.emitting = true
