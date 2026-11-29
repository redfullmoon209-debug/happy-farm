extends Node3D
# Clean Happy Farm 3D. All gameplay is new; no legacy patches.
const JOYSTICK = preload("res://scripts/Joystick.gd")
const ICON = preload("res://scripts/BadgeIcon.gd")
const SEED_ICON = preload("res://scripts/SeedIcon.gd")
const SAVE_DATA = preload("res://scripts/SaveData.gd")
const WARDROBE = preload("res://scripts/WardrobeCatalog.gd")
const MODULAR_VISUAL = preload("res://scripts/ModularVisual.gd")
const EQUIPMENT_THUMBNAIL = preload("res://scripts/EquipmentThumbnail.gd")
const ITEM_ICONS = preload("res://scripts/FarmItemIcons.gd")
const FARM_AUDIO = preload("res://scripts/FarmAudio.gd")
const GARDEN_DECOR = preload("res://scripts/GardenDecor.gd")
const GM_PROPS = preload("res://scripts/GMProps.gd")
# Each visual element is imported from a standalone transparent PNG.
# Text remains live Godot text for crisp rendering and future localization.
const UI_BUTTON: Texture2D = preload("res://assets/ui/farmflex_cream/cream_button.png")
const UI_WINDOW: Texture2D = preload("res://assets/ui/farmflex_cream/cream_hud.png")
const UI_HEADER: Texture2D = preload("res://assets/ui/farmflex_cream/cream_bar.png")
const UI_SELECTED: Texture2D = preload("res://assets/ui/farmflex_cream/effects/selected.png")
const UI_HUD: Texture2D = preload("res://assets/ui/farmflex_cream/cream_hud.png")
const UI_TOP: Texture2D = preload("res://assets/ui/farmflex_cream/cream_bar.png")
const UI_ZOOM: Texture2D = preload("res://assets/ui/farmflex_cream/cream_square.png")
const INV_TEXT = preload("res://scripts/InventoryI18n.gd")
# New separated metallic-blue inventory art. Text is always rendered by Godot.
# Standalone ORIGINAL ivory/gold vector layers, not screenshots or cropped graphics.
# Text remains dynamic Godot labels for both Thai and English.
const INV_FRAME: Texture2D = preload("res://assets/ui/pearl/background.svg")
const INV_CHARACTER: Texture2D = preload("res://assets/ui/pearl/background.svg")
const INV_RIGHT: Texture2D = preload("res://assets/ui/pearl/right_surface.svg")
const INV_SLOT: Texture2D = preload("res://assets/ui/pearl/slot_empty.svg")
const INV_SLOT_SELECTED: Texture2D = preload("res://assets/ui/pearl/slot_selected.svg")
const INV_EQUIPMENT: Texture2D = preload("res://assets/ui/pearl/equipment_slot.svg")
const INV_BUTTON: Texture2D = preload("res://assets/ui/pearl/button.svg")
const INV_CLOSE: Texture2D = preload("res://assets/ui/pearl/close.svg")
const INV_TITLE: Texture2D = preload("res://assets/ui/pearl/title.svg")
# Pixel-derived independent images cut from the user's exact supplied sheet.
const USER_INV_BORDER: Texture2D = preload("res://assets/ui/pearl/background.svg")
const USER_INV_TITLE: Texture2D = preload("res://assets/ui/pearl/title.svg")
const USER_INV_PREVIEW: Texture2D = preload("res://assets/ui/pearl/character_backdrop.svg")
const USER_INV_STATS: Texture2D = preload("res://assets/ui/pearl/stats.svg")
const USER_INV_SLOT: Texture2D = preload("res://assets/ui/pearl/slot_empty.svg")
const USER_INV_SELECTED: Texture2D = preload("res://assets/ui/pearl/slot_selected.svg")
const USER_INV_BUTTON: Texture2D = preload("res://assets/ui/pearl/button.svg")
const USER_INV_CLOSE: Texture2D = preload("res://assets/ui/pearl/close.svg")
const USER_EQUIP_HAT: Texture2D = preload("res://assets/ui/pearl/icon_hat.svg")
const USER_EQUIP_TOP: Texture2D = preload("res://assets/ui/pearl/icon_top.svg")
const USER_EQUIP_GLOVE: Texture2D = preload("res://assets/ui/pearl/glove_single.svg")
const USER_EQUIP_PANTS: Texture2D = preload("res://assets/ui/pearl/icon_pants.svg")
const USER_EQUIP_SHOES: Texture2D = preload("res://assets/ui/pearl/icon_shoes.svg")
const USER_EQUIP_BACK: Texture2D = preload("res://assets/ui/pearl/icon_back.svg")
const ICON_GLOVE_SINGLE: Texture2D = preload("res://assets/ui/pearl/glove_single.svg")
const THAI = preload("res://assets/Sarabun-Regular.ttf")
const THAI_BOLD = preload("res://assets/Sarabun-SemiBold.ttf")
const SAVE = "user://happy_farm_clean.json"
const CROPS = [
    {"name":"แครอต","price":8,"reward":19,"time":16.0,"tint":"#e9823d"},
    {"name":"ผักกาด","price":10,"reward":24,"time":20.0,"tint":"#b0d16f"},
    {"name":"มะเขือเทศ","price":14,"reward":32,"time":26.0,"tint":"#d95143"},
    {"name":"ข้าวโพด","price":18,"reward":42,"time":32.0,"tint":"#e8c451"},
    {"name":"ฟักทอง","price":24,"reward":58,"time":42.0,"tint":"#d28b3d"},
    {"name":"สตรอว์เบอร์รี","price":22,"reward":52,"time":38.0,"tint":"#d84f65"}
]
const SOIL = Color("#75523f")
const WET = Color("#493a34")
const GREEN = Color("#529964")
const CENTER = Vector3(3.5,0,0)
const FARM_COLUMNS: int = 10
const FARM_ROWS: int = 5
const PLOTS_PER_LEVEL: int = 5
const MAX_FARM_LEVEL: int = 10
# Begin with the five central beds closest to the farmer's spawn.
# Unlock adjacent beds first, then move toward the opposite end of the farm.
const PLOT_UNLOCK_ORDER = [
    43, 44, 45, 46, 47, 40, 41, 42, 48, 49,
    33, 34, 35, 36, 37, 30, 31, 32, 38, 39,
    23, 24, 25, 26, 27, 20, 21, 22, 28, 29,
    13, 14, 15, 16, 17, 10, 11, 12, 18, 19,
    3, 4, 5, 6, 7, 0, 1, 2, 8, 9
]
const PEN_CAPACITY: int = 4
const MAX_PENS: int = 4
const PEN_BASE_PRICE: int = 150
const PIG_PRICE: int = 90
const PLOT_KIT_PRICE: int = 75
const TREE_VARIANTS = ["STOak2", "STPine3", "STWillow2", "STColumnar1", "STSwiggly1"]
const TREE_NAMES = ["โอ๊ก", "สน", "วิลโลว์", "ทรงสูง", "กิ่งโค้ง"]
const TREE_PRICES = [65, 75, 80, 75, 90]
const MAX_EXTRA_PLOTS: int = 120
const MAX_PLANTED_TREES: int = 80
const WORLD_SIZE: float = 450.0
const WORLD_MIN: float = -237.5
const WORLD_MAX: float = 212.5
const ZONE_SIZE: float = 25.0
const ZONE_COLUMNS: int = 18
const STARTER_ZONES = [171]
const MAX_DECORATIONS: int = 260
const DECOR_NAMES = [
    "ม้านั่งไม้", "รั้วไม้", "กระถางดอกไม้", "โคมไฟสวน",
    "น้ำพุ", "หุ่นไล่กา", "ป้ายไม้", "กองฟาง",
    "โต๊ะปิกนิก", "บ่อน้ำ", "พุ่มไม้", "ทางเดินหิน",
    "ตู้จดหมาย", "ศาลาพัก", "สวนหิน", "ตะเกียง"
]
const DECOR_PRICES = [110, 35, 45, 120, 600, 175, 80, 45, 220, 320, 35, 25, 70, 850, 95, 55]
const DECOR_RADII = [1.1, 0.7, 0.9, 0.9, 2.1, 1.0, 0.7, 1.1, 1.8, 1.6, 1.1, 0.9, 0.7, 2.8, 1.5, 0.8]
# Temporary browser playtest only. Set false AND remove the GM tool before launch.
# Client-side currency is not secure for real-money or competitive economies.
# Browser GM preview is intentionally an INSECURE single-player debug gate.
# Never use a URL parameter as authentication on a production shared server.
var GM_TEST_MODE: bool = not OS.has_feature("web") or str(JavaScriptBridge.eval("(new URLSearchParams(window.location.search)).get('gmtest')", true)) == "1"
# Close enough to inspect the farmer; wide enough for all 10 x 5 beds.
# Every zoom input uses the same limits; the camera stays perspective.
const CAMERA_ZOOM_MIN: float = 6.0
const CAMERA_ZOOM_MAX: float = 78.0
const CAMERA_TAP_SLOP: float = 9.0
const CAMERA_PINCH_MIN_GAP: float = 10.0
const CAMERA_PITCH_MIN: float = -1.56206968 # -89.5 degrees: ground
const CAMERA_PITCH_MAX: float = 1.56206968 # +89.5 degrees: sky
const CAMERA_PITCH_SENSITIVITY: float = 0.014
const CAMERA_SMOOTH_SPEED: float = 16.0
const CAMERA_GROUND_CLEARANCE: float = 0.15
const CAMERA_GROUND_BLEND: float = 0.25
var materials: Dictionary = {}
var plot_places: Array[Vector3] = []
var plant_roots: Array[Node3D] = []
var dirt_meshes: Array[MeshInstance3D] = []
var grow_stages: Array[int] = []
var plot_locks: Array[Node3D] = []
var plots: Array = []
var plot_kits: int = 0
var tree_kits: Array = [0, 0, 0, 0, 0]
var selected_tree: int = 0
var wood: int = 0
var saved_extra_plots: Array = []
var placed_trees_data: Array = []
var removed_trees: Array = []
var extra_plot_nodes: Array[Node3D] = []
var base_tree_nodes: Array[Node3D] = []
var placed_tree_nodes: Array[Node3D] = []
var unlocked_zones: Array = STARTER_ZONES.duplicate()
var produce: Array = [0,0,0,0,0,0]
var avatar_gender: String = "female"
var character_profile: Dictionary = {}
# Gender change is a consumed item, never a free UI toggle.
const GENDER_CHANGE_CARD_PRICE: int = 200
const INVENTORY_CAPACITY: int = 200
const CLOTHING_SLOTS: Array[String] = ["headwear", "top", "gloves", "bottom", "shoes", "back"]
const CLOTHING_SLOT_NAMES: Dictionary = {
    "headwear": "หมวก", "top": "เสื้อ", "gloves": "ถุงมือ",
    "bottom": "กางเกง/กระโปรง", "shoes": "รองเท้า", "back": "ผ้าคลุม/ปีก"
}
var CLOTHING_CATALOG: Dictionary = WARDROBE.all_items()
# Equipment IDs resolve to the skinned wardrobe in each imported model.
var REAL_CLOTHING_MESH_IDS: Array[String] = WARDROBE.available_item_ids()
var gender_change_tickets: int = 0
var clothing_owned: Dictionary = WARDROBE.starter_inventory()
var clothing_equipped: Dictionary = {}
# Temporary browser-only avatar preview; never persisted into the farm save.
var test_avatar_gender: String = ""
var original_locked_profile: Dictionary = {}
var sell_button: Button
var zone_covers: Array[MeshInstance3D] = []
var zone_signs: Array[Label3D] = []
var pending_zone_id: int = -1
var decor_kits: Array = [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
var selected_decor: int = 0
var placed_decor_data: Array = []
var gm_placed_props: Array = []
var gm_prop_nodes: Array[Node3D] = []
var gm_selected_asset: String = ""
var gm_build_mode: String = ""
var gm_target_index: int = -1
var gm_rotation_deg: float = 0.0
var gm_scale_value: float = 1.0
var decor_nodes: Array[Node3D] = []
var placement_preview: MeshInstance3D
var landscaping_mode: bool = false
var farm_level: int = 1
var farm_xp: int = 0
var coins: int = 250
var seeds: Array = [4, 2, 2, 0, 0, 0]
var feed: int = 4
var pigs: int = 1
var pens: int = 1
var pen_nodes: Array[Node3D] = []
var pig_nodes: Array[Node3D] = []
var pig_roam_positions: Array[Vector3] = []
var pen_locations: Array[Vector3] = [
    Vector3(7.8, 0, -8.5), Vector3(16.8, 0, -4.4),
    Vector3(16.8, 0, 4.2), Vector3(24.0, 0, -4.4)
]
var selected_seed: int = 0
var tool_mode: String = "plant"
var farmer: Node3D
var farmer_visual: Variant = null
var camera: Camera3D
var camera_yaw: float = 0.65
var camera_pitch: float = -0.79
var camera_distance: float = 39.0
var camera_focus: Vector3 = Vector3.ZERO
var camera_render_yaw: float = 0.65
var camera_render_pitch: float = -0.79
var camera_render_distance: float = 39.0
var actor_goal: Vector3 = Vector3.ZERO
var work_plot: int = -1
var work_time: float = 0.0
var jumping: float = 0.0
var jump_velocity: float = 0.0
var running: bool = false
var run_toggle: bool = false
var tick: float = 0.0
var elapsed: float = 0.0
var drag_camera: bool = false
var touch_cam: int = -1
var touch_down: Vector2
var touch_last: Vector2
var cam_dragged: bool = false
# Only touches on empty world count toward a pinch; joystick/buttons use their own fingers.
var camera_touches: Dictionary = {}
var pinch_last_gap: float = 0.0
var pinch_was_active: bool = false
var touch_button_fingers: Dictionary = {}
# Godot emits an emulated mouse event BEFORE its corresponding touch event.
# Keep its ownership until mouse-up, even when the finger crosses a control.
var block_touch_mouse: bool = false
# Real keyboard key-down/up state for Web exports. Use physical key codes
# so WASD remains reliable even with a non-English keyboard layout.
var keyboard_held: Dictionary = {}
var stick: Control
var stick_label: Label
var ui: Control
var status_label: Label
var farm_level_label: Label
var money_label: Label
var seed_select: OptionButton
var shop_panel: Panel
var action_buttons: Dictionary = {}
var landscape_button: Button
var landscape_shop_button: Button
var shop_plot_button: Button
var shop_tree_buttons: Array[Button] = []
var shop_decor_buttons: Array[Button] = []
var gm_button: Button
var gm_panel: Panel
var gm_title: Label
var gm_coin_input: SpinBox
var gm_level_input: SpinBox
var gm_build_panel: Panel
var gm_build_title: Label
var gm_build_description: Label
var gm_build_scroll: ScrollContainer
var gm_build_grid: GridContainer
var gm_build_category_buttons: Dictionary = {}
var gm_build_item_buttons: Dictionary = {}
var gm_build_category: String = "trees"
var gm_build_mode_buttons: Dictionary = {}
var gm_build_scale: SpinBox
var gm_build_rotate: SpinBox
var gm_build_open_button: Button
var gm_build_close_button: Button
var land_confirm: ConfirmationDialog
var run_button: Button
var jump_button: Button
var zoom_in_button: Button
var zoom_out_button: Button
var ui_top: Panel
var ui_bottom: Panel
# Collapsible farming tool tray, independent of which farming tool is selected.
var tool_menu_open: bool = false
var tool_menu_toggle_button: Button
var touch_controls: bool = false
var title_label: Label
var shop_button: Button
var feed_button: Button
var seed_caption: Label
var shop_heading: Label
var shop_header_art: TextureRect
var bag_header_art: TextureRect
var gm_header_art: TextureRect
var shop_close: Button
var shop_feed: Button
var shop_scroll: ScrollContainer
var shop_grid: GridContainer
var shop_wardrobe_buttons: Dictionary = {}
# Category navigation for the left-side purchase grid.
var shop_category: String = "clothing"
var shop_clothing_slot: String = "all"
var shop_category_buttons: Dictionary = {}
var shop_slot_buttons: Dictionary = {}
var shop_item_categories: Dictionary = {}
var shop_item_slots: Dictionary = {}
# Equal-width shop halves: shop goods on left, farm produce sell inventory on right.
var shop_buy_title: Label
var shop_sell_title: Label
var shop_sell_scroll: ScrollContainer
var shop_sell_grid: GridContainer
var shop_sell_cards: Array[Button] = []
var shop_sell_count_labels: Array[Label] = []
var shop_sell_entries: Array[Dictionary] = []
var shop_sell_selected: int = -1
var shop_sell_detail: Label
var shop_sell_one_button: Button
var shop_buy_information: Label
var shop_trade_panel: Panel
var shop_trade_title: Label
var shop_trade_details: Label
var shop_trade_icon: TextureRect
var shop_trade_confirm: Button
var shop_trade_cancel: Button
var shop_trade_quantity: SpinBox
var shop_trade_quantity_label: Label
var shop_pending_trade: Dictionary = {}
var shop_livestock_label: Label
var shop_pen_button: Button
var shop_pig_button: Button
var bag_button: Button
var change_seed_button: Button
var active_seed_label: Label
var bag_panel: Panel
var bag_right_decoration: Panel
var bag_title_decoration: TextureRect
var bag_metal_edge_overlay: TextureRect
var bag_character_backdrop: TextureRect
var bag_stats_backdrop: TextureRect
var bag_header: ColorRect
var bag_heading: Label
var bag_close: Button
var bag_language_button: Button
var inventory_language: String = "th"
var bag_summary: Label
var bag_scroll: ScrollContainer
var bag_grid: GridContainer
var bag_footer: Label
var bag_save_status: Label
var bag_export_button: Button
var bag_import_button: Button
var character_button: Button
var bag_items_tab: Button
var character_panel: Panel
var character_title: Label
var character_close: Button
var character_gender_label: Label
var gender_item_button: Button
var character_scroll: ScrollContainer
var character_slot_list: VBoxContainer
var gender_change_confirmation: ConfirmationDialog
var farm_audio: Node
var audio_button: Button
var voice_caption: Panel
var voice_caption_label: Label
var voice_caption_tween: Tween
var prompt_timer: float = 0.0
var footstep_timer: float = 0.0
var save_chip: Panel
var save_icon: Control
var save_status_label: Label
var save_status_text: String = "ยังไม่บันทึก"
var save_status_ok: bool = false
var restore_confirm: ConfirmationDialog
var pending_restore: Dictionary = {}
var browser_import_callback: JavaScriptObject
var bag_cards: Array[Button] = []
var bag_counts: Array[Label] = []
var inventory_slots: Array[Button] = []
var inventory_entries: Array[Dictionary] = []
var equipment_thumbnail_cache: Dictionary = {}
var inventory_selected_index: int = -1
var character_preview_frame: SubViewportContainer
var character_preview_viewport: SubViewport
var character_preview_avatar: Node3D
var character_preview_gender: String = ""
var character_preview_shoes: String = ""
var character_preview_equipment: Dictionary = {}
var character_preview_rotation_y: float = PI
var character_preview_dragging: bool = false
var character_equipment_buttons: Dictionary = {}
var inventory_detail_panel: Panel
var inventory_detail_name: Label
var inventory_detail_description: Label
var inventory_equip_button: Button
var inventory_detail_close: Button
var character_info_label: Label
var message: String = "เลือกเครื่องมือ แล้วแตะแปลงผัก"

func _ready() -> void:
    # Sarabun fully supports Thai, digits, Latin and punctuation.
    ThemeDB.fallback_font = THAI
    load_save()
    _read_locked_character_from_browser()
    build_scene()
    build_farmer()
    farm_audio = FARM_AUDIO.new()
    farm_audio.name = "FarmAudio"
    add_child(farm_audio)
    farm_audio.subtitle.connect(_show_voice_caption)
    build_ui()
    if OS.has_feature("web") and str(JavaScriptBridge.eval("(new URLSearchParams(window.location.search)).get('wardrobe')", true)) == "1":
        open_backpack_view()
    _focus_game_canvas()
    refresh_plants()
    refresh_labels()
    update_camera()
    get_viewport().size_changed.connect(update_sizes)
    if OS.has_feature("web"):
        browser_import_callback = JavaScriptBridge.create_callback(_on_browser_import)
        var web_window: JavaScriptObject = JavaScriptBridge.get_interface("window")
        if web_window != null:
            web_window.happyFarmReceiveSave = browser_import_callback
    _refresh_save_indicator()


# Character creation is a distinct page. It never modifies the original Character Lab.
# The farm save stays intact; only locked appearance fields are imported.
func _read_locked_character_from_browser() -> void:
    if not OS.has_feature("web"):
        return
    var text_value: Variant = JavaScriptBridge.eval("window.localStorage.getItem('farmflex_character_v1')", true)
    if typeof(text_value) != TYPE_STRING or str(text_value).is_empty():
        return
    var decoded: Variant = JSON.parse_string(str(text_value))
    if typeof(decoded) != TYPE_DICTIONARY or not bool(decoded.get("locked", false)):
        return
    var chosen_gender: String = str(decoded.get("sex", "")).to_lower()
    if chosen_gender not in ["female", "male"]:
        return
    avatar_gender = chosen_gender
    character_profile = decoded.duplicate(true)
    # Changing a locked gender is no longer possible through a URL test flag.
    # Only consuming the in-game gender-change card may persist the change.

func make_material(color: Color) -> StandardMaterial3D:
    var key: String = color.to_html()
    if not materials.has(key):
        var m: StandardMaterial3D = StandardMaterial3D.new()
        m.albedo_color = color
        m.roughness = 0.95
        materials[key] = m
    return materials[key]

func cube(root: Node3D, pos: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    var obj: MeshInstance3D = MeshInstance3D.new()
    var mesh: BoxMesh = BoxMesh.new()
    mesh.size = dimensions
    obj.mesh = mesh
    obj.material_override = make_material(color)
    obj.position = pos
    root.add_child(obj)
    return obj

func ball(root: Node3D, pos: Vector3, dimensions: Vector3, color: Color) -> MeshInstance3D:
    var obj: MeshInstance3D = MeshInstance3D.new()
    var mesh: SphereMesh = SphereMesh.new()
    mesh.radius = 0.5
    mesh.height = 1.0
    mesh.radial_segments = 12
    mesh.rings = 6
    obj.mesh = mesh
    obj.position = pos
    obj.scale = dimensions
    obj.material_override = make_material(color)
    root.add_child(obj)
    return obj

func stalk(root: Node3D, pos: Vector3, height: float, radius: float, color: Color) -> MeshInstance3D:
    var mesh: CylinderMesh = CylinderMesh.new()
    mesh.height = height
    mesh.top_radius = radius
    mesh.bottom_radius = radius
    mesh.radial_segments = 10
    var obj: MeshInstance3D = MeshInstance3D.new()
    obj.mesh = mesh
    obj.material_override = make_material(color)
    obj.position = pos
    root.add_child(obj)
    return obj

# Use the owner's actual Stylized Trees FBX files and matching texture atlases.
# Models use old Windows texture paths, so explicitly rebind their materials here.
func _tree_material(variant: String, foliage: bool) -> StandardMaterial3D:
    var family: String = "STColumnar"
    if variant.begins_with("STOak"):
        family = "STOak"
    elif variant.begins_with("STPine"):
        family = "STPine"
    elif variant.begins_with("STSwiggly"):
        family = "STSwiggly"
    elif variant.begins_with("STWillow"):
        family = "STWillow"
    var key: String = "tree:%s:%s" % [family, "leaf" if foliage else "trunk"]
    if materials.has(key):
        return materials[key] as StandardMaterial3D
    var atlases: Dictionary = {
        "STColumnar": ["STLeafTexture1.png", "STColumnarTrunkTexture.png"],
        "STOak": ["STOakLeafTexture1.png", "STOakTrunkTexture.png"],
        "STPine": ["STPineLeafTexture.png", "STPineTrunkTexture.png"],
        "STSwiggly": ["STAltLeafTexture.png", "STSwigglyTrunkTexture.png"],
        "STWillow": ["STWillowLeafTexture.png", "STWillowTrunkTexture.png"]
    }
    var atlas_files: Array = atlases[family]
    var atlas: String = str(atlas_files[0 if foliage else 1])
    var result: StandardMaterial3D = StandardMaterial3D.new()
    result.albedo_texture = load("res://assets/trees/Textures/" + atlas) as Texture2D
    result.roughness = 0.94
    if foliage:
        result.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA_SCISSOR
        result.alpha_scissor_threshold = 0.3
        result.cull_mode = BaseMaterial3D.CULL_DISABLED
    materials[key] = result
    return result

func _prepare_tree_model(model: Node3D, variant: String, target_height: float) -> bool:
    # Traverse the imported FBX hierarchy. Fit every variant to the farm's
    # meter-scale world while putting the lowest point on the terrain.
    var nodes: Array[Node] = [model]
    var bounds: AABB = AABB()
    var has_geometry: bool = false
    while not nodes.is_empty():
        var candidate: Node = nodes.pop_back()
        for child in candidate.get_children():
            nodes.append(child)
        if not (candidate is MeshInstance3D):
            continue
        var mesh_node: MeshInstance3D = candidate as MeshInstance3D
        if mesh_node.mesh == null:
            continue
        for surface in range(mesh_node.mesh.get_surface_count()):
            var source_material: Material = mesh_node.mesh.surface_get_material(surface)
            var material_name: String = ""
            if source_material != null:
                material_name = source_material.resource_name.to_lower()
            if material_name.is_empty():
                material_name = mesh_node.mesh.surface_get_name(surface).to_lower()
            if material_name.is_empty():
                material_name = mesh_node.name.to_lower()
            var foliage: bool = material_name.contains("leaf") or material_name.contains("leaves") or material_name.contains("needle")
            if material_name.contains("trunk") or material_name.contains("bark"):
                foliage = false
            mesh_node.set_surface_override_material(surface, _tree_material(variant, foliage))
        var mesh_bounds: AABB = mesh_node.mesh.get_aabb()
        for x in [0.0, 1.0]:
            for y in [0.0, 1.0]:
                for z in [0.0, 1.0]:
                    var corner: Vector3 = mesh_bounds.position + mesh_bounds.size * Vector3(x, y, z)
                    var local_point: Vector3 = model.to_local(mesh_node.to_global(corner))
                    if not has_geometry:
                        bounds = AABB(local_point, Vector3.ZERO)
                        has_geometry = true
                    else:
                        bounds = bounds.expand(local_point)
    if not has_geometry or bounds.size.y <= 0.001:
        return false
    var max_width: float = maxf(bounds.size.x, bounds.size.z)
    var fit: float = minf(target_height / bounds.size.y, 5.6 / maxf(max_width, 0.001))
    model.scale = Vector3.ONE * fit
    model.position.y = -bounds.position.y * fit
    return true

func tree(pos: Vector3, variant: String = "STOak2", target_height: float = 4.7, yaw: float = 0.0) -> Node3D:
    var group: Node3D = Node3D.new()
    group.name = "Tree_%s" % variant
    group.position = pos
    group.rotation_degrees = Vector3(0, yaw, 0)
    add_child(group)
    var resource: PackedScene = load("res://assets/trees/Models/%s.fbx" % variant) as PackedScene
    if resource != null:
        var instance: Node = resource.instantiate()
        if instance is Node3D:
            var model: Node3D = instance as Node3D
            group.add_child(model)
            if _prepare_tree_model(model, variant, target_height):
                group.add_to_group("farm_imported_trees")
                return group
            group.remove_child(model)
            model.queue_free()
    # Fall back to the old lightweight tree if an FBX is unavailable.
    stalk(group, Vector3(0,1.15,0), 2.25, 0.20, Color("#86654b"))
    ball(group, Vector3(0,2.65,0), Vector3(2.2,1.75,2.05), Color("#528f61"))
    ball(group, Vector3(-0.6,2.4,0.1), Vector3(1.5,1.4,1.4), Color("#72b16f"))
    ball(group, Vector3(0.65,2.6,0), Vector3(1.3,1.4,1.3), Color("#81bb76"))
    return group

func build_scene() -> void:
    var world: WorldEnvironment = WorldEnvironment.new()
    world.environment = Environment.new()
    world.environment.background_mode = Environment.BG_SKY
    var sky_material: ProceduralSkyMaterial = ProceduralSkyMaterial.new()
    sky_material.sky_top_color = Color("#78b7e9")
    sky_material.sky_horizon_color = Color("#d6eef4")
    sky_material.ground_bottom_color = Color("#a5bd88")
    sky_material.ground_horizon_color = Color("#d6eef4")
    var sky: Sky = Sky.new()
    sky.sky_material = sky_material
    world.environment.sky = sky
    world.environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
    world.environment.ambient_light_color = Color("#c2d5cb")
    world.environment.ambient_light_energy = 0.55
    add_child(world)
    var sun: DirectionalLight3D = DirectionalLight3D.new()
    sun.rotation_degrees = Vector3(-55,-32,-10)
    sun.light_color = Color("#fff0d2")
    sun.light_energy = 0.9
    sun.shadow_enabled = true
    add_child(sun)
    camera = Camera3D.new()
    camera.projection = Camera3D.PROJECTION_PERSPECTIVE
    camera.fov = 60.0
    camera.near = 0.05
    camera.current = true
    add_child(camera)

    # 450m square, centered on the starter parcel rather than a grid junction.
    cube(self, Vector3(-12.5,-0.24,-12.5), Vector3(WORLD_SIZE,0.45,WORLD_SIZE), Color("#85ba77"))
    _build_land_zones()
    cube(self, Vector3(-11.6,0,0), Vector3(1.0,0.04,21.0), Color("#d2c397"))
    cube(self, Vector3(0,0,10.8), Vector3(24.0,0.04,1.4), Color("#d2c397"))
    cube(self, Vector3(11.6,0,0), Vector3(1.0,0.04,21.0), Color("#d2c397"))

    var house: Node3D = Node3D.new()
    house.name = "FarmHouse"
    house.position = Vector3(-8.0,0,-8.4)
    add_child(house)
    cube(house, Vector3(0,1.5,0), Vector3(4.5,3,3.9), Color("#efdebb"))
    # Both slopes meet at a raised ridge; the eaves overhang the 3m walls.
    var roof_pitch: float = 0.59
    var roof_half_span: float = 2.55
    var roof_thickness: float = 0.32
    var roof_eave_height: float = 3.12
    var roof_center_height: float = roof_eave_height + roof_half_span * 0.5 * tan(roof_pitch)
    var roof_dimensions: Vector3 = Vector3(roof_half_span / cos(roof_pitch), roof_thickness, 4.5)
    var roof_l: MeshInstance3D = cube(house,Vector3(-roof_half_span * 0.5,roof_center_height,0),roof_dimensions,Color("#a8584d"))
    roof_l.name = "RoofLeft"
    roof_l.rotation.z = roof_pitch
    var roof_r: MeshInstance3D = cube(house,Vector3(roof_half_span * 0.5,roof_center_height,0),roof_dimensions,Color("#a8584d"))
    roof_r.name = "RoofRight"
    roof_r.rotation.z = -roof_pitch
    # Close the triangular attic ends up to the underside of the roof.
    var gable_height: float = roof_eave_height + roof_half_span * tan(roof_pitch) - roof_thickness * 0.5 / cos(roof_pitch) - 3.0
    var gable_mesh: PrismMesh = PrismMesh.new()
    gable_mesh.size = Vector3(4.5,gable_height,3.9)
    var gable: MeshInstance3D = MeshInstance3D.new()
    gable.name = "Gable"
    gable.mesh = gable_mesh
    gable.position = Vector3(0,3.0 + gable_height * 0.5,0)
    gable.material_override = make_material(Color("#efdebb"))
    house.add_child(gable)
    cube(house, Vector3(0,1.05,2), Vector3(1.10,2.1,0.1), Color("#936e50"))
    cube(house, Vector3(-1.4,2,2.02), Vector3(0.75,0.9,0.1), Color("#7db4c3"))
    cube(house, Vector3(1.4,2,2.02), Vector3(0.75,0.9,0.1), Color("#7db4c3"))

    for row in range(FARM_ROWS):
        for col in range(FARM_COLUMNS):
            var pos: Vector3 = Vector3((float(col)-4.5)*2.28, 0, (float(row)-1.5)*2.26)
            plot_places.append(pos)
            var plot: Node3D = Node3D.new()
            plot.position = pos
            add_child(plot)
            var soil: MeshInstance3D = cube(plot,Vector3(0,0.12,0),Vector3(1.93,0.22,1.92),SOIL)
            dirt_meshes.append(soil)
            for edge in [-1.0,1.0]:
                cube(plot,Vector3(edge,0.17,0),Vector3(0.12,0.19,2.04),Color("#c8aa74"))
                cube(plot,Vector3(0,0.17,edge),Vector3(2.04,0.19,0.12),Color("#c8aa74"))
            for furrow in [-0.55,0.0,0.55]:
                cube(plot,Vector3(furrow,0.242,0),Vector3(0.11,0.032,1.45),Color("#926b4b"))
            var plant_holder: Node3D = Node3D.new()
            plant_holder.position.y = 0.28
            plot.add_child(plant_holder)
            plant_roots.append(plant_holder)
            grow_stages.append(-1)
            # Visible but unavailable plots show the required farm level.
            var plot_lock: Node3D = Node3D.new()
            plot_lock.name = "LevelLock"
            plot_lock.position.y = 0.27
            plot.add_child(plot_lock)
            cube(plot_lock, Vector3.ZERO, Vector3(1.78, 0.045, 1.78), Color("#55615c"))
            cube(plot_lock, Vector3(0, 0.21, 0), Vector3(0.38, 0.27, 0.23), Color("#e5c783"))
            for side in [-1.0, 1.0]:
                cube(plot_lock, Vector3(side * 0.13, 0.40, 0), Vector3(0.09, 0.18, 0.09), Color("#e5c783"))
            cube(plot_lock, Vector3(0, 0.49, 0), Vector3(0.35, 0.08, 0.09), Color("#e5c783"))
            var lock_label: Label3D = Label3D.new()
            lock_label.name = "RequiredLevel"
            lock_label.text = "Lv.%d" % required_farm_level(row * FARM_COLUMNS + col)
            lock_label.font = THAI_BOLD
            lock_label.font_size = 50
            lock_label.pixel_size = 0.008
            lock_label.outline_size = 7
            lock_label.modulate = Color("#fff1d0")
            lock_label.rotation_degrees.x = -90.0
            lock_label.position = Vector3(0, 0.07, 0.49)
            plot_lock.add_child(lock_label)
            plot_locks.append(plot_lock)
    update_plot_locks()

    # All owned pens/pigs are regenerated here and after purchases/imports.
    rebuild_livestock()
    # A border of owner-supplied trees leaves the 50 plots, paths and pens open.
    # Each row is [position, FBX variant, height in world units, yaw in degrees].
    for planting in [
        [Vector3(-29,0,4), "STOak2", 4.9, 22.0],
        [Vector3(-29,0,13), "STWillow2", 5.0, 85.0],
        [Vector3(-25,0,-15), "STPine3", 5.4, 170.0],
        [Vector3(-18,0,15), "STSwiggly1", 4.8, 36.0],
        [Vector3(-7,0,-15), "STColumnar1", 4.9, 140.0],
        [Vector3(0,0,-15), "STOak1", 5.0, 55.0],
        [Vector3(9,0,-15), "STPine2", 5.3, 11.0],
        [Vector3(27,0,-15), "STWillow1", 5.2, 102.0],
        [Vector3(29,0,15), "STColumnar2", 4.9, 65.0],
        [Vector3(-29,0,-10), "STOak3", 4.8, 204.0],
        [Vector3(-13,0,16), "STWillow3", 4.9, 46.0],
        [Vector3(2,0,17), "STPine4", 5.2, 267.0],
        [Vector3(17,0,17), "STSwiggly2", 4.6, 156.0],
        [Vector3(29,0,-3), "STPine1", 5.2, 23.0],
        [Vector3(28,0,7), "STOak4", 4.9, 290.0]
    ]:
        base_tree_nodes.append(tree(planting[0], str(planting[1]), float(planting[2]), float(planting[3])))
    _rebuild_placed_world()
    _build_placement_preview()



# Land ownership is a separate progression from the first 50 level-gated beds.
# A single 25x25 parcel contains the fixed beds, house and first pen.
func zone_for_position(pos: Vector3) -> int:
    if not is_finite(pos.x) or not is_finite(pos.z):
        return -1
    if pos.x < WORLD_MIN or pos.x >= WORLD_MAX or pos.z < WORLD_MIN or pos.z >= WORLD_MAX:
        return -1
    var col: int = floori((pos.x - WORLD_MIN) / ZONE_SIZE)
    var row: int = floori((pos.z - WORLD_MIN) / ZONE_SIZE)
    return row * ZONE_COLUMNS + col

func is_land_owned(pos: Vector3) -> bool:
    var id: int = zone_for_position(pos)
    return id >= 0 and unlocked_zones.has(id)

func zone_can_be_bought(id: int) -> bool:
    if id < 0 or id >= ZONE_COLUMNS * ZONE_COLUMNS or unlocked_zones.has(id):
        return false
    var col: int = id % ZONE_COLUMNS
    var row: int = id / ZONE_COLUMNS
    if col > 0 and unlocked_zones.has(id - 1):
        return true
    if col < ZONE_COLUMNS - 1 and unlocked_zones.has(id + 1):
        return true
    if row > 0 and unlocked_zones.has(id - ZONE_COLUMNS):
        return true
    if row < ZONE_COLUMNS - 1 and unlocked_zones.has(id + ZONE_COLUMNS):
        return true
    return false

func zone_price(id: int) -> int:
    if id < 0 or id >= ZONE_COLUMNS * ZONE_COLUMNS:
        return 0
    # The price rises gradually with farm expansion; the player earns coins
    # from harvests and livestock before unlocking the next parcel.
    return 300 + maxi(0, unlocked_zones.size() - STARTER_ZONES.size()) * 125

func _build_land_zones() -> void:
    var root: Node3D = Node3D.new()
    root.name = "LandExpansionGrid"
    add_child(root)
    for id in range(ZONE_COLUMNS * ZONE_COLUMNS):
        var col: int = id % ZONE_COLUMNS
        var row: int = id / ZONE_COLUMNS
        var x: float = WORLD_MIN + (float(col) + 0.5) * ZONE_SIZE
        var z: float = WORLD_MIN + (float(row) + 0.5) * ZONE_SIZE
        var shade: Color = Color("#577966") if (col + row) % 2 == 0 else Color("#61806b")
        var cover: MeshInstance3D = cube(root, Vector3(x,0.04,z), Vector3(ZONE_SIZE-0.22,0.06,ZONE_SIZE-0.22), shade)
        cover.name = "LockedZone_%02d" % id
        zone_covers.append(cover)
        var sign: Label3D = Label3D.new()
        sign.name = "ZonePrice_%02d" % id
        sign.font = THAI_BOLD
        sign.font_size = 70
        sign.pixel_size = 0.025
        sign.outline_size = 10
        sign.modulate = Color("#fff3d1")
        sign.rotation_degrees.x = -90
        sign.position = Vector3(x,0.20,z)
        root.add_child(sign)
        zone_signs.append(sign)
    _refresh_land_zones()

func _refresh_land_zones() -> void:
    for i in range(zone_covers.size()):
        var open: bool = unlocked_zones.has(i)
        zone_covers[i].visible = not open
        var frontier: bool = not open and zone_can_be_bought(i)
        zone_signs[i].visible = frontier
        if frontier:
            zone_signs[i].text = "ที่ดิน %d เหรียญ" % zone_price(i)

func buy_land_zone(id: int) -> bool:
    if id < 0 or id >= ZONE_COLUMNS * ZONE_COLUMNS:
        message = "ตำแหน่งอยู่นอกแมพ"
    elif unlocked_zones.has(id):
        message = "พื้นที่นี้เป็นของฟาร์มแล้ว"
    elif not zone_can_be_bought(id):
        message = "ต้องซื้อโซนที่ติดกับที่ดินของตัวเองก่อน"
    elif coins < zone_price(id):
        message = "เหรียญไม่พอซื้อที่ดิน ต้องใช้ %d เหรียญ" % zone_price(id)
    else:
        var price: int = zone_price(id)
        coins -= price
        unlocked_zones.append(id)
        _refresh_land_zones()
        message = "ปลดล็อกที่ดิน 40×40 สำเร็จ! พื้นที่ %d/100" % unlocked_zones.size()
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
        refresh_labels()
        return true
    refresh_labels()
    return false

func _request_land_purchase(pos: Vector3) -> void:
    var id: int = zone_for_position(pos)
    if id < 0:
        message = "แตะภายในแผนที่ 400×400 เท่านั้น"
    elif unlocked_zones.has(id):
        message = "ที่ดินนี้เปิดใช้งานแล้ว"
    elif not zone_can_be_bought(id):
        message = "ต้องปลดล็อกโซนที่อยู่ติดกันก่อน"
    elif coins < zone_price(id):
        message = "พื้นที่นี้ราคา %d เหรียญ (มี %d)" % [zone_price(id), coins]
    else:
        pending_zone_id = id
        land_confirm.dialog_text = "ซื้อพื้นที่ใหม่ 40×40 หน่วย ราคา %d เหรียญ?\\nเหลือเงิน %d เหรียญ" % [zone_price(id), coins]
        land_confirm.popup_centered(Vector2i(450, 205))
        return
    refresh_labels()

func _confirm_land_purchase() -> void:
    if pending_zone_id >= 0:
        buy_land_zone(pending_zone_id)
    pending_zone_id = -1

# Freely placed crop beds are separate from the original 50 level-gated beds.
# Saved world coordinates are never snapped onto the original plot grid.
func _add_extra_plot(pos: Vector3, state: Dictionary = {}) -> void:
    var root: Node3D = Node3D.new()
    root.name = "FreePlot_%d" % extra_plot_nodes.size()
    root.position = Vector3(pos.x, 0.0, pos.z)
    add_child(root)
    extra_plot_nodes.append(root)
    plot_places.append(root.position)
    var soil: MeshInstance3D = cube(root, Vector3(0,0.12,0), Vector3(1.93,0.22,1.92), SOIL)
    dirt_meshes.append(soil)
    for edge in [-1.0,1.0]:
        cube(root, Vector3(edge,0.17,0), Vector3(0.12,0.19,2.04), Color("#c8aa74"))
        cube(root, Vector3(0,0.17,edge), Vector3(2.04,0.19,0.12), Color("#c8aa74"))
    for furrow in [-0.55,0.0,0.55]:
        cube(root, Vector3(furrow,0.242,0), Vector3(0.11,0.032,1.45), Color("#926b4b"))
    var holder: Node3D = Node3D.new()
    holder.position.y = 0.28
    root.add_child(holder)
    plant_roots.append(holder)
    grow_stages.append(-1)
    plots.append(state.duplicate(true))

func _rebuild_placed_world() -> void:
    # Called on start and after confirmed save restore. Clear old scene nodes
    # before replaying placements so restored items never duplicate.
    for item in extra_plot_nodes:
        if is_instance_valid(item):
            item.queue_free()
    extra_plot_nodes.clear()
    while plot_places.size() > FARM_COLUMNS * FARM_ROWS:
        plot_places.pop_back()
        plant_roots.pop_back()
        dirt_meshes.pop_back()
        grow_stages.pop_back()
    if plots.size() > FARM_COLUMNS * FARM_ROWS:
        plots.resize(FARM_COLUMNS * FARM_ROWS)
    for entry in saved_extra_plots:
        var cell: Dictionary = entry.duplicate(true)
        var pos: Vector3 = Vector3(float(cell["x"]), 0.0, float(cell["z"]))
        cell.erase("x")
        cell.erase("z")
        _add_extra_plot(pos, cell)
    for placed in placed_tree_nodes:
        if is_instance_valid(placed):
            placed.queue_free()
    placed_tree_nodes.clear()
    for idx in range(base_tree_nodes.size()):
        base_tree_nodes[idx].visible = not removed_trees.has(idx)
    for entry in placed_trees_data:
        var pos: Vector3 = Vector3(float(entry["x"]), 0.0, float(entry["z"]))
        placed_tree_nodes.append(tree(pos, str(entry["variant"]), 4.8, float(entry["rotation"])))
    for old_decor in decor_nodes:
        if is_instance_valid(old_decor):
            old_decor.queue_free()
    decor_nodes.clear()
    for entry in placed_decor_data:
        var pos: Vector3 = Vector3(float(entry["x"]), 0.0, float(entry["z"]))
        decor_nodes.append(GARDEN_DECOR.make(self, pos, int(entry["type"]), float(entry["rotation"])))
    _gm_rebuild_props()
    for i in range(grow_stages.size()):
        grow_stages[i] = -1
    refresh_plants()

func _build_placement_preview() -> void:
    placement_preview = MeshInstance3D.new()
    placement_preview.name = "FreePlacementPreview"
    var shape: BoxMesh = BoxMesh.new()
    shape.size = Vector3(1.95, 0.05, 1.95)
    placement_preview.mesh = shape
    var material: StandardMaterial3D = StandardMaterial3D.new()
    material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
    material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
    material.albedo_color = Color(0.2, 0.85, 0.35, 0.45)
    placement_preview.material_override = material
    add_child(placement_preview)
    placement_preview.visible = false

func _can_place_on_grass(pos: Vector3, kind: String) -> bool:
    var radius: float = 1.08 if kind == "plot" else (float(DECOR_RADII[selected_decor]) if kind == "decor" else 1.60)
    if not is_finite(pos.x) or not is_finite(pos.z):
        return false
    if pos.x < WORLD_MIN + radius or pos.z < WORLD_MIN + radius or pos.x >= WORLD_MAX - radius or pos.z >= WORLD_MAX - radius:
        return false
    # A purchased object must fit wholly inside owned zones, not straddle a
    # locked parcel even when its center happens to be on player land.
    for dx in [-radius, radius]:
        for dz in [-radius, radius]:
            if not is_land_owned(Vector3(pos.x+dx, 0.0, pos.z+dz)):
                return false
    # No placement on the farm house, its paths, or current/future pig pens.
    if absf(pos.x + 8.0) < 2.35 + radius and absf(pos.z + 8.4) < 2.1 + radius:
        return false
    if absf(pos.x + 11.6) < 0.5 + radius and absf(pos.z) < 10.5 + radius:
        return false
    if absf(pos.z - 10.8) < 0.7 + radius and absf(pos.x) < 12.0 + radius:
        return false
    if absf(pos.x - 11.6) < 0.5 + radius and absf(pos.z) < 10.5 + radius:
        return false
    for pen_pos in pen_locations:
        if absf(pos.x - pen_pos.x) < 3.4 + radius and absf(pos.z - pen_pos.z) < 3.4 + radius:
            return false
    for existing in plot_places:
        if absf(pos.x - existing.x) < 1.06 + radius and absf(pos.z - existing.z) < 1.06 + radius:
            return false
    for node in base_tree_nodes:
        if node.visible and Vector2(pos.x - node.position.x, pos.z - node.position.z).length() < 1.35 + radius:
            return false
    for node in placed_tree_nodes:
        if is_instance_valid(node) and Vector2(pos.x - node.position.x, pos.z - node.position.z).length() < 1.35 + radius:
            return false
    for j in range(decor_nodes.size()):
        var decor_node: Node3D = decor_nodes[j]
        if not is_instance_valid(decor_node):
            continue
        var existing_type: int = int(placed_decor_data[j]["type"])
        var other_radius: float = float(DECOR_RADII[existing_type])
        if Vector2(pos.x - decor_node.position.x, pos.z - decor_node.position.z).length() < radius + other_radius:
            return false
    return true

func _ground_at(pixel: Vector2) -> Vector3:
    var origin: Vector3 = camera.project_ray_origin(pixel)
    var ray: Vector3 = camera.project_ray_normal(pixel)
    if absf(ray.y) < 0.001:
        return Vector3(9999.0, 0.0, 9999.0)
    var t: float = -origin.y / ray.y
    if t <= 0.0:
        return Vector3(9999.0, 0.0, 9999.0)
    var hit: Vector3 = origin + ray * t
    return Vector3(hit.x, 0.0, hit.z)

func _update_placement_preview(pixel: Vector2) -> void:
    if placement_preview == null:
        return
    placement_preview.visible = false
    if not landscaping_mode or not ["place_plot", "plant_tree", "place_decor", "buy_land"].has(tool_mode):
        return
    if shop_panel.visible or bag_panel.visible or (gm_panel != null and gm_panel.visible) or point_on_ui(pixel):
        return
    var place: Vector3 = _ground_at(pixel)
    var can_use: bool = false
    var radius: float = 1.0
    if tool_mode == "buy_land":
        var id: int = zone_for_position(place)
        if id < 0 or unlocked_zones.has(id):
            return
        var col: int = id % ZONE_COLUMNS
        var row: int = id / ZONE_COLUMNS
        place.x = WORLD_MIN + (float(col)+0.5)*ZONE_SIZE
        place.z = WORLD_MIN + (float(row)+0.5)*ZONE_SIZE
        radius = (ZONE_SIZE - 0.4) / 1.95
        can_use = zone_can_be_bought(id) and coins >= zone_price(id)
    else:
        var kind: String = "plot" if tool_mode == "place_plot" else ("decor" if tool_mode == "place_decor" else "tree")
        radius = 1.0 if kind == "plot" else (float(DECOR_RADII[selected_decor]) if kind == "decor" else 1.55)
        can_use = _can_place_on_grass(place, kind)
    placement_preview.position = place + Vector3(0,0.08,0)
    placement_preview.scale = Vector3(radius, 1.0, radius)
    var material: StandardMaterial3D = placement_preview.material_override as StandardMaterial3D
    material.albedo_color = Color(0.18, 0.84, 0.35, 0.40) if can_use else Color(0.96, 0.23, 0.17, 0.43)
    placement_preview.visible = true

func _place_new_plot(pos: Vector3) -> bool:
    if plot_kits <= 0:
        message = "ไม่มีชุดแปลงผัก ซื้อเพิ่มจากร้านค้าก่อน"
    elif extra_plot_nodes.size() >= MAX_EXTRA_PLOTS:
        message = "พื้นที่ปลูกเพิ่มถึงขีดจำกัดของเกมแล้ว"
    elif not _can_place_on_grass(pos, "plot"):
        message = "ตรงนี้วางแปลงไม่ได้ เลือกพื้นหญ้าว่างที่ไม่ทับสิ่งของ"
    else:
        _add_extra_plot(pos)
        plot_kits -= 1
        refresh_plants()
        message = "วางแปลงใหม่แล้ว! เลือกโหมดปลูกผักเพื่อใช้งาน"
        if farm_audio != null:
            farm_audio.play_effect("till")
        save_game()
        refresh_labels()
        return true
    refresh_labels()
    return false

func _plant_purchased_tree(pos: Vector3) -> bool:
    if int(tree_kits[selected_tree]) <= 0:
        message = "ต้นกล้า%sหมด ซื้อเพิ่มที่ร้านค้า" % TREE_NAMES[selected_tree]
    elif placed_tree_nodes.size() >= MAX_PLANTED_TREES:
        message = "จำนวนต้นไม้ที่ปลูกเต็มแล้ว"
    elif not _can_place_on_grass(pos, "tree"):
        message = "ตรงนี้ปลูกต้นไม้ไม่ได้ ต้องเป็นพื้นหญ้าที่ว่าง"
    else:
        var variant: String = str(TREE_VARIANTS[selected_tree])
        var yaw: float = float((placed_tree_nodes.size() * 67) % 360)
        placed_tree_nodes.append(tree(pos, variant, 4.8, yaw))
        placed_trees_data.append({
            "x": pos.x, "z": pos.z, "variant": variant, "rotation": yaw
        })
        tree_kits[selected_tree] = int(tree_kits[selected_tree]) - 1
        message = "ปลูกต้น%sแล้ว! เลือกพื้นที่ว่างเพื่อปลูกเพิ่ม" % TREE_NAMES[selected_tree]
        if farm_audio != null:
            farm_audio.play_effect("plant")
        save_game()
        refresh_labels()
        return true
    refresh_labels()
    return false


func _place_decoration(pos: Vector3) -> bool:
    if int(decor_kits[selected_decor]) <= 0:
        message = "ไม่มี%sในกระเป๋า ซื้อที่ร้านค้าก่อน" % DECOR_NAMES[selected_decor]
    elif placed_decor_data.size() >= MAX_DECORATIONS:
        message = "วางของตกแต่งครบจำนวนสูงสุดแล้ว"
    elif not _can_place_on_grass(pos, "decor"):
        message = "เลือกพื้นที่ปลดล็อกแล้วที่ว่าง ไม่ทับแปลง ต้นไม้ หรือสิ่งปลูกสร้าง"
    else:
        var facing: float = float((placed_decor_data.size()*53) % 360)
        decor_nodes.append(GARDEN_DECOR.make(self, pos, selected_decor, facing))
        placed_decor_data.append({
            "x": pos.x, "z": pos.z, "type": selected_decor, "rotation": facing
        })
        decor_kits[selected_decor] = int(decor_kits[selected_decor]) - 1
        message = "วาง%sแล้ว (เหลือ %d)" % [DECOR_NAMES[selected_decor], int(decor_kits[selected_decor])]
        if farm_audio != null:
            farm_audio.play_effect("plant")
        save_game()
        refresh_labels()
        return true
    refresh_labels()
    return false

func _chop_tree_at(pixel: Vector2) -> bool:
    var target_distance: float = 42.0
    var base_index: int = -1
    var planted_index: int = -1
    # Tree FBX scenes do not have physics colliders. Test the crown and trunk
    # in screen space so mouse/touch taps can select the visible model.
    for i in range(base_tree_nodes.size() + placed_tree_nodes.size()):
        var is_original: bool = i < base_tree_nodes.size()
        var index: int = i if is_original else i - base_tree_nodes.size()
        var node: Node3D = base_tree_nodes[index] if is_original else placed_tree_nodes[index]
        if not node.visible or not is_land_owned(node.position):
            continue
        for elevation in [1.0, 2.5, 3.8]:
            var world_pos: Vector3 = node.global_position + Vector3(0,elevation,0)
            if camera.is_position_behind(world_pos):
                continue
            var distance: float = pixel.distance_to(camera.unproject_position(world_pos))
            if distance < target_distance:
                target_distance = distance
                base_index = index if is_original else -1
                planted_index = index if not is_original else -1
    if base_index >= 0:
        base_tree_nodes[base_index].visible = false
        removed_trees.append(base_index)
    elif planted_index >= 0:
        var node: Node3D = placed_tree_nodes[planted_index]
        placed_tree_nodes.remove_at(planted_index)
        placed_trees_data.remove_at(planted_index)
        node.queue_free()
    else:
        message = "แตะที่ต้นไม้ที่ต้องการตัด"
        refresh_labels()
        return false
    wood += 1
    message = "ตัดต้นไม้สำเร็จ ได้ไม้ +1 (รวม %d)" % wood
    if farm_audio != null:
        farm_audio.play_effect("till")
    save_game()
    refresh_labels()
    return true

func pen_price() -> int:
    return PEN_BASE_PRICE + maxi(0, pens-1)*110

func rebuild_livestock() -> void:
    for old_pen in pen_nodes:
        if is_instance_valid(old_pen):
            old_pen.queue_free()
    pen_nodes.clear()
    pig_nodes.clear()
    pig_roam_positions.clear()
    for pen_idx in range(pens):
        create_pen(pen_idx)
    for pig_idx in range(pigs):
        create_pig(pig_idx)

func create_pen(index: int) -> void:
    var root: Node3D = Node3D.new()
    root.position = pen_locations[index]
    add_child(root)
    pen_nodes.append(root)
    cube(root,Vector3(0,0.02,0),Vector3(6.65,0.06,6.65),Color("#c7c18c"))
    # Decorative tidy fence with a wider gate on the near side.
    for side in [-1.0,1.0]:
        for k in range(5):
            var offset: float = -3.1+float(k)*1.55
            cube(root,Vector3(offset,0.67,side*3.15),Vector3(0.16,1.34,0.16),Color("#936e50"))
            cube(root,Vector3(side*3.15,0.67,offset),Vector3(0.16,1.34,0.16),Color("#936e50"))
        for height in [0.40,0.95]:
            cube(root,Vector3(0,height,side*3.15),Vector3(6.35,0.12,0.12),Color("#b88a5d"))
            cube(root,Vector3(side*3.15,height,0),Vector3(0.12,0.12,6.35),Color("#b88a5d"))
    cube(root,Vector3(0,0.28,-2.4),Vector3(1.55,0.53,0.7),Color("#a3744b"))
    cube(root,Vector3(0,0.56,-2.4),Vector3(1.30,0.10,0.50),Color("#79a561"))
    # Straw pile adds a visible distinction from the crop plots.
    ball(root,Vector3(2.0,0.16,2.1),Vector3(0.85,0.27,0.8),Color("#e5cb77"))

func create_pig(index: int) -> void:
    var pen_index: int = index / PEN_CAPACITY
    var slot: int = index % PEN_CAPACITY
    if pen_index >= pen_nodes.size():
        return
    var root: Node3D = Node3D.new()
    var pen_x: float = -1.05 if slot % 2 == 0 else 1.05
    var pen_z: float = -0.65 if slot < 2 else 1.3
    var origin: Vector3 = Vector3(pen_x, 0.0, pen_z)
    root.position = origin
    pen_nodes[pen_index].add_child(root)
    pig_nodes.append(root)
    pig_roam_positions.append(origin)
    var pink: Color = Color("#efa7b7") if index % 3 != 1 else Color("#e5a0ae")
    ball(root,Vector3(0,0.56,0),Vector3(1.2,0.75,1),pink)
    ball(root,Vector3(0,0.75,-0.52),Vector3(0.74,0.7,0.67),Color("#f0b0bd"))
    ball(root,Vector3(0,0.69,-0.84),Vector3(0.42,0.30,0.18),Color("#d98c9d"))
    for side in [-1.0,1.0]:
        ball(root,Vector3(side*0.2,0.91,-0.82),Vector3(0.09,0.09,0.08),Color("#474047"))
        ball(root,Vector3(side*0.30,1.13,-0.5),Vector3(0.22,0.30,0.15),Color("#ef9cae"))
        for side_z in [-0.32,0.32]:
            ball(root,Vector3(side*0.38,0.20,side_z),Vector3(0.25,0.4,0.25),pink)
    ball(root,Vector3(-0.12,0.68,-0.93),Vector3(0.065,0.065,0.04),Color("#995f72"))
    ball(root,Vector3(0.12,0.68,-0.93),Vector3(0.065,0.065,0.04),Color("#995f72"))

func animate_pigs() -> void:
    for i in range(pig_nodes.size()):
        var pig: Node3D = pig_nodes[i]
        var home: Vector3 = pig_roam_positions[i]
        var speed: float = 0.7+float(i%3)*0.12
        var phase: float = elapsed*speed+float(i)*1.3
        pig.position = home+Vector3(sin(phase)*0.26,absf(sin(phase*2.0))*0.027,cos(phase*0.8)*0.24)
        pig.rotation.y = sin(phase*0.6)*0.29

func build_farmer() -> void:
    farmer = Node3D.new()
    # Double the world avatar uniformly, including modular clothing and hair.
    # Keep source model normalization, wardrobe preview and movement unchanged.
    farmer.scale = Vector3.ONE * 2.0
    farmer.position = Vector3(-1,0,7.8)
    add_child(farmer)
    var chosen_model: Node3D = MODULAR_VISUAL.new()
    chosen_model.name = "FarmFlexModularPlayer"
    farmer.add_child(chosen_model)
    if chosen_model.initialize(avatar_gender, character_profile) and chosen_model.has_visible_avatar():
        farmer_visual = chosen_model
        chosen_model.apply_equipment(clothing_equipped)
        return
    chosen_model.queue_free()

    farmer_visual = null

func required_farm_level(index: int) -> int:
    var place: int = PLOT_UNLOCK_ORDER.find(index)
    if place < 0:
        return MAX_FARM_LEVEL
    return mini(MAX_FARM_LEVEL, 1 + int(place / PLOTS_PER_LEVEL))

func is_plot_unlocked(index: int) -> bool:
    if index < 0 or index >= plots.size():
        return false
    # Player-purchased beds never inherit any lock from the original 50.
    if index >= FARM_COLUMNS * FARM_ROWS:
        return true
    if required_farm_level(index) <= farm_level:
        return true
    # Grandfather existing planted/tilled beds from saves made before levels
    # were introduced. An unused locked bed still cannot be tilled.
    return bool(plots[index].get("tilled", false)) or plots[index].has("crop")

func unlocked_plot_count() -> int:
    var total: int = 0
    for i in range(mini(plots.size(), FARM_COLUMNS * FARM_ROWS)):
        if is_plot_unlocked(i):
            total += 1
    return total

func xp_to_next_level() -> int:
    if farm_level >= MAX_FARM_LEVEL:
        return 0
    return 75 + 55 * (farm_level - 1)

func update_plot_locks() -> void:
    for i in range(plot_locks.size()):
        plot_locks[i].visible = not is_plot_unlocked(i)

func gain_farm_xp(amount: int) -> bool:
    if amount <= 0 or farm_level >= MAX_FARM_LEVEL:
        return false
    var old_level: int = farm_level
    farm_xp += amount
    while farm_level < MAX_FARM_LEVEL and farm_xp >= xp_to_next_level():
        farm_xp -= xp_to_next_level()
        farm_level += 1
    if farm_level >= MAX_FARM_LEVEL:
        farm_xp = 0
    if farm_level != old_level:
        update_plot_locks()
    return farm_level != old_level

func stage(index: int) -> int:
    var cell: Dictionary = plots[index]
    if not cell.has("crop"):
        return 0
    if not bool(cell.get("wet",false)):
        return 1
    var id: int = clampi(int(cell["crop"]),0,CROPS.size()-1)
    var age: float = Time.get_unix_time_from_system() - float(cell.get("water_time",0))
    var frac: float = clampf(age/float(CROPS[id]["time"]),0.0,1.0)
    if frac < 0.20: return 2
    if frac < 0.50: return 3
    if frac < 0.85: return 4
    return 5

func refresh_plants() -> void:
    for i in range(plots.size()):
        var st: int = stage(i)
        if grow_stages[i] == st:
            continue
        grow_stages[i] = st
        dirt_meshes[i].material_override = make_material(WET if bool(plots[i].get("wet",false)) else SOIL)
        var root: Node3D = plant_roots[i]
        for child in root.get_children():
            root.remove_child(child)
            child.queue_free()
        if st == 0:
            continue
        var id: int = clampi(int(plots[i].get("crop",0)),0,CROPS.size()-1)
        var amount: float = 0.26 if st == 1 else (0.46 if st == 2 else (0.7 if st == 3 else 1.0))
        var leaf: Color = Color("#579f5d")
        var fruit: Color = Color(str(CROPS[id]["tint"]))
        for k in range(3):
            var x: float = (float(k)-1.0)*0.45
            stalk(root,Vector3(x,0.38*amount,0),0.7*amount,0.045,Color("#327d48"))
            ball(root,Vector3(x-0.12*amount,0.5*amount,0.0),Vector3(0.32,0.16,0.48)*amount,leaf)
            ball(root,Vector3(x+0.12*amount,0.61*amount,0.0),Vector3(0.32,0.16,0.42)*amount,leaf.lightened(0.16))
            if st >= 4:
                ball(root,Vector3(x,0.56*amount,0.02),Vector3(0.44,0.42,0.43)*amount,fruit)
        root.scale = Vector3(1,0.07,1)
        create_tween().tween_property(root,"scale",Vector3.ONE,0.4).set_trans(Tween.TRANS_BACK)

func work_on(index: int) -> void:
    if index < 0 or index >= plots.size() or work_plot >= 0 or work_time > 0:
        return
    if not is_land_owned(plot_places[index]) or not is_land_owned(plot_places[index] + Vector3(0,0,1.20)):
        message = "ต้องปลดล็อกที่ดินก่อนทำงาน"
        refresh_labels()
        return
    if not is_plot_unlocked(index):
        message = "แปลงนี้ต้องใช้ฟาร์ม Lv.%d (ปัจจุบัน Lv.%d)" % [required_farm_level(index), farm_level]
        refresh_labels()
        return
    var c: Dictionary = plots[index]
    if tool_mode == "till" and bool(c.get("tilled", false)):
        message = "พรวนดินแปลงนี้แล้ว"
        refresh_labels()
        return
    if tool_mode == "plant" and (c.has("crop") or int(seeds[selected_seed]) == 0):
        message = "แปลงเต็มหรือเมล็ดหมด"
        refresh_labels()
        return
    if tool_mode == "water" and not c.has("crop"):
        message = "ต้องปลูกผักก่อน"
        refresh_labels()
        return
    if tool_mode == "water" and bool(c.get("wet", false)):
        message = "แปลงนี้รดน้ำแล้ว รอผักเติบโต"
        refresh_labels()
        return
    if tool_mode == "harvest" and stage(index) < 5:
        message = "ผักยังไม่โตเต็มที่"
        refresh_labels()
        return
    work_plot = index
    if tool_mode == "plant" and farm_audio != null:
        farm_audio.announce("plant")
    actor_goal = plot_places[index] + Vector3(0,0,1.20)
    message = "ชาวสวนกำลังเดินไปแปลง"
    refresh_labels()

func finish_work() -> void:
    if work_plot < 0:
        return
    var i: int = work_plot
    var gained_xp: int = 0
    if tool_mode == "till":
        if not bool(plots[i].get("tilled", false)):
            gained_xp = 2
        plots[i]["tilled"] = true
        message = "พรวนดินเรียบร้อย"
    elif tool_mode == "plant":
        plots[i] = {"crop":selected_seed,"tilled":true,"wet":false,"water_time":0.0}
        seeds[selected_seed] = int(seeds[selected_seed])-1
        gained_xp = 8
        message = "ปลูกสำเร็จ กดรดน้ำแล้วแตะแปลงเดิม"
    elif tool_mode == "water":
        if not bool(plots[i].get("wet", false)):
            gained_xp = 4
        plots[i]["wet"] = true
        if float(plots[i].get("water_time",0.0)) == 0.0:
            plots[i]["water_time"] = Time.get_unix_time_from_system()
        for j in range(11):
            var p: Vector3 = plot_places[i]
            var drop: MeshInstance3D = ball(self,p+Vector3((float(j%4)-1.5)*0.33,1.5+float(j%3)*0.20,(float(j/4)-1)*0.35),
                Vector3.ONE*0.12,Color("#79cbec"))
            var tween: Tween = create_tween()
            tween.tween_property(drop,"position:y",0.22,0.45+float(j%3)*0.08)
            tween.tween_callback(drop.queue_free)
        message = "รดน้ำแล้ว ผักจะค่อย ๆ โต"
    elif tool_mode == "harvest":
        var crop_id: int = int(plots[i].get("crop",0))
        produce[crop_id] = mini(100000, int(produce[crop_id]) + 1)
        plots[i] = {"tilled":true}
        gained_xp = 25
        message = "เก็บเกี่ยวสำเร็จ นำผลผลิตไปขายที่ร้านค้า"
    if farm_audio != null:
        farm_audio.play_effect(tool_mode)
        if tool_mode == "plant":
            farm_audio.announce("water", true)
        elif tool_mode == "harvest":
            farm_audio.announce("harvest", true)
    work_plot = -1
    if gain_farm_xp(gained_xp):
        message = "ฟาร์ม Lv.%d! ปลดล็อกแปลงผักเพิ่ม 5 แปลง" % farm_level
    refresh_plants()
    refresh_labels()
    save_game()

func _focus_game_canvas() -> void:
    if OS.has_feature("web"):
        # Browser canvas must be focused before it receives keyboard events.
        JavaScriptBridge.eval("(()=>{let c=document.querySelector('canvas'); if(c){c.tabIndex=0; c.focus(); c.addEventListener('pointerdown',()=>c.focus());}})();", true)

func _keyboard_active(code: Key) -> bool:
    return bool(keyboard_held.get(code, false)) or Input.is_key_pressed(code) or Input.is_physical_key_pressed(code)

func keyboard_vector() -> Vector2:
    var x: float = float(_keyboard_active(KEY_D) or _keyboard_active(KEY_RIGHT)) - float(_keyboard_active(KEY_A) or _keyboard_active(KEY_LEFT))
    var y: float = float(_keyboard_active(KEY_S) or _keyboard_active(KEY_DOWN)) - float(_keyboard_active(KEY_W) or _keyboard_active(KEY_UP))
    return Vector2(x, y).limit_length(1.0)

func _process(delta: float) -> void:
    var previous_position: Vector3 = farmer.position
    elapsed += delta
    animate_pigs()
    prompt_timer += delta
    if prompt_timer >= 8.0:
        prompt_timer = 0.0
        _check_voice_context()
    tick += delta
    if tick >= 0.55:
        tick = 0
        refresh_plants()
    if jumping > 0.0 or jump_velocity > 0.0:
        jump_velocity -= 17.5*delta
        jumping = maxf(0.0,jumping+jump_velocity*delta)
        if jumping <= 0: jump_velocity = 0.0
    if work_plot >= 0 and work_time <= 0.0:
        var gap: Vector3 = actor_goal - farmer.position
        gap.y = 0
        if gap.length() > 0.10:
            move_actor(gap.normalized(), minf(4.3, gap.length()/maxf(delta,0.001)),delta)
            if Vector2(farmer.position.x-previous_position.x, farmer.position.z-previous_position.z).length() < 0.001:
                work_plot = -1
                message = "เดินไปแปลงไม่ได้ โปรดเดินอ้อมพื้นที่ล็อกก่อน"
                refresh_labels()
        else:
            work_time = 0.95 if tool_mode != "water" else 1.30
    elif work_time > 0.0:
        work_time -= delta
        # Tiny skinned avatars must stay on the ground during field work.
        farmer.position.y = 0.0 if (farmer_visual != null and farmer_visual.is_model_ready()) else absf(sin(elapsed*5))*0.035
        if work_time <= 0:
            finish_work()
    else:
        var input_dir: Vector2 = keyboard_vector()
        if _camera_overlay_at(Vector2.ZERO):
            # A modal popup should not let the character walk in the background.
            input_dir = Vector2.ZERO
        if stick != null and stick.visible and stick.direction.length() > 0.055:
            input_dir = stick.direction
        running = _keyboard_active(KEY_SHIFT) or run_toggle
        if input_dir.length() > 0.08:
            var side: Vector3 = camera.global_basis.x
            side.y = 0
            var front: Vector3 = -camera.global_basis.z
            front.y = 0
            var travel: Vector3 = (side.normalized()*input_dir.x-front.normalized()*input_dir.y).normalized()
            move_actor(travel,(7.5 if running else 4.25)*minf(1,input_dir.length()),delta)
        else:
            farmer.position.y = jumping
    if farmer.position.distance_to(previous_position) > 0.01:
        footstep_timer -= delta
        if footstep_timer <= 0.0 and farm_audio != null:
            farm_audio.play_effect("step")
            footstep_timer = 0.29 if running else 0.46
    else:
        footstep_timer = minf(footstep_timer, 0.15)
    # Follow the farmer immediately; smooth only orbit and zoom once per frame.
    update_camera(delta)
    # Keep the skeleton animation aligned to actual movement, not just inputs:
    # keyboard, touchscreen stick and automatic farm work share this state.
    if farmer_visual != null and farmer_visual.is_model_ready():
        var displacement: Vector2 = Vector2(
            farmer.position.x-previous_position.x,
            farmer.position.z-previous_position.z
        )
        var pose_name: String = "Idle"
        if work_time > 0.0 and tool_mode == "water":
            pose_name = "Water"
        elif work_time > 0.0 and tool_mode == "till":
            pose_name = "Dig"
        elif jumping > 0.015 or jump_velocity > 0.0:
            pose_name = "Jump"
        elif displacement.length() > 0.001:
            pose_name = "Run" if (running and work_plot < 0) else "Walk"
        if pose_name == "Idle" and farm_audio.voice.playing:
            pose_name = "Talk"
        farmer_visual.set_state(pose_name)

func move_actor(direction: Vector3, speed: float, delta: float) -> void:
    var desired: Vector3 = farmer.position + direction*speed*delta
    desired.x = clampf(desired.x, WORLD_MIN+0.6, WORLD_MAX-0.6)
    desired.z = clampf(desired.z, WORLD_MIN+0.6, WORLD_MAX-0.6)
    if land_path_owned(farmer.position, desired):
        farmer.position.x = desired.x
        farmer.position.z = desired.z
    else:
        # Slide along the purchased area's border instead of walking into
        # unowned land. Crossing the edge becomes possible after purchase.
        var slide_x: Vector3 = Vector3(desired.x, 0, farmer.position.z)
        var slide_z: Vector3 = Vector3(farmer.position.x, 0, desired.z)
        if land_path_owned(farmer.position, slide_x):
            farmer.position.x = desired.x
        if land_path_owned(farmer.position, Vector3(farmer.position.x, 0, slide_z.z)):
            farmer.position.z = desired.z
    # Walk animations animate the legs; old procedural bob makes 0.25m
    # characters visibly float above the ground.
    farmer.position.y = jumping if (farmer_visual != null and farmer_visual.is_model_ready()) else jumping+absf(sin(elapsed*12))*0.035
    farmer.rotation.y = atan2(-direction.x,-direction.z)

func land_path_owned(from: Vector3, to: Vector3) -> bool:
    var steps: int = maxi(1, ceili(from.distance_to(to)/0.25))
    for i in range(1, steps+1):
        if not is_land_owned(from.lerp(to, float(i)/steps)):
            return false
    return true

func jump() -> void:
    if work_plot >= 0 or work_time > 0 or shop_panel.visible: return
    if jumping <= 0 and jump_velocity <= 0:
        jump_velocity = 6.2
        if farm_audio != null:
            farm_audio.play_effect("jump")

func zoom_in() -> void:
    set_camera_zoom(camera_distance * 0.72)

func zoom_out() -> void:
    set_camera_zoom(camera_distance * 1.35)

func set_camera_zoom(target_distance: float) -> void:
    # Inputs set targets; the rendered camera catches up in _process.
    if not is_finite(target_distance):
        return
    camera_distance = clampf(target_distance, CAMERA_ZOOM_MIN, CAMERA_ZOOM_MAX)

func _camera_overlay_at(pos: Vector2) -> bool:
    return (shop_panel != null and shop_panel.visible
        or restore_confirm != null and restore_confirm.visible
        or land_confirm != null and land_confirm.visible
        or gm_panel != null and gm_panel.visible
        or gm_build_panel != null and gm_build_panel.visible
        or bag_panel != null and bag_panel.visible and bag_panel.get_global_rect().has_point(pos))

func _camera_action_at(pos: Vector2) -> Button:
    if _camera_overlay_at(pos):
        return null
    for button: Button in [run_button, jump_button, zoom_in_button, zoom_out_button]:
        if button != null and button.is_visible_in_tree() and not button.disabled and button.get_global_rect().has_point(pos):
            return button
    return null

func _joystick_at(pos: Vector2) -> bool:
    return stick != null and stick.is_visible_in_tree() and not _camera_overlay_at(pos) and stick.get_global_rect().has_point(pos)

func _control_touch(event: InputEventScreenTouch) -> bool:
    # Ownership is decided at touch-down, never by the finger's drag position.
    if event.pressed and not event.canceled:
        if _joystick_at(event.position):
            stick._input(event)
            return true
        var button: Button = _camera_action_at(event.position)
        if button != null:
            if not touch_button_fingers.values().has(button):
                touch_button_fingers[event.index] = button
                button.modulate = Color(0.8, 0.8, 0.8)
            return true
    elif stick != null and event.index == stick.finger_id:
        stick._input(event)
        return true
    elif touch_button_fingers.has(event.index):
        var button: Button = touch_button_fingers[event.index]
        touch_button_fingers.erase(event.index)
        button.modulate = Color.WHITE
        if not event.canceled and _camera_action_at(event.position) == button:
            button.pressed.emit()
        return true
    return false

func _control_drag(event: InputEventScreenDrag) -> bool:
    if stick != null and event.index == stick.finger_id:
        stick._input(event)
        return true
    if touch_button_fingers.has(event.index):
        var button: Button = touch_button_fingers[event.index]
        button.modulate = Color(0.8, 0.8, 0.8) if _camera_action_at(event.position) == button else Color.WHITE
        return true
    return false

func _reset_camera_input() -> void:
    camera_touches.clear()
    touch_cam = -1
    pinch_last_gap = 0.0
    pinch_was_active = false
    cam_dragged = false
    drag_camera = false
    block_touch_mouse = true
    for button: Button in touch_button_fingers.values():
        button.modulate = Color.WHITE
    touch_button_fingers.clear()
    if stick != null:
        stick.reset_input()

func _notification(what: int) -> void:
    if what == NOTIFICATION_WM_WINDOW_FOCUS_OUT or what == NOTIFICATION_APPLICATION_FOCUS_OUT or what == NOTIFICATION_APPLICATION_PAUSED:
        _reset_camera_input()
        keyboard_held.clear()

func _camera_touch_gap() -> float:
    if camera_touches.size() < 2:
        return 0.0
    var positions: Array = camera_touches.values()
    var left: Vector2 = positions[0]
    var right: Vector2 = positions[1]
    return left.distance_to(right)

func _camera_touch(event: InputEventScreenTouch) -> void:
    if event.pressed and not event.canceled:
        # Fingers on the joystick, zoom controls and other UI cannot start a
        # camera gesture; other fingers can still operate those controls.
        if point_on_ui(event.position) or camera_touches.size() >= 2:
            return
        camera_touches[event.index] = event.position
        if camera_touches.size() == 1:
            touch_cam = event.index
            touch_down = event.position
            touch_last = event.position
            cam_dragged = false
            pinch_was_active = false
        else:
            pinch_last_gap = _camera_touch_gap()
            pinch_was_active = true
            cam_dragged = true
            touch_cam = -1
    elif camera_touches.has(event.index):
        var tap_plot: bool = (not event.canceled and not pinch_was_active and not cam_dragged
            and camera_touches.size() == 1 and not point_on_ui(event.position)
            and event.position.distance_to(touch_down) <= CAMERA_TAP_SLOP)
        camera_touches.erase(event.index)
        if tap_plot:
            click_plot(event.position)
        if camera_touches.size() == 1:
            # A remaining finger can pan again, but cannot accidentally plant.
            touch_cam = int(camera_touches.keys()[0])
            touch_down = camera_touches[touch_cam]
            touch_last = touch_down
            cam_dragged = true
            pinch_last_gap = 0.0
        else:
            touch_cam = -1
            pinch_last_gap = 0.0
            if camera_touches.is_empty():
                pinch_was_active = false
                cam_dragged = false

func _camera_drag(event: InputEventScreenDrag) -> void:
    if not camera_touches.has(event.index):
        return
    camera_touches[event.index] = event.position
    if camera_touches.size() >= 2:
        var gap: float = _camera_touch_gap()
        if pinch_last_gap > CAMERA_PINCH_MIN_GAP and gap > CAMERA_PINCH_MIN_GAP:
            set_camera_zoom(camera_distance * pinch_last_gap / gap)
        pinch_last_gap = gap
        pinch_was_active = true
        cam_dragged = true
        return
    if event.index != touch_cam:
        return
    var delta_screen: Vector2 = event.position - touch_last
    touch_last = event.position
    if event.position.distance_to(touch_down) > CAMERA_TAP_SLOP:
        cam_dragged = true
    if cam_dragged:
        camera_yaw -= delta_screen.x * 0.006
        camera_pitch = clampf(camera_pitch + delta_screen.y * CAMERA_PITCH_SENSITIVITY, CAMERA_PITCH_MIN, CAMERA_PITCH_MAX)

func _input(event: InputEvent) -> void:
    if event is InputEventKey:
        var physical: Key = event.physical_keycode
        var logical: Key = event.keycode
        for code in [physical, logical]:
            if code in [KEY_W, KEY_A, KEY_S, KEY_D, KEY_UP, KEY_LEFT, KEY_DOWN, KEY_RIGHT, KEY_SHIFT]:
                if event.pressed:
                    keyboard_held[code] = true
                else:
                    keyboard_held.erase(code)
    if farm_audio != null and not farm_audio.unlocked:
        var is_first_gesture: bool = (
            (event is InputEventKey and event.pressed)
            or (event is InputEventScreenTouch and event.pressed)
            or (event is InputEventMouseButton and event.pressed)
        )
        if is_first_gesture:
            farm_audio.activate()
            refresh_sound_button()
    if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_SPACE:
        jump()
    if event is InputEventMouse and event.device == InputEvent.DEVICE_ID_EMULATION:
        # Native shop/inventory GUI still receives its emulated mouse. World,
        # joystick and action touches are handled exactly once as raw touches.
        if event is InputEventMouseButton and event.pressed:
            block_touch_mouse = not point_on_ui(event.position) or _joystick_at(event.position) or _camera_action_at(event.position) != null
        if block_touch_mouse:
            get_viewport().set_input_as_handled()
        return
    if event is InputEventMagnifyGesture:
        if camera_touches.size() < 2 and not point_on_ui(event.position) and event.factor > 0.0:
            set_camera_zoom(camera_distance / event.factor)
            get_viewport().set_input_as_handled()
        return
    if event is InputEventScreenTouch:
        if _control_touch(event):
            get_viewport().set_input_as_handled()
            return
        var owned: bool = camera_touches.has(event.index)
        _camera_touch(event)
        if owned or camera_touches.has(event.index):
            get_viewport().set_input_as_handled()
    elif event is InputEventScreenDrag:
        if _control_drag(event):
            get_viewport().set_input_as_handled()
        elif camera_touches.has(event.index):
            _camera_drag(event)
            get_viewport().set_input_as_handled()
    elif event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT and (stick.mouse_drag or event.pressed and _joystick_at(event.position)):
            stick._input(event)
            return
        if event.button_index == MOUSE_BUTTON_RIGHT:
            drag_camera = event.pressed
        elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_UP:
            set_camera_zoom(camera_distance * 0.87)
        elif event.pressed and event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
            set_camera_zoom(camera_distance * 1.15)
        elif event.pressed and event.button_index == MOUSE_BUTTON_LEFT and not point_on_ui(event.position) and camera_touches.is_empty():
            click_plot(event.position)
    elif event is InputEventMouseMotion:
        if stick.mouse_drag:
            stick._input(event)
        elif drag_camera:
            camera_yaw -= event.relative.x * 0.007
            camera_pitch = clampf(camera_pitch + event.relative.y * CAMERA_PITCH_SENSITIVITY, CAMERA_PITCH_MIN, CAMERA_PITCH_MAX)
        else:
            _update_placement_preview(event.position)

func click_plot(pixel: Vector2) -> void:
    if shop_panel.visible or (gm_panel != null and gm_panel.visible) or (gm_build_panel != null and gm_build_panel.visible) or (land_confirm != null and land_confirm.visible):
        return
    if GM_TEST_MODE and not gm_build_mode.is_empty():
        _gm_map_action(pixel)
        return
    if landscaping_mode:
        if bag_panel.visible:
            return
        if tool_mode == "place_plot":
            _place_new_plot(_ground_at(pixel))
        elif tool_mode == "plant_tree":
            _plant_purchased_tree(_ground_at(pixel))
        elif tool_mode == "chop_tree":
            _chop_tree_at(pixel)
        elif tool_mode == "place_decor":
            _place_decoration(_ground_at(pixel))
        elif tool_mode == "buy_land":
            _request_land_purchase(_ground_at(pixel))
        _update_placement_preview(pixel)
        return
    var origin: Vector3 = camera.project_ray_origin(pixel)
    var ray: Vector3 = camera.project_ray_normal(pixel)
    if absf(ray.y) < 0.001: return
    var t: float = (0.22-origin.y)/ray.y
    if t <= 0: return
    var p: Vector3 = origin+ray*t
    var best: int = -1
    var distance: float = 1.08
    for i in range(plot_places.size()):
        var d: float = Vector2(plot_places[i].x-p.x,plot_places[i].z-p.z).length()
        if d < distance:
            distance = d
            best = i
    if best >= 0: work_on(best)

func update_camera(delta: float = -1.0) -> void:
    if camera == null:
        return
    # A negative delta initializes/synchronizes the camera explicitly.
    # Runtime input never snaps; smoothing is independent of frame rate.
    var weight: float = 1.0 if delta < 0.0 else 1.0 - exp(-CAMERA_SMOOTH_SPEED * delta)
    camera_render_yaw = lerpf(camera_render_yaw, camera_yaw, weight)
    camera_render_pitch = lerpf(camera_render_pitch, camera_pitch, weight)
    camera_render_distance = lerpf(camera_render_distance, camera_distance, weight)
    # Follow on the ground plane: jump and animation bob cannot shake the view.
    camera_focus = CENTER
    if farmer != null:
        camera_focus = Vector3(farmer.position.x, 1.0, farmer.position.z)
    var orbit_basis: Basis = Basis(Vector3.UP, camera_render_yaw) * Basis(Vector3.RIGHT, camera_render_pitch)
    # Keep the existing zoom input range while retaining useful close framing.
    # At wide zoom the full farm remains visible; FOV never changes.
    var zoom_factor: float = lerpf(0.55, 1.0, smoothstep(CAMERA_ZOOM_MIN, CAMERA_ZOOM_MAX, camera_render_distance))
    var orbit_distance: float = camera_render_distance * zoom_factor
    var eye: Vector3 = camera_focus + orbit_basis.z * orbit_distance
    # Smoothly approach the floor instead of abruptly changing the orbit.
    # Above the blend band the orbit is unmodified; below it the eye stays
    # above ground while the player can still tilt all the way toward the sky.
    if eye.y < CAMERA_GROUND_CLEARANCE + CAMERA_GROUND_BLEND:
        var floor_t: float = clampf((eye.y - CAMERA_GROUND_CLEARANCE) / CAMERA_GROUND_BLEND, 0.0, 1.0)
        eye.y = CAMERA_GROUND_CLEARANCE + CAMERA_GROUND_BLEND * floor_t * floor_t * (2.0 - floor_t)
    camera.position = eye
    camera.basis = orbit_basis

func text_label(txt: String, font_size: int, color: Color = Color("#284c3a")) -> Label:
    var label: Label = Label.new()
    label.text = txt
    label.add_theme_font_override("font", THAI)
    label.add_theme_font_size_override("font_size", maxi(font_size, 16))
    label.add_theme_color_override("font_color", color)
    # Thai glyphs stay crisp against either the light inventory or dark PNG HUD.
    var light_text: bool = color.get_luminance() > 0.57
    label.add_theme_color_override("font_outline_color",
        Color(0.09, 0.15, 0.10, 0.96) if light_text else Color(0.98, 0.99, 0.94, 0.94))
    label.add_theme_constant_override("outline_size", 2 if light_text else 1)
    label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    label.autowrap_mode = TextServer.AUTOWRAP_OFF
    label.clip_text = true
    label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    return label

func btn(txt: String, callback: Callable, background: Color = Color("#417c59")) -> Button:
    var b: Button = Button.new()
    b.text = txt
    b.focus_mode = Control.FOCUS_NONE
    b.custom_minimum_size = Vector2.ZERO
    b.add_theme_font_override("font", THAI_BOLD)
    b.add_theme_font_size_override("font_size", 17)
    b.add_theme_color_override("font_color", Color("#634b39"))
    b.alignment = HORIZONTAL_ALIGNMENT_CENTER
    b.clip_text = true
    var style := _cream_style(UI_BUTTON)
    b.add_theme_stylebox_override("normal", style)
    var hover: StyleBoxTexture = style.duplicate()
    hover.modulate_color = Color(1.13, 1.13, 1.07, 1.0)
    b.add_theme_stylebox_override("hover", hover)
    var down: StyleBoxTexture = style.duplicate()
    down.modulate_color = Color("#eed8ba")
    b.add_theme_stylebox_override("pressed", down)
    var disabled: StyleBoxTexture = style.duplicate()
    disabled.modulate_color = Color(0.94, 0.93, 0.91, 0.80)
    b.add_theme_stylebox_override("disabled", disabled)
    b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
    b.add_theme_color_override("font_color", Color("#634b39"))
    b.add_theme_color_override("font_hover_color", Color("#493222"))
    b.add_theme_color_override("font_pressed_color", Color("#513526"))
    b.add_theme_color_override("font_disabled_color", Color("#a69889"))
    b.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
    b.add_theme_constant_override("outline_size", 0)
    b.add_theme_constant_override("h_separation", 6)
    b.pressed.connect(callback)
    return b

func _cream_style(texture: Texture2D) -> StyleBoxTexture:
    var style := StyleBoxTexture.new()
    style.texture = texture
    style.region_rect = Rect2(Vector2.ZERO, texture.get_size())
    for side in [SIDE_LEFT, SIDE_RIGHT, SIDE_TOP, SIDE_BOTTOM]:
        style.set_texture_margin(side, 13.0)
        style.set_content_margin(side, 6.0 if side in [SIDE_LEFT, SIDE_RIGHT] else 0.0)
    return style

func _select_cream_button(button: Button, selected: bool) -> void:
    var skin := button.get_theme_stylebox("normal") as StyleBoxTexture
    skin.texture = UI_SELECTED if selected else UI_BUTTON

func _skin_window(p: Panel) -> void:
    p.add_theme_stylebox_override("panel", _cream_style(UI_WINDOW))

# Nine-slice textures allow real independent UI art to resize without cutting corners.
func _metal_panel_skin(p: Panel, art: Texture2D, margin: float = 12.0) -> void:
    var style: StyleBoxTexture = StyleBoxTexture.new()
    style.texture = art
    style.texture_margin_left = margin
    style.texture_margin_right = margin
    style.texture_margin_top = margin
    style.texture_margin_bottom = margin
    p.add_theme_stylebox_override("panel", style)

func _metal_button_skin(b: Button, art: Texture2D = INV_EQUIPMENT) -> void:
    var normal: StyleBoxTexture = StyleBoxTexture.new()
    normal.texture = art
    normal.texture_margin_left = 9.0
    normal.texture_margin_right = 9.0
    normal.texture_margin_top = 9.0
    normal.texture_margin_bottom = 9.0
    b.add_theme_stylebox_override("normal", normal)
    b.add_theme_stylebox_override("disabled", normal)
    # Hover is matte; ONLY the clicked/selected item is highlighted.
    b.add_theme_stylebox_override("hover", normal)
    var pressed: StyleBoxTexture = normal.duplicate()
    pressed.texture = INV_SLOT_SELECTED
    b.add_theme_stylebox_override("pressed", pressed)
    b.add_theme_stylebox_override("focus", StyleBoxEmpty.new())
    b.add_theme_color_override("font_color", Color("#624d3d"))
    b.add_theme_color_override("font_hover_color", Color("#624d3d"))
    b.add_theme_color_override("font_pressed_color", Color("#59432e"))
    b.add_theme_color_override("font_disabled_color", Color("#a79c96"))
    b.add_theme_color_override("font_outline_color", Color.TRANSPARENT)
    b.add_theme_constant_override("outline_size", 0)

func _metal_right_overlay() -> void:
    if bag_right_decoration != null:
        return
    bag_right_decoration = panel(Color("#f6eeeacc"))
    _metal_panel_skin(bag_right_decoration, INV_RIGHT, 10.0)
    bag_right_decoration.mouse_filter = Control.MOUSE_FILTER_IGNORE
    bag_panel.add_child(bag_right_decoration)
    # Move the decoration BEHIND the 200 independent interactive slots.
    bag_panel.move_child(bag_right_decoration, 0)

func _skin_hud(p: Panel) -> void:
    p.add_theme_stylebox_override("panel", _cream_style(UI_HUD))

func _skin_top(p: Panel) -> void:
    p.add_theme_stylebox_override("panel", _cream_style(UI_TOP))

func _header_layer(parent: Control) -> TextureRect:
    var art: TextureRect = TextureRect.new()
    art.texture = UI_HEADER
    art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    art.stretch_mode = TextureRect.STRETCH_SCALE
    art.mouse_filter = Control.MOUSE_FILTER_IGNORE
    parent.add_child(art)
    return art

func _set_icon(button: Button, name: String) -> void:
    if button == null:
        return
    var asset: String = "res://assets/ui/farmflex_cream/icons/icon_%s.png" % name
    if ResourceLoader.exists(asset):
        button.icon = load(asset) as Texture2D
        button.icon_alignment = HORIZONTAL_ALIGNMENT_LEFT
        button.expand_icon = true
        button.add_theme_constant_override("icon_max_width", 24)
        button.set_meta("happy_icon_texture", button.icon)

# Dynamically size actual Thai glyphs to the *rendered* button width.
# Keep the original texture in metadata so icons can return after resize.
func _fit_button_caption(button: Button) -> void:
    if button == null or button.text.is_empty():
        return
    if button.name.begins_with("InventorySlot_") or button.name.begins_with("ShopSellSlot_") or button.name.begins_with("BuyWardrobe_"):
        # Keep the item's actual texture visible in compact buy/sell grids.
        return
    if button.name.begins_with("EquipmentSlot_"):
        # Real extracted PNG artwork is separate from the live button caption.
        # Never hide a one-hand glove or any equipment icon when resizing.
        var visual_icons: Dictionary = {
            "EquipmentSlot_headwear": USER_EQUIP_HAT,
            "EquipmentSlot_top": USER_EQUIP_TOP,
            "EquipmentSlot_gloves": USER_EQUIP_GLOVE,
            "EquipmentSlot_bottom": USER_EQUIP_PANTS,
            "EquipmentSlot_shoes": USER_EQUIP_SHOES, "EquipmentSlot_back": USER_EQUIP_BACK
        }
        var active_slot: String = button.name.trim_prefix("EquipmentSlot_")
        var active_item: String = str(clothing_equipped.get(active_slot, ""))
        var worn_icon: Texture2D = _real_equipment_thumbnail(active_item) if not active_item.is_empty() else null
        var fallback_icon: Texture2D = visual_icons.get(button.name, USER_EQUIP_GLOVE) as Texture2D
        button.icon = worn_icon if worn_icon != null else fallback_icon
        button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
        button.expand_icon = true
        button.add_theme_constant_override("icon_max_width", clampi(int(button.size.y)-24, 12, 35))
        button.add_theme_font_size_override("font_size", 12)
        return
    var width: float = maxf(button.size.x, button.custom_minimum_size.x)
    var height: float = maxf(button.size.y, button.custom_minimum_size.y)
    if width < 45.0 or height < 22.0:
        return
    if button.text in ["+", "−", "-"]:
        button.icon = null
        button.add_theme_font_size_override("font_size", 29)
        return
    var preferred: int = 20 if height >= 48.0 else (18 if height >= 34.0 else 16)
    var min_size: int = 11 if width < 115.0 else 13
    var original_icon: Texture2D = null
    if button.has_meta("happy_icon_texture"):
        original_icon = button.get_meta("happy_icon_texture") as Texture2D
    var icon_width: int = mini(24, maxi(16, int(height * 0.43)))
    var free_space: float = width - 16.0
    var preferred_text_width: float = 0.0
    for caption_line in button.tr(button.text).split("\n"):
        preferred_text_width = maxf(preferred_text_width, THAI_BOLD.get_string_size(
            caption_line, HORIZONTAL_ALIGNMENT_LEFT, -1.0, preferred).x)
    # Prioritize complete readable words over decoration on small controls.
    var show_icon: bool = original_icon != null and (
        preferred_text_width + float(icon_width) + 12.0 <= free_space)
    button.icon = original_icon if show_icon else null
    if show_icon:
        free_space -= float(icon_width) + 8.0
    button.add_theme_constant_override("icon_max_width", icon_width)
    var font_size: int = preferred
    while font_size > min_size:
        var longest_line_width: float = 0.0
        for caption_line in button.tr(button.text).split("\n"):
            longest_line_width = maxf(longest_line_width, THAI_BOLD.get_string_size(
                caption_line, HORIZONTAL_ALIGNMENT_LEFT, -1.0, font_size).x)
        if longest_line_width <= free_space:
            break
        font_size -= 1
    button.add_theme_font_size_override("font_size", font_size)

func _fit_title_caption(label: Label, preferred: int, minimum: int = 15) -> void:
    if label == null or label.text.is_empty() or label.size.x < 35.0:
        return
    var font: Font = label.get_theme_font("font")
    var max_width: float = label.size.x - 6.0
    var font_size: int = preferred
    while font_size > minimum:
        if font.get_string_size(label.text, HORIZONTAL_ALIGNMENT_LEFT,
            -1.0, font_size).x <= max_width:
            break
        font_size -= 1
    label.add_theme_font_size_override("font_size", font_size)

func _fit_descendant_buttons(node: Node) -> void:
    for child in node.get_children():
        if child is Button:
            _fit_button_caption(child as Button)
        _fit_descendant_buttons(child)

func _fit_all_ui_text() -> void:
    if ui == null:
        return
    _fit_descendant_buttons(ui)
    _fit_title_caption(shop_heading, 21, 15)
    _fit_title_caption(bag_heading, 23, 17)
    _fit_title_caption(gm_title, 19, 15)
    _fit_title_caption(title_label, 20, 16)
    _fit_title_caption(money_label, 17, 14)
    _fit_title_caption(shop_livestock_label, 17, 14)
    _fit_title_caption(farm_level_label, 16, 14)
    _fit_title_caption(active_seed_label, 17, 14)
    _fit_title_caption(bag_footer, 16, 14)
    _fit_title_caption(bag_save_status, 16, 14)

func panel(color: Color) -> Panel:
    # Panel (not PanelContainer) never enlarges itself to fit its children.
    var p: Panel = Panel.new()
    var style: StyleBoxFlat = StyleBoxFlat.new()
    style.bg_color = color
    style.set_corner_radius_all(18)
    style.set_content_margin_all(0)
    style.shadow_color = Color(0.07, 0.16, 0.12, 0.32)
    style.shadow_size = 10
    style.shadow_offset = Vector2(0, 5)
    p.add_theme_stylebox_override("panel", style)
    p.mouse_filter = Control.MOUSE_FILTER_IGNORE
    return p

func set_box(node: Control, x: float, y: float, w: float, h: float) -> void:
    node.set_anchors_preset(Control.PRESET_TOP_LEFT)
    node.position = Vector2(x, y)
    node.size = Vector2(w, h)

func build_ui() -> void:
    TranslationServer.set_locale(inventory_language)
    # Players asked for the on-screen controls even when using Chrome on a PC.
    # Godot Web can also report touchscreen availability inconsistently.
    # Keep the analog joystick and buttons visible on every device.
    touch_controls = true
    var layer: CanvasLayer = CanvasLayer.new()
    layer.layer = 4
    add_child(layer)

    ui = Control.new()
    ui.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    ui.mouse_filter = Control.MOUSE_FILTER_IGNORE
    layer.add_child(ui)

    # Compact information card: fixed dimensions, never stretched by labels.
    ui_top = panel(Color("#edf5e5ed"))
    _skin_top(ui_top)
    ui.add_child(ui_top)
    title_label = text_label("FarmFlex V4", 20, Color("#624b39"))
    title_label.add_theme_font_override("font", THAI_BOLD)
    ui_top.add_child(title_label)
    var coin_icon: Control = ICON.new()
    coin_icon.kind = "coin"
    ui_top.add_child(coin_icon)
    coin_icon.name = "CoinIcon"
    money_label = text_label("", 18, Color("#624b39"))
    money_label.add_theme_font_override("font", THAI_BOLD)
    ui_top.add_child(money_label)
    bag_button = btn("กระเป๋า", show_bag, Color("#426d55"))
    ui_top.add_child(bag_button)
    # The bag button now uses its own imported transparent PNG icon layer.
    shop_button = btn("ร้านค้า", show_shop, Color("#ad7c53"))
    ui_top.add_child(shop_button)
    feed_button = btn("ให้อาหาร", give_feed, Color("#b87b89"))
    ui_top.add_child(feed_button)

    # Optional sound control: one tap starts music on phones; another mutes.
    audio_button = btn("เปิดเสียง", toggle_sound, Color("#5e817c"))
    ui.add_child(audio_button)
    voice_caption = panel(Color("#2d5546eb"))
    voice_caption.visible = false
    ui.add_child(voice_caption)
    voice_caption_label = text_label("", 19, Color.WHITE)
    voice_caption_label.add_theme_font_override("font", THAI_BOLD)
    voice_caption_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    voice_caption_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    voice_caption.add_child(voice_caption_label)

    # Unobtrusive save indicator with a vector icon, not an emoji.
    save_chip = panel(Color("#edf5e7f2"))
    ui.add_child(save_chip)
    save_icon = ICON.new()
    save_icon.kind = "save"
    save_chip.add_child(save_icon)
    save_status_label = text_label("", 17, Color("#1c5b3b"))
    save_chip.add_child(save_status_label)

    # Floating toolbar: only 118px tall instead of covering the farm.
    ui_bottom = panel(Color("#edf5e5f2"))
    _skin_hud(ui_bottom)
    ui.add_child(ui_bottom)
    ui_bottom.visible = tool_menu_open
    # The small standalone PNG button is always accessible even if the
    # large tools panel is collapsed to reveal the game world.
    tool_menu_toggle_button = btn("เครื่องมือ", toggle_tool_menu, Color("#248b3d"))
    ui.add_child(tool_menu_toggle_button)
    _set_icon(tool_menu_toggle_button, "tools")
    status_label = text_label("", 16, Color("#624b39"))
    status_label.add_theme_font_override("font", THAI_BOLD)
    status_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    status_label.clip_text = false
    status_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    ui_bottom.add_child(status_label)
    farm_level_label = text_label("", 16, Color("#624b39"))
    farm_level_label.add_theme_font_override("font", THAI_BOLD)
    ui_bottom.add_child(farm_level_label)
    active_seed_label = text_label("", 17, Color("#624b39"))
    active_seed_label.add_theme_font_override("font", THAI_BOLD)
    ui_bottom.add_child(active_seed_label)
    change_seed_button = btn("เลือกเมล็ด", show_bag, Color("#6a946f"))
    ui_bottom.add_child(change_seed_button)
    landscape_shop_button = btn("เปิดร้านค้า", show_shop, Color("#987849"))
    ui_bottom.add_child(landscape_shop_button)
    landscape_button = btn("จัดสวน", toggle_landscaping, Color("#638d72"))
    ui_bottom.add_child(landscape_button)
    for pair in [["till","พรวนดิน"],["plant","ปลูกผัก"],["water","รดน้ำ"],["harvest","เก็บเกี่ยว"],
        ["place_plot","แปลง"],["plant_tree","ต้นไม้"],["chop_tree","ตัดไม้"],
        ["place_decor","ของแต่ง"],["buy_land","ซื้อที่ดิน"]]:
        var key: String = str(pair[0])
        var button: Button = btn(str(pair[1]), pick_tool.bind(key), Color("#468566") if key != "water" else Color("#4d95ac"))
        ui_bottom.add_child(button)
        action_buttons[key] = button

    # Always-visible browser joystick: mouse drag on PC or finger drag on phone.
    stick = JOYSTICK.new()
    ui.add_child(stick)
    # Game routes owned fingers and real mouse events to this control so
    # sibling _input ordering cannot steal a camera/UI finger.
    stick.set_process_input(false)
    stick.visible = true
    stick_label = text_label("เดินอิสระ", 17, Color("#23533c"))
    stick_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    stick_label.add_theme_font_override("font", THAI_BOLD)
    ui.add_child(stick_label)
    run_button = btn("วิ่ง", toggle_run, Color("#538b77"))
    ui.add_child(run_button)
    run_button.visible = true
    jump_button = btn("กระโดด", jump, Color("#ce9254"))
    ui.add_child(jump_button)
    jump_button.visible = true
    # Dedicated zoom buttons work on iPhone even if the browser does not
    # deliver two-finger gestures to the Godot canvas.
    zoom_out_button = btn("−", zoom_out, Color("#587e91"))
    zoom_out_button.add_theme_font_size_override("font_size", 28)
    zoom_out_button.tooltip_text = "ซูมออก ดูฟาร์มทั้งหมด"
    ui.add_child(zoom_out_button)
    zoom_in_button = btn("+", zoom_in, Color("#4f9682"))
    zoom_in_button.add_theme_font_size_override("font_size", 28)
    zoom_in_button.tooltip_text = "ซูมเข้า ดูตัวละครใกล้ ๆ"
    ui.add_child(zoom_in_button)

    # Shop is an explicitly sized popup; scrolling happens inside its bounds.
    shop_panel = panel(Color("#f4f8effa"))
    # Unframed flat shop surface, no decorative top border or fabric-like trim.
    var plain_shop: StyleBoxFlat = StyleBoxFlat.new()
    plain_shop.bg_color = Color("#f5f0e9")
    plain_shop.set_corner_radius_all(0)
    plain_shop.set_border_width_all(0)
    shop_panel.add_theme_stylebox_override("panel", plain_shop)
    ui.add_child(shop_panel)
    shop_panel.visible = false
    shop_header_art = _header_layer(shop_panel)
    shop_header_art.visible = false
    shop_heading = text_label("ร้านค้า", 21, Color("#624b39"))
    shop_heading.add_theme_font_override("font", THAI_BOLD)
    shop_panel.add_child(shop_heading)
    shop_close = btn("ปิด", show_shop, Color("#73817a"))
    shop_panel.add_child(shop_close)
    shop_livestock_label = text_label("", 17, Color("#fff0c2"))
    shop_panel.add_child(shop_livestock_label)
    shop_scroll = ScrollContainer.new()
    shop_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    shop_panel.add_child(shop_scroll)
    shop_grid = GridContainer.new()
    shop_grid.columns = 2
    shop_grid.add_theme_constant_override("h_separation", 7)
    shop_grid.add_theme_constant_override("v_separation", 7)
    shop_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    shop_scroll.add_child(shop_grid)
    # Tabs switch pages; only products of the current category are visible.
    for category_id in ["clothing", "seed", "tree", "decor", "other"]:
        var category_name: String = {
            "clothing": "ชุด", "seed": "เมล็ดพันธุ์", "tree": "ต้นไม้",
            "decor": "ตกแต่ง", "other": "ไอเทม"
        }[category_id]
        var category_button: Button = btn(category_name, _set_shop_category.bind(category_id))
        category_button.name = "ShopCategory_" + category_id
        shop_panel.add_child(category_button)
        shop_category_buttons[category_id] = category_button
    for slot_id in ["all", "headwear", "top", "gloves", "bottom", "shoes", "back"]:
        var slot_name: String = {
            "all": "ทั้งหมด", "headwear": "หมวก", "top": "เสื้อ",
            "gloves": "ถุงมือ", "bottom": "กางเกง", "shoes": "รองเท้า", "back": "ผ้าคลุม"
        }[slot_id]
        var slot_button: Button = btn(slot_name, _set_shop_clothing_slot.bind(slot_id))
        slot_button.name = "ShopClothingSlot_" + slot_id
        shop_panel.add_child(slot_button)
        shop_slot_buttons[slot_id] = slot_button
    shop_buy_title = text_label("ซื้อสินค้า", 18, Color("#624b39"))
    shop_buy_title.add_theme_font_override("font", THAI_BOLD)
    shop_panel.add_child(shop_buy_title)
    shop_sell_title = text_label("ขายผลผลิตแลกเหรียญ", 18, Color("#624b39"))
    shop_sell_title.add_theme_font_override("font", THAI_BOLD)
    shop_panel.add_child(shop_sell_title)
    shop_buy_information = text_label("เลือกสินค้าจากช่องด้านซ้ายเพื่อซื้อ", 14, Color("#624b39"))
    shop_buy_information.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    shop_panel.add_child(shop_buy_information)
    shop_sell_scroll = ScrollContainer.new()
    shop_sell_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    shop_sell_scroll.clip_contents = true
    shop_panel.add_child(shop_sell_scroll)
    shop_sell_grid = GridContainer.new()
    shop_sell_grid.columns = 10
    shop_sell_grid.add_theme_constant_override("h_separation", 4)
    shop_sell_grid.add_theme_constant_override("v_separation", 4)
    shop_sell_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    shop_sell_scroll.add_child(shop_sell_grid)
    for sale_slot_index in range(50):
        var sale_slot: Button = btn("", _select_shop_sale_slot.bind(sale_slot_index))
        sale_slot.name = "ShopSellSlot_%02d" % sale_slot_index
        sale_slot.custom_minimum_size = Vector2(30, 36)
        sale_slot.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        _metal_button_skin(sale_slot, USER_INV_SLOT)
        shop_sell_grid.add_child(sale_slot)
        shop_sell_cards.append(sale_slot)
        _square_shop_slot(sale_slot)
        sale_slot.custom_minimum_size = Vector2(30, 36)
        var count_chip: Label = Label.new()
        count_chip.name = "SaleStackCount"
        count_chip.mouse_filter = Control.MOUSE_FILTER_IGNORE
        count_chip.set_anchors_preset(Control.PRESET_BOTTOM_WIDE)
        count_chip.offset_top = -17
        count_chip.offset_right = -3
        count_chip.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
        count_chip.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
        count_chip.add_theme_font_override("font", THAI_BOLD)
        count_chip.add_theme_font_size_override("font_size", 12)
        count_chip.add_theme_color_override("font_color", Color("#644b37"))
        count_chip.add_theme_color_override("font_outline_color", Color("#fff5e9"))
        count_chip.add_theme_constant_override("outline_size", 3)
        sale_slot.add_child(count_chip)
        shop_sell_count_labels.append(count_chip)
    shop_sell_detail = text_label("เลือกผลผลิตทางขวาเพื่อขายแลกเหรียญ", 14, Color("#624b39"))
    shop_sell_detail.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    shop_panel.add_child(shop_sell_detail)
    shop_sell_one_button = btn("ขาย 1 ชิ้น", _request_sell_selected, Color("#ad7c53"))
    shop_panel.add_child(shop_sell_one_button)
    sell_button = btn("ขายผลผลิตทั้งหมด", _request_sell_all, Color("#ad7c53"))
    shop_panel.add_child(sell_button)
    # Earn coins from farm produce, then buy each individual gear piece.
    # These test pieces use new generated modular 3D meshes; default GLB
    # body/face/hair remain untouched.
    shop_buy_information.text = "แตะช่องสินค้าเพื่อซื้อ • เสื้อผ้าซื้อแยกชิ้น"
    for item_id in WARDROBE.available_item_ids():
        if WARDROBE.full_set(item_id) and item_id.ends_with("_bottom"):
            continue
        if item_id.begins_with("female_") and not WARDROBE.FEMALE.ITEMS.has(item_id):
            continue
        var gear_data: Dictionary = CLOTHING_CATALOG[item_id]
        var price: int = WARDROBE.shop_price(item_id)
        var wardrobe_buy: Button = btn("%s\n%d เหรียญ" % [str(gear_data["name"]), price], _request_shop_buy.bind("clothing", item_id))
        wardrobe_buy.name = "BuyWardrobe_" + item_id
        shop_wardrobe_buttons[item_id] = wardrobe_buy
        wardrobe_buy.custom_minimum_size = Vector2(145, 55)
        wardrobe_buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        wardrobe_buy.tooltip_text = "ซื้อด้วยเงินจากการทำฟาร์ม • สวมทีละชิ้นในกระเป๋า"
        shop_grid.add_child(wardrobe_buy)
        _register_shop_product(wardrobe_buy, "clothing", str(gear_data["slot"]))
    for i in range(CROPS.size()):
        var buy: Button = btn("%s\n%d เหรียญ" % [CROPS[i]["name"], CROPS[i]["price"]], _request_shop_buy.bind("seed", i))
        buy.custom_minimum_size = Vector2(145, 55)
        buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        shop_grid.add_child(buy)
        _register_shop_product(buy, "seed")
        _shop_card_picture(buy, "seed", i, "%s • %d เหรียญ" % [str(CROPS[i]["name"]), int(CROPS[i]["price"])])
    shop_plot_button = btn("ชุดแปลงปลูก\n75 เหรียญ", _request_shop_buy.bind("plot", 0), Color("#5d9d75"))
    shop_plot_button.custom_minimum_size = Vector2(145, 55)
    shop_plot_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    shop_grid.add_child(shop_plot_button)
    _register_shop_product(shop_plot_button, "other")
    _shop_card_picture(shop_plot_button, "plot", 0, "ชุดแปลงปลูก • %d เหรียญ" % PLOT_KIT_PRICE)
    for i in range(TREE_VARIANTS.size()):
        var tree_buy: Button = btn("ต้น%s\n%d เหรียญ" % [TREE_NAMES[i], TREE_PRICES[i]], _request_shop_buy.bind("tree", i), Color("#568768"))
        tree_buy.custom_minimum_size = Vector2(145, 55)
        tree_buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        shop_grid.add_child(tree_buy)
        shop_tree_buttons.append(tree_buy)
        _register_shop_product(tree_buy, "tree")
        _shop_card_picture(tree_buy, "tree", i, "%s • %d เหรียญ" % [str(TREE_NAMES[i]), int(TREE_PRICES[i])])
    for i in range(DECOR_NAMES.size()):
        var decor_buy: Button = btn("%s\n%d เหรียญ" % [DECOR_NAMES[i], DECOR_PRICES[i]], _request_shop_buy.bind("decor", i), Color("#7e9070"))
        decor_buy.custom_minimum_size = Vector2(145, 55)
        decor_buy.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        shop_grid.add_child(decor_buy)
        shop_decor_buttons.append(decor_buy)
        _register_shop_product(decor_buy, "decor")
        _shop_card_picture(decor_buy, "decor", i, "%s • %d เหรียญ" % [str(DECOR_NAMES[i]), int(DECOR_PRICES[i])])
    var ticket_for_sale: Button = btn("บัตรเปลี่ยนเพศ\n%d เหรียญ" % GENDER_CHANGE_CARD_PRICE, _request_shop_buy.bind("gender", 0), Color("#548780"))
    ticket_for_sale.name = "GenderChangeCardForSale"
    ticket_for_sale.custom_minimum_size = Vector2(145, 55)
    ticket_for_sale.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    shop_grid.add_child(ticket_for_sale)
    _register_shop_product(ticket_for_sale, "other")
    _shop_card_picture(ticket_for_sale, "gender", 0, "บัตรเปลี่ยนเพศ • %d เหรียญ" % GENDER_CHANGE_CARD_PRICE)
    # The left half uses compact item cards like an MMORPG inventory,
    # not the previous two-column list of oversized shop buttons.
    for shop_child in shop_grid.get_children():
        if shop_child is Button:
            var shop_item_card: Button = shop_child as Button
            shop_item_card.custom_minimum_size = Vector2(55, 62)
            shop_item_card.clip_text = true
            shop_item_card.add_theme_font_size_override("font_size", 11)
            _square_shop_slot(shop_item_card)
    shop_feed = btn("ซื้ออาหารหมู +5 (35 เหรียญ)", _request_shop_buy.bind("feed", 0), Color("#ad7c53"))
    shop_grid.add_child(shop_feed)
    _register_shop_product(shop_feed, "other")
    _shop_card_picture(shop_feed, "feed", 0, "อาหารหมู +5 • 35 เหรียญ")
    _square_shop_slot(shop_feed)
    shop_pen_button = btn("ขยายคอกหมู", _request_shop_buy.bind("pen", 0), Color("#7c985d"))
    shop_grid.add_child(shop_pen_button)
    _register_shop_product(shop_pen_button, "other")
    _shop_card_picture(shop_pen_button, "pen", 0, "ขยายคอกหมู")
    _square_shop_slot(shop_pen_button)
    shop_pig_button = btn("ซื้อลูกหมู", _request_shop_buy.bind("pig", 0), Color("#bb7c91"))
    shop_grid.add_child(shop_pig_button)
    _register_shop_product(shop_pig_button, "other")
    _shop_card_picture(shop_pig_button, "pig", 0, "ลูกหมู")
    _square_shop_slot(shop_pig_button)
    _refresh_shop_category()
    # Shared detail/confirmation overlay: no trading on the initial item tap.
    shop_trade_panel = panel(Color("#f6efe3f8"))
    shop_trade_panel.name = "ShopTradeConfirmation"
    shop_trade_panel.z_index = 35
    shop_trade_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    shop_trade_panel.visible = false
    shop_panel.add_child(shop_trade_panel)
    shop_trade_title = text_label("", 20, Color("#624b39"))
    shop_trade_title.add_theme_font_override("font", THAI_BOLD)
    shop_trade_panel.add_child(shop_trade_title)
    shop_trade_details = text_label("", 16, Color("#624b39"))
    shop_trade_details.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    shop_trade_panel.add_child(shop_trade_details)
    shop_trade_icon = TextureRect.new()
    shop_trade_icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    shop_trade_icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
    shop_trade_icon.mouse_filter = Control.MOUSE_FILTER_IGNORE
    shop_trade_panel.add_child(shop_trade_icon)
    shop_trade_confirm = btn("ยืนยัน", _confirm_shop_trade, Color("#64896b"))
    shop_trade_confirm.name = "ConfirmShopTrade"
    shop_trade_panel.add_child(shop_trade_confirm)
    shop_trade_cancel = btn("ยกเลิก", _cancel_shop_trade, Color("#897d70"))
    shop_trade_panel.add_child(shop_trade_cancel)
    shop_trade_quantity = SpinBox.new()
    shop_trade_quantity.name = "ShopTradeQuantity"
    shop_trade_quantity.min_value = 1
    shop_trade_quantity.max_value = 9999
    shop_trade_quantity.step = 1
    shop_trade_quantity.rounded = true
    shop_trade_quantity.value = 1
    shop_trade_quantity.allow_greater = false
    shop_trade_quantity.allow_lesser = false
    shop_trade_quantity.value_changed.connect(_shop_trade_quantity_changed)
    shop_trade_panel.add_child(shop_trade_quantity)
    shop_trade_quantity_label = text_label("จำนวน", 15, Color("#624b39"))
    shop_trade_panel.add_child(shop_trade_quantity_label)

    # Dedicated seed inventory in the left-side area shown in the reference.
    # The panel is a fixed-size Panel, not a PanelContainer; it cannot grow.
    bag_panel = panel(Color("#f5e9e3f3"))
    _metal_panel_skin(bag_panel, INV_FRAME, 8.0)
    ui.add_child(bag_panel)
    _metal_right_overlay()
    bag_panel.visible = false
    bag_metal_edge_overlay = TextureRect.new()
    bag_metal_edge_overlay.name = "StandalonePearlWindowLayer"
    bag_metal_edge_overlay.texture = USER_INV_BORDER
    bag_metal_edge_overlay.visible = false # the background already contains its own minimal outline
    bag_metal_edge_overlay.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    bag_metal_edge_overlay.stretch_mode = TextureRect.STRETCH_SCALE
    bag_metal_edge_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
    bag_panel.add_child(bag_metal_edge_overlay)
    bag_panel.move_child(bag_metal_edge_overlay, 1)
    # Old farm-wood header must not cover the metallic frame.
    bag_header_art = _header_layer(bag_panel)
    bag_header_art.visible = false
    bag_title_decoration = TextureRect.new()
    bag_title_decoration.texture = USER_INV_TITLE
    bag_title_decoration.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    bag_title_decoration.stretch_mode = TextureRect.STRETCH_SCALE
    bag_title_decoration.mouse_filter = Control.MOUSE_FILTER_IGNORE
    bag_panel.add_child(bag_title_decoration)
    bag_header = ColorRect.new()
    bag_header.color = Color.TRANSPARENT
    bag_header.mouse_filter = Control.MOUSE_FILTER_IGNORE
    bag_panel.add_child(bag_header)
    bag_heading = text_label(INV_TEXT.label("bag_title", inventory_language), 23, Color("#624b39"))
    bag_heading.add_theme_font_override("font", THAI_BOLD)
    bag_panel.add_child(bag_heading)
    bag_close = btn("", show_bag, Color("#cf4765"))
    bag_close.add_theme_stylebox_override("normal", _cream_style(UI_ZOOM))
    bag_panel.add_child(bag_close)
    bag_language_button = btn("TH / EN", toggle_inventory_language, Color("#426e92"))
    bag_language_button.name = "InventoryLanguageToggle"
    bag_panel.add_child(bag_language_button)
    # No extra wardrobe tab: MMO split screen always shows the player on
    # the left and all 200 item slots on the right.
    bag_summary = text_label("", 17, Color("#624b39"))
    bag_panel.add_child(bag_summary)
    bag_scroll = ScrollContainer.new()
    bag_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    bag_scroll.clip_contents = true
    bag_panel.add_child(bag_scroll)
    bag_grid = GridContainer.new()
    bag_grid.columns = 10
    bag_grid.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    bag_grid.add_theme_constant_override("h_separation", 4)
    bag_grid.add_theme_constant_override("v_separation", 4)
    bag_scroll.add_child(bag_grid)
    for slot_index in range(INVENTORY_CAPACITY):
        var slot: Button = btn("", inventory_slot_pressed.bind(slot_index), Color("#34463c"))
        slot.name = "InventorySlot_%03d" % slot_index
        slot.custom_minimum_size = Vector2(30, 36)
        slot.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        slot.add_theme_font_size_override("font_size", 11)
        slot.clip_text = true
        _metal_button_skin(slot, USER_INV_SLOT)
        bag_grid.add_child(slot)
        inventory_slots.append(slot)
    bag_footer = text_label("แตะซองเมล็ดเพื่อเลือกไปปลูก", 16, Color("#624b39"))
    bag_panel.add_child(bag_footer)
    bag_save_status = text_label("เซฟเก็บอยู่ในเบราว์เซอร์เครื่องนี้", 16, Color("#765a46"))
    bag_panel.add_child(bag_save_status)
    bag_export_button = btn("ดาวน์โหลดเซฟ", export_save_backup, Color("#397e62"))
    bag_panel.add_child(bag_export_button)
    bag_import_button = btn("นำเข้าเซฟ", request_import_backup, Color("#ab8054"))
    bag_panel.add_child(bag_import_button)

    # Optional GM testing controls are disabled entirely before release.
    gm_button = btn("GM TEST", toggle_gm_panel, Color("#98624a"))
    gm_button.visible = GM_TEST_MODE
    ui.add_child(gm_button)
    gm_panel = panel(Color("#eff4e9f9"))
    _skin_window(gm_panel)
    gm_panel.visible = false
    ui.add_child(gm_panel)
    gm_header_art = _header_layer(gm_panel)
    gm_title = text_label("GM ทดสอบ FarmFlex", 19, Color("#fff2c6"))
    gm_title.add_theme_font_override("font", THAI_BOLD)
    gm_panel.add_child(gm_title)
    var gm_close: Button = btn("ปิด", toggle_gm_panel, Color("#7c8880"))
    gm_close.name = "GMClose"
    gm_panel.add_child(gm_close)
    gm_build_open_button = btn("ปลูกสร้าง • FBX", toggle_gm_construction, Color("#89745c"))
    gm_build_open_button.name = "GMConstruction"
    gm_panel.add_child(gm_build_open_button)
    var test_outfit := btn("ลองชุดถัดไป", gm_cycle_outfit, Color("#627566"))
    test_outfit.name = "GMOutfit"
    gm_panel.add_child(test_outfit)
    var grant := btn("รับ Black_Red + Pink", gm_grant_female_gear, Color("#627566"))
    grant.name = "GMFemaleGear"
    gm_panel.add_child(grant)
    # Asset chooser is separate from the small existing GM currency panel.
    gm_build_panel = panel(Color("#f4efe9"))
    gm_build_panel.name = "GMConstructionPanel"
    gm_build_panel.visible = false
    gm_build_panel.z_index = 32
    ui.add_child(gm_build_panel)
    gm_build_title = text_label("GM • ปลูกสร้าง", 20, Color("#624b39"))
    gm_build_title.add_theme_font_override("font", THAI_BOLD)
    gm_build_panel.add_child(gm_build_title)
    gm_build_close_button = btn("ปิด", toggle_gm_construction)
    gm_build_panel.add_child(gm_build_close_button)
    gm_build_description = text_label("เลือกหมวดและโมเดล → แตะพื้นเพื่อวาง", 15, Color("#624b39"))
    gm_build_description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    gm_build_panel.add_child(gm_build_description)
    for group_id in ["trees", "bushes", "flowers", "rocks", "paths"]:
        var group_tab: Button = btn(str(GM_PROPS.GROUP_LABELS[group_id]), _gm_select_category.bind(group_id))
        group_tab.name = "GMCategory_" + group_id
        gm_build_panel.add_child(group_tab)
        gm_build_category_buttons[group_id] = group_tab
    gm_build_scroll = ScrollContainer.new()
    gm_build_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    gm_build_panel.add_child(gm_build_scroll)
    gm_build_grid = GridContainer.new()
    gm_build_grid.columns = 3
    gm_build_grid.add_theme_constant_override("h_separation", 5)
    gm_build_grid.add_theme_constant_override("v_separation", 5)
    gm_build_scroll.add_child(gm_build_grid)
    for group_id in ["trees", "bushes", "flowers", "rocks", "paths"]:
        for basename in GM_PROPS.GROUPS[group_id]:
            var asset_name: String = str(basename)
            var model_btn: Button = btn(asset_name.replace("_", " "), _gm_select_asset.bind(asset_name))
            model_btn.name = "GMProp_" + asset_name
            model_btn.custom_minimum_size = Vector2(90, 43)
            model_btn.tooltip_text = asset_name + ".fbx"
            gm_build_grid.add_child(model_btn)
            gm_build_item_buttons[asset_name] = model_btn
    for mode in ["place", "move", "rotate", "delete", "stop"]:
        var label_text: String = {
            "place": "วาง", "move": "ย้าย", "rotate": "หมุน +15°",
            "delete": "ลบ", "stop": "หยุดแก้ไข"
        }[mode]
        var action_btn: Button = btn(label_text, _gm_set_build_mode.bind(mode))
        action_btn.name = "GMBuild_" + mode
        gm_build_panel.add_child(action_btn)
        gm_build_mode_buttons[mode] = action_btn
    gm_build_scale = SpinBox.new()
    gm_build_scale.min_value = 0.1
    gm_build_scale.max_value = 10.0
    gm_build_scale.step = 0.1
    gm_build_scale.value = 1.0
    gm_build_scale.tooltip_text = "ขนาดโมเดล (Scale) 0.1 ถึง 10"
    gm_build_scale.prefix = "ขนาด "
    gm_build_scale.value_changed.connect(_gm_scale_changed)
    gm_build_panel.add_child(gm_build_scale)
    gm_build_rotate = SpinBox.new()
    gm_build_rotate.min_value = -360.0
    gm_build_rotate.max_value = 360.0
    gm_build_rotate.step = 15.0
    gm_build_rotate.tooltip_text = "ทิศทางวางโมเดล (องศา)"
    gm_build_rotate.suffix = "°"
    gm_build_rotate.value_changed.connect(_gm_rotation_changed)
    gm_build_panel.add_child(gm_build_rotate)
    _gm_select_category("trees")
    for entry in [[1000, "+1,000 เหรียญ"],[10000, "+10,000 เหรียญ"],[100000, "+100,000 เหรียญ"]]:
        var amount: int = int(entry[0])
        var add_coins: Button = btn(str(entry[1]), gm_grant_coins.bind(amount), Color("#4f9b70"))
        add_coins.name = "Add%d" % amount
        gm_panel.add_child(add_coins)

    land_confirm = ConfirmationDialog.new()
    land_confirm.title = "ยืนยันซื้อที่ดิน"
    land_confirm.dialog_text = "ซื้อโซนขนาด 40×40 ด้วยเหรียญในเกม"
    land_confirm.ok_button_text = "ซื้อพื้นที่"
    land_confirm.cancel_button_text = "ยกเลิก"
    land_confirm.confirmed.connect(_confirm_land_purchase)
    ui.add_child(land_confirm)

    restore_confirm = ConfirmationDialog.new()
    restore_confirm.title = "ยืนยันนำเข้าเซฟ"
    restore_confirm.dialog_text = "ข้อมูลปัจจุบันในเบราว์เซอร์จะถูกแทนที่"
    restore_confirm.ok_button_text = "นำเข้าเซฟ"
    restore_confirm.cancel_button_text = "ยกเลิก"
    restore_confirm.confirmed.connect(_confirm_import_backup)
    ui.add_child(restore_confirm)
    shop_panel.visibility_changed.connect(_reset_camera_input)
    bag_panel.visibility_changed.connect(_reset_camera_input)
    restore_confirm.visibility_changed.connect(_reset_camera_input)
    land_confirm.visibility_changed.connect(_reset_camera_input)
    gm_panel.visibility_changed.connect(_reset_camera_input)
    gm_build_panel.visibility_changed.connect(_reset_camera_input)
    gm_coin_input = SpinBox.new()
    gm_coin_input.max_value = 1000000000
    gm_coin_input.step = 1
    gm_coin_input.value = 1000
    gm_panel.add_child(gm_coin_input)
    gm_level_input = SpinBox.new()
    gm_level_input.min_value = 1
    gm_level_input.max_value = MAX_FARM_LEVEL
    gm_level_input.step = 1
    gm_panel.add_child(gm_level_input)
    var set_money: Button = btn("ตั้งเงิน", gm_set_money)
    set_money.name = "GMSetMoney"
    gm_panel.add_child(set_money)
    var gm_level: Button = btn("ตั้งเลเวล", gm_set_exact_level)
    gm_level.name = "GMLevel"
    gm_panel.add_child(gm_level)
    var gm_max: Button = btn("Lv. MAX", gm_set_level.bind(10))
    gm_max.name = "GMMax"
    gm_panel.add_child(gm_max)
    var gm_male: Button = btn("ตัวละครชาย", gm_change_gender.bind("male"))
    gm_male.name = "GMMale"
    gm_panel.add_child(gm_male)
    var gm_female: Button = btn("ตัวละครหญิง", gm_change_gender.bind("female"))
    gm_female.name = "GMFemale"
    gm_panel.add_child(gm_female)

    # Above the HUD, shop and bag. All equipment is changed inside this window.
    character_panel = panel(Color("#f5ebe1cc"))
    _metal_panel_skin(character_panel, INV_RIGHT, 0.0)
    bag_panel.add_child(character_panel)
    character_panel.name = "CharacterWardrobe"
    character_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    character_panel.visible = false
    bag_character_backdrop = TextureRect.new()
    bag_character_backdrop.name = "StandalonePearlCharacterBackdrop"
    bag_character_backdrop.texture = USER_INV_PREVIEW
    bag_character_backdrop.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    bag_character_backdrop.stretch_mode = TextureRect.STRETCH_SCALE
    bag_character_backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
    character_panel.add_child(bag_character_backdrop)
    bag_stats_backdrop = TextureRect.new()
    bag_stats_backdrop.name = "StandalonePearlStatsBackdrop"
    bag_stats_backdrop.texture = USER_INV_STATS
    bag_stats_backdrop.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    bag_stats_backdrop.stretch_mode = TextureRect.STRETCH_SCALE
    bag_stats_backdrop.mouse_filter = Control.MOUSE_FILTER_IGNORE
    character_panel.add_child(bag_stats_backdrop)
    character_title = text_label(INV_TEXT.label("character_info", inventory_language), 18, Color("#654f40"))
    character_title.add_theme_font_override("font", THAI_BOLD)
    character_panel.add_child(character_title)
    # The original male/female Codex GLB is previewed inside the backpack.
    character_preview_frame = SubViewportContainer.new()
    character_preview_frame.name = "CharacterModelPreview"
    character_preview_frame.stretch = true
    character_preview_frame.mouse_filter = Control.MOUSE_FILTER_STOP
    character_preview_frame.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    character_preview_frame.gui_input.connect(_on_character_preview_input)
    character_panel.add_child(character_preview_frame)
    character_preview_viewport = SubViewport.new()
    character_preview_viewport.name = "CharacterViewport3D"
    character_preview_viewport.size = Vector2i(280, 340)
    character_preview_viewport.transparent_bg = true
    character_preview_viewport.own_world_3d = true
    character_preview_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
    character_preview_frame.add_child(character_preview_viewport)
    var preview_camera: Camera3D = Camera3D.new()
    preview_camera.position = Vector3(0.0, 0.62, 2.15)
    preview_camera.fov = 34.0
    character_preview_viewport.add_child(preview_camera)
    preview_camera.look_at(Vector3(0.0, 0.46, 0.0))
    preview_camera.current = true
    var preview_light: DirectionalLight3D = DirectionalLight3D.new()
    preview_light.rotation_degrees = Vector3(-38.0, -25.0, 0.0)
    preview_light.light_energy = 1.8
    character_preview_viewport.add_child(preview_light)
    character_gender_label = text_label("", 17, Color("#654f40"))
    character_panel.add_child(character_gender_label)
    # MMORPG equipment slots: clicking shows current item info, never a set picker.
    for slot_name in CLOTHING_SLOTS:
        var slot_button: Button = btn("", on_equipment_slot_pressed.bind(slot_name), Color("#638779"))
        slot_button.name = "EquipmentSlot_" + slot_name
        slot_button.clip_text = true
        slot_button.add_theme_font_size_override("font_size", 11)
        _metal_button_skin(slot_button, USER_INV_SLOT)
        character_panel.add_child(slot_button)
        character_equipment_buttons[slot_name] = slot_button
    character_info_label = text_label("", 15, Color("#655143"))
    character_info_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    character_panel.add_child(character_info_label)
    gender_item_button = btn("", request_gender_change, Color("#487f72"))
    character_panel.add_child(gender_item_button)
    character_scroll = ScrollContainer.new()
    character_scroll.horizontal_scroll_mode = ScrollContainer.SCROLL_MODE_DISABLED
    character_scroll.clip_contents = true
    character_panel.add_child(character_scroll)
    character_slot_list = VBoxContainer.new()
    character_slot_list.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    character_slot_list.add_theme_constant_override("separation", 8)
    character_scroll.add_child(character_slot_list)
    gender_change_confirmation = ConfirmationDialog.new()
    gender_change_confirmation.title = "ยืนยันใช้บัตรเปลี่ยนเพศ"
    gender_change_confirmation.dialog_text = "ใช้บัตรเปลี่ยนเพศ 1 ใบหรือไม่?"
    gender_change_confirmation.confirmed.connect(consume_gender_change_ticket)
    ui.add_child(gender_change_confirmation)
    # The item details open ONLY when an item in the right-hand bag is tapped.
    # Labels and icon remain separate from the existing pearl UI backgrounds.
    inventory_detail_panel = panel(Color("#f6efe3f5"))
    inventory_detail_panel.name = "InventoryItemDetails"
    inventory_detail_panel.z_index = 30
    inventory_detail_panel.mouse_filter = Control.MOUSE_FILTER_STOP
    inventory_detail_panel.visible = false
    bag_panel.add_child(inventory_detail_panel)
    inventory_detail_name = text_label("", 17, Color("#604934"))
    inventory_detail_name.add_theme_font_override("font", THAI_BOLD)
    inventory_detail_panel.add_child(inventory_detail_name)
    inventory_detail_description = text_label("", 15, Color("#604934"))
    inventory_detail_description.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    inventory_detail_panel.add_child(inventory_detail_description)
    inventory_equip_button = btn("สวมใส่", _equip_selected_inventory_item)
    inventory_equip_button.name = "InventoryEquipAction"
    inventory_detail_panel.add_child(inventory_equip_button)
    inventory_detail_close = btn("ปิด", _close_inventory_item_details)
    inventory_detail_panel.add_child(inventory_detail_close)

    # PNG glyphs stay separate from PNG button bases and live labels.
    for entry in [
        [shop_button, "shop"], [bag_button, "bag"], [landscape_button, "tools"],
        [landscape_shop_button, "shop"], [change_seed_button, "farm"],
        [gm_button, "gm"], [feed_button, "feed"], [run_button, "run"],
        [jump_button, "jump"], [audio_button, "sound"],
        [shop_plot_button, "plot"], [shop_feed, "farm"], [shop_pen_button, "farm"],
        [shop_pig_button, "farm"], [bag_close, "close"], [shop_close, "close"],
        [bag_export_button, "bag"], [bag_import_button, "bag"]
    ]:
        _set_icon(entry[0] as Button, str(entry[1]))
    bag_close.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
    bag_close.tooltip_text = "ปิด"
    for key in action_buttons.keys():
        var art_name: String = {
            "till":"tools", "plant":"plant", "water":"water", "harvest":"harvest",
            "place_plot":"plot", "plant_tree":"tree", "chop_tree":"axe",
            "place_decor":"decorate", "buy_land":"land"
        }.get(str(key), "farm")
        _set_icon(action_buttons[key] as Button, art_name)
    for button in shop_tree_buttons:
        _set_icon(button, "tree")
    for button in shop_decor_buttons:
        _set_icon(button, "decorate")

    update_sizes()
    pick_tool("plant")
    refresh_sound_button()

func update_sizes() -> void:
    if ui_top == null:
        return
    # Rotation/resizing changes viewport coordinates: cancel old gestures.
    _reset_camera_input()
    var view: Vector2 = get_viewport().get_visible_rect().size
    var w: float = view.x
    var h: float = view.y
    var narrow: bool = w < 960.0
    var header_width: float = minf(w-16.0, 930.0)
    var header_height: float = 94.0 if narrow else 56.0
    set_box(ui_top, 8.0, 8.0, header_width, header_height)

    if narrow:
        set_box(title_label, 12, 5, 118, 30)
        set_box(ui_top.get_node("CoinIcon"), 132, 8, 24, 24)
        set_box(money_label, 158, 7, maxf(80.0, header_width-169.0), 27)
        var button_w: float = (header_width-32.0)/3.0
        set_box(bag_button, 9, 44, button_w, 39)
        set_box(shop_button, 16+button_w, 44, button_w, 39)
        set_box(feed_button, 23+2.0*button_w, 44, button_w, 39)
    else:
        set_box(title_label, 12, 12, 115, 30)
        set_box(ui_top.get_node("CoinIcon"), 131, 15, 24, 24)
        set_box(money_label, 158, 13, 348, 30)
        set_box(bag_button, 517, 8, 115, 43)
        set_box(shop_button, 640, 8, 113, 43)
        set_box(feed_button, 761, 8, 150, 43)

    # Small tool tray keeps the working 3D farm visible.
    var toolbar_width: float = minf(650.0, maxf(300.0, w-20.0))
    var short_landscape: bool = w >= 700.0 and h < 500.0
    var toolbar_height: float = 180.0 if short_landscape else 198.0
    var toolbar_y: float = h-toolbar_height-10.0
    if touch_controls:
        # In landscape, reserve both side rails for joystick and buttons.
        # For short phone landscape keep the screen center free for pinch.
        if w >= 700.0:
            toolbar_width = minf(570.0, w-340.0)
        else:
            toolbar_width = w-18.0
            toolbar_y = h-365.0
    var toolbar_x: float = (w-toolbar_width)*0.5
    set_box(ui_bottom, toolbar_x, toolbar_y, toolbar_width, toolbar_height)
    ui_bottom.visible = tool_menu_open
    # Folded: bottom center. Open: upper-right INSIDE the tool panel so
    # it does not steal the middle of the screen from pinch/drag camera input.
    var toggle_width: float = 144.0
    var toggle_height: float = 37.0
    var toggle_x: float = toolbar_x+toolbar_width-toggle_width-12.0 if tool_menu_open else (w-toggle_width)*0.5
    var toggle_y: float = toolbar_y+6.0 if tool_menu_open else h-toggle_height-9.0
    set_box(tool_menu_toggle_button, toggle_x, toggle_y, toggle_width, toggle_height)
    set_box(status_label, 15, 7, toolbar_width-167.0, 30.0 if short_landscape else 42.0)
    set_box(farm_level_label, 15, 36.0 if short_landscape else 51.0, toolbar_width-164.0, 27.0)
    set_box(landscape_button, toolbar_width-147.0, 33.0 if short_landscape else 48.0, 131.0, 34.0)
    set_box(active_seed_label, 15, 63.0 if short_landscape else 80.0, toolbar_width-170.0, 30.0)
    set_box(change_seed_button, toolbar_width-150.0, 63.0 if short_landscape else 80.0, 134.0, 34.0)
    set_box(landscape_shop_button, toolbar_width-150.0, 63.0 if short_landscape else 80.0, 134.0, 34.0)
    var gap: float = 6.0
    var tool_button_w: float = (toolbar_width-24.0-3.0*gap)*0.25
    var keys: Array[String] = ["till", "plant", "water", "harvest"]
    for i in range(4):
        set_box(action_buttons[keys[i]], 12.0+float(i)*(tool_button_w+gap),
            110.0 if short_landscape else 129.0, tool_button_w, 50.0)
    var garden_keys: Array[String] = ["place_plot", "plant_tree", "chop_tree", "place_decor", "buy_land"]
    # Two generous rows prevent Thai labels from being squeezed into five
    # narrow buttons when decorating on a mobile or a desktop.
    var landscape_w: float = (toolbar_width-24.0-2.0*gap)/3.0
    for i in range(garden_keys.size()):
        var garden_button: Button = action_buttons[garden_keys[i]]
        var col: int = i if i < 3 else i-3
        var row: int = 0 if i < 3 else 1
        var offset: float = 0.0 if row == 0 else (landscape_w+gap)*0.5
        set_box(garden_button, 12.0+offset+float(col)*(landscape_w+gap),
            (94.0 if short_landscape else 115.0)+float(row)*37.0, landscape_w, 34.0)

    set_box(stick, 18, h-158, 144, 144)
    set_box(stick_label, 26, h-184, 128, 27)
    set_box(run_button, w-139, h-151, 123, 62)
    set_box(jump_button, w-139, h-82, 123, 64)
    # Keep zoom entirely above the Run/Jump rail, with room for fonts.
    var zoom_buttons_y: float = h-264.0 if w >= 700.0 else h-408.0
    set_box(zoom_out_button, w-142, zoom_buttons_y, 62, 52)
    set_box(zoom_in_button, w-73, zoom_buttons_y, 62, 52)
    # A wide pill image compressed into a 62px zoom button turns into a
    # thin line. Use the independent square PNG for these two controls.
    for zoom_button in [zoom_out_button, zoom_in_button]:
        var square := _cream_style(UI_ZOOM)
        zoom_button.add_theme_stylebox_override("normal", square)
        var square_hover: StyleBoxTexture = square.duplicate()
        square_hover.modulate_color = Color(1.18, 1.18, 1.10)
        zoom_button.add_theme_stylebox_override("hover", square_hover)
        var square_down: StyleBoxTexture = square.duplicate()
        square_down.modulate_color = Color("#ead5bb")
        zoom_button.add_theme_stylebox_override("pressed", square_down)
    stick.queue_redraw()

    # Shop is a real 50/50 split like the MMORPG inventory:
    # LEFT = items for purchase, RIGHT = sellable items carried by the player.
    var shop_w: float = minf(w-18.0, 1040.0)
    var shop_h: float = minf(h-18.0, 660.0)
    var shop_half: float = (shop_w-28.0)*0.5
    var shop_left_x: float = 10.0
    var shop_right_x: float = 18.0+shop_half
    var shop_body_top: float = 156.0
    var shop_body_h: float = maxf(58.0, shop_h-290.0)
    set_box(shop_panel, (w-shop_w)*0.5, (h-shop_h)*0.5, shop_w, shop_h)
    shop_header_art.visible = false
    set_box(shop_heading, 13, 9, shop_w-108, 31)
    set_box(shop_close, shop_w-85, 8, 73, 37)
    set_box(shop_livestock_label, 13, 39, shop_w-26, 21)
    var category_keys: Array[String] = ["clothing", "seed", "tree", "decor", "other"]
    var category_width: float = (shop_half-8.0)/5.0
    for j in range(category_keys.size()):
        set_box(shop_category_buttons[category_keys[j]], shop_left_x+float(j)*category_width, 65.0, category_width-3.0, 31.0)
    var slot_keys: Array[String] = ["all", "headwear", "top", "gloves", "bottom", "shoes", "back"]
    var slot_width: float = (shop_half-8.0)/7.0
    for j in range(slot_keys.size()):
        set_box(shop_slot_buttons[slot_keys[j]], shop_left_x+float(j)*slot_width, 100.0, slot_width-3.0, 29.0)
    set_box(shop_buy_title, shop_left_x+3.0, 130.0, shop_half-6.0, 25.0)
    set_box(shop_sell_title, shop_right_x+3.0, 130.0, shop_half-6.0, 25.0)
    set_box(shop_scroll, shop_left_x, shop_body_top, shop_half, shop_body_h)
    set_box(shop_sell_scroll, shop_right_x, shop_body_top, shop_half, shop_body_h)
    var shop_grid_cols: int = 5 if shop_half >= 345.0 else (4 if shop_half >= 255.0 else 3)
    shop_grid.columns = shop_grid_cols
    var slot_side: float = maxf(42.0, (shop_half-16.0-float(shop_grid_cols-1)*4.0)/float(shop_grid_cols))
    for child in shop_grid.get_children():
        if child is Button:
            child.custom_minimum_size = Vector2(slot_side, slot_side)
    # Exactly the same responsive columns and 30×36 minimum cell size as
    # bag_grid. Do not stretch sale items into the five oversized shop cells.
    shop_sell_grid.columns = 10 if shop_half >= 390.0 else (8 if shop_half >= 315.0 else (6 if shop_half >= 260.0 else 4))
    for child in shop_sell_cards:
        child.custom_minimum_size = Vector2(30, 36)
    set_box(shop_buy_information, shop_left_x+2.0, shop_h-126.0, shop_half-4.0, 36.0)
    set_box(shop_sell_detail, shop_right_x+2.0, shop_h-126.0, shop_half-4.0, 36.0)
    set_box(sell_button, shop_right_x+2.0, shop_h-81.0, shop_half-4.0, 31.0)
    set_box(shop_sell_one_button, shop_right_x+2.0, shop_h-45.0, shop_half-4.0, 33.0)
    var trade_w: float = minf(390.0, shop_w-24.0)
    var trade_h: float = minf(290.0, shop_h-24.0)
    set_box(shop_trade_panel, (shop_w-trade_w)*0.5, (shop_h-trade_h)*0.5, trade_w, trade_h)
    set_box(shop_trade_title, 14, 12, trade_w-28.0, 30)
    set_box(shop_trade_icon, 15, 53, 76, 76)
    set_box(shop_trade_details, 101, 42, trade_w-115.0, trade_h-111.0)
    set_box(shop_trade_quantity_label, 15, trade_h-130.0, 90, 23)
    set_box(shop_trade_quantity, 15, trade_h-105.0, 90, 37)
    var trade_button_w: float = (trade_w-42.0)*0.5
    set_box(shop_trade_confirm, 14, trade_h-57.0, trade_button_w, 42)
    set_box(shop_trade_cancel, 28+trade_button_w, trade_h-57.0, trade_button_w, 42)

    # On narrow screens the badge sits below the header.
    var badge_y: float = 8.0 if w > 960.0 else header_height+15.0
    set_box(save_chip, w-171.0, badge_y, 160.0, 35.0)
    set_box(save_icon, 7.0, 4.0, 26.0, 26.0)
    set_box(save_status_label, 37.0, 7.0, 117.0, 25.0)
    var sound_x: float = w-290.0 if w >= 430.0 else 10.0
    set_box(audio_button, sound_x, badge_y, 108.0, 35.0)
    if GM_TEST_MODE:
        set_box(gm_button, w-125.0, badge_y+41.0, 113.0, 34.0)
    var gm_width: float = minf(w-24.0, 365.0)
    var gm_height: float = minf(h-24.0, 320.0)
    set_box(gm_panel, (w-gm_width)*0.5, (h-gm_height)*0.5, gm_width, gm_height)
    set_box(gm_header_art, 7, 3, gm_width-14.0, 54.0)
    set_box(gm_title, 14.0, 12.0, gm_width-108.0, 34.0)
    set_box(gm_panel.get_node("GMClose"), gm_width-83.0, 9.0, 73.0, 37.0)
    var gm_row: float = (gm_height - 120.0) / 6.0
    var half: float = (gm_width-30.0)/2.0
    set_box(gm_coin_input, 13, 60, half, gm_row-4)
    set_box(gm_panel.get_node("GMSetMoney"), 17+half, 60, half, gm_row-4)
    set_box(gm_panel.get_node("Add1000"), 13, 60+gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("Add10000"), 17+half, 60+gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("Add100000"), 13, 60+2*gm_row, half, gm_row-4)
    set_box(gm_level_input, 17+half, 60+2*gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("GMLevel"), 13, 60+3*gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("GMMax"), 17+half, 60+3*gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("GMMale"), 13, 60+4*gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("GMFemale"), 17+half, 60+4*gm_row, half, gm_row-4)
    set_box(gm_panel.get_node("GMFemaleGear"), 13, 60+5*gm_row, gm_width-26, gm_row-4)
    set_box(gm_build_open_button, 13, gm_height-46.0, half, 35.0)
    set_box(gm_panel.get_node("GMOutfit"), 17+half, gm_height-46.0, half, 35.0)
    var construct_w: float = minf(w-24.0, 720.0)
    var construct_h: float = minf(h-24.0, 590.0)
    set_box(gm_build_panel, (w-construct_w)*0.5, (h-construct_h)*0.5, construct_w, construct_h)
    set_box(gm_build_title, 12, 9, construct_w-98.0, 33)
    set_box(gm_build_close_button, construct_w-85.0, 8, 73, 37)
    var cat_width: float = (construct_w-24.0)/5.0
    var cat_order: Array[String] = ["trees", "bushes", "flowers", "rocks", "paths"]
    for tab_i in range(cat_order.size()):
        set_box(gm_build_category_buttons[cat_order[tab_i]], 11.0+float(tab_i)*cat_width, 53.0, cat_width-4.0, 34.0)
    set_box(gm_build_scroll, 10.0, 94.0, construct_w-20.0, maxf(55.0, construct_h-221.0))
    gm_build_grid.columns = 5 if construct_w > 540.0 else 3
    var action_width: float = (construct_w-24.0)/5.0
    var mode_order: Array[String] = ["place", "move", "rotate", "delete", "stop"]
    for action_i in range(mode_order.size()):
        set_box(gm_build_mode_buttons[mode_order[action_i]], 11.0+float(action_i)*action_width, construct_h-118.0, action_width-4.0, 38)
    set_box(gm_build_scale, 11.0, construct_h-72.0, 110.0, 32.0)
    set_box(gm_build_rotate, 131.0, construct_h-72.0, 110.0, 32.0)
    set_box(gm_build_description, 250.0, construct_h-74.0, construct_w-262.0, 51.0)
    var caption_width: float = minf(w-22.0, 540.0)
    var caption_y: float = 70.0 if not narrow else header_height+56.0
    set_box(voice_caption, (w-caption_width)*0.5, caption_y, caption_width, 53.0)
    set_box(voice_caption_label, 9, 7, caption_width-18.0, 37.0)

    # 50% model/equipment LEFT | 50% exactly 200 item slots RIGHT.
    # Full pop-up area is scrollable on phone landscape, not clipped behind HUD.
    var bag_width: float = minf(w-18.0, 1040.0)
    var bag_height: float = minf(h-20.0, 690.0)
    var bag_x: float = (w-bag_width)*0.5
    var bag_y: float = (h-bag_height)*0.5
    var side_w: float = (bag_width-30.0)*0.5
    set_box(bag_panel, bag_x, bag_y, bag_width, bag_height)
    set_box(bag_metal_edge_overlay, 0.0, 0.0, bag_width, bag_height)
    set_box(bag_header_art, 6.0, 2.0, bag_width-12.0, 51.0)
    set_box(bag_title_decoration, (bag_width-300.0)*0.5, 0.0, 300.0, 51.0)
    set_box(bag_header, 0, 0, bag_width, 53)
    set_box(bag_heading, (bag_width-290.0)*0.5, 6.0, 290.0, 35.0)
    bag_heading.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    set_box(bag_close, bag_width-60.0, 6, 48, 42)
    set_box(bag_language_button, bag_width-164.0, 7, 83, 36)
    # LEFT: 3D character and 5 independently equipped gear slots
    set_box(character_panel, 10.0, 52.0, side_w, bag_height-65.0)
    set_box(bag_right_decoration, 20.0+side_w, 52.0, side_w, bag_height-65.0)
    set_box(character_title, 12.0, 8.0, side_w-24.0, 28.0)
    var left_inner_h: float = bag_height-65.0
    # Full landscape: independent equipment icons flank the live 3D avatar.
    # Compact landscape: move the same functional icons below the preview,
    # rather than placing buttons over the character or hiding gear controls.
    var tall_wardrobe: bool = left_inner_h >= 440.0 and side_w >= 340.0
    var preview_h: float = maxf(67.0, minf(310.0, left_inner_h-(170.0 if tall_wardrobe else 215.0)))
    var info_y: float = 0.0
    if tall_wardrobe:
        var rail_w: float = minf(78.0, maxf(52.0, side_w*0.17))
        var rail_gap: float = 8.0
        var model_x: float = 12.0+rail_w+rail_gap
        var model_w: float = side_w-24.0-2.0*(rail_w+rail_gap)
        set_box(character_preview_frame, model_x, 36.0, model_w, preview_h)
        set_box(bag_character_backdrop, model_x, 36.0, model_w, preview_h)
        var rail_step: float = minf(96.0, (preview_h-8.0)/3.0)
        for slot_idx in range(CLOTHING_SLOTS.size()):
            var equipment_slot: String = CLOTHING_SLOTS[slot_idx]
            var left_rail: bool = slot_idx < 3
            var column_index: int = slot_idx if left_rail else slot_idx-3
            var rail_x: float = 12.0 if left_rail else side_w-12.0-rail_w
            set_box(character_equipment_buttons[equipment_slot], rail_x,
                43.0+float(column_index)*rail_step, minf(rail_w, minf(rail_step-6.0, 76.0)), minf(rail_w, minf(rail_step-6.0, 76.0)))
        info_y = 46.0+preview_h
    else:
        set_box(character_preview_frame, 12.0, 36.0, side_w-24.0, preview_h)
        set_box(bag_character_backdrop, 12.0, 36.0, side_w-24.0, preview_h)
        var row_y: float = 40.0+preview_h
        var gear_gap: float = 3.0
        var gear_w: float = minf((side_w-24.0-5.0*gear_gap)/6.0, 48.0 if left_inner_h >= 320.0 else 37.0)
        var gear_h: float = gear_w
        for slot_idx in range(CLOTHING_SLOTS.size()):
            var equipment_slot: String = CLOTHING_SLOTS[slot_idx]
            set_box(character_equipment_buttons[equipment_slot], 12.0+float(slot_idx)*(gear_w+gear_gap),
                row_y, gear_w, gear_h)
        info_y = row_y+gear_h+6.0
    set_box(bag_stats_backdrop, 6.0, info_y-7.0, side_w-12.0, 61.0)
    set_box(character_info_label, 12.0, info_y, side_w-24.0, 43.0)
    set_box(gender_item_button, 12.0, info_y+47.0, side_w-24.0, 34.0)
    # The previous vertical wardrobe is superseded by the five horizontal slots.
    character_scroll.visible = false
    character_gender_label.visible = false
    # SubViewportContainer.stretch adjusts the viewport automatically.
    # RIGHT: exactly 200 slots in a responsive grid, always visible with scrollbar.
    var inventory_x: float = 20.0+side_w
    var inventory_w: float = side_w
    set_box(bag_summary, inventory_x+5.0, 58.0, inventory_w-10.0, 25.0)
    set_box(bag_scroll, inventory_x+4.0, 88.0, inventory_w-8.0, maxf(60.0, bag_height-174.0))
    set_box(bag_footer, inventory_x+5.0, bag_height-79.0, inventory_w-10.0, 18.0)
    if inventory_detail_panel != null:
        var details_width: float = minf(330.0, inventory_w-22.0)
        set_box(inventory_detail_panel, inventory_x+7.0, 89.0, details_width, 171.0)
        set_box(inventory_detail_name, 11.0, 8.0, details_width-22.0, 28.0)
        set_box(inventory_detail_description, 11.0, 41.0, details_width-22.0, 63.0)
        var detail_button_width: float = (details_width-31.0)*0.5
        set_box(inventory_equip_button, 10.0, 117.0, detail_button_width, 42.0)
        set_box(inventory_detail_close, 21.0+detail_button_width, 117.0, detail_button_width, 42.0)
    set_box(bag_save_status, inventory_x+5.0, bag_height-57.0, inventory_w-10.0, 20.0)
    var backup_button_width: float = maxf(60.0, (inventory_w-18.0)*0.5)
    set_box(bag_export_button, inventory_x+4.0, bag_height-34.0, backup_button_width, 29.0)
    set_box(bag_import_button, inventory_x+13.0+backup_button_width, bag_height-34.0, backup_button_width, 29.0)
    bag_grid.columns = 10 if inventory_w >= 390.0 else (8 if inventory_w >= 315.0 else (6 if inventory_w >= 260.0 else 4))
    _fit_all_ui_text()
    update_camera(0.0)
func point_on_ui(pos: Vector2) -> bool:
    if _camera_overlay_at(pos):
        return true
    for panel_node in [ui_top,ui_bottom,tool_menu_toggle_button,save_chip,stick_label,voice_caption]:
        if panel_node != null and panel_node.is_visible_in_tree() and panel_node.get_global_rect().has_point(pos):
            return true
    if bag_panel != null and bag_panel.is_visible_in_tree() and bag_panel.get_global_rect().has_point(pos):
        return true
    if GM_TEST_MODE and gm_button != null and gm_button.visible and gm_button.get_global_rect().has_point(pos):
        return true
    if touch_controls:
        for control in [stick,run_button,jump_button,zoom_in_button,zoom_out_button,audio_button]:
            if control.visible and control.get_global_rect().has_point(pos): return true
    return false

func toggle_tool_menu() -> void:
    tool_menu_open = not tool_menu_open
    tool_menu_toggle_button.text = "ปิดเครื่องมือ" if tool_menu_open else "เครื่องมือ"
    ui_bottom.visible = tool_menu_open
    update_sizes()

func toggle_sound() -> void:
    if farm_audio == null:
        return
    if not farm_audio.unlocked:
        farm_audio.activate()
    else:
        farm_audio.set_enabled(not farm_audio.enabled)
    refresh_sound_button()

func refresh_sound_button() -> void:
    if audio_button == null or farm_audio == null:
        return
    if not farm_audio.enabled:
        audio_button.text = "เสียง: ปิด"
    elif not farm_audio.unlocked:
        audio_button.text = "เปิดเสียง"
    else:
        audio_button.text = "เสียง: เปิด"

func _show_voice_caption(line: String) -> void:
    if voice_caption == null:
        return
    voice_caption.visible = true
    voice_caption.modulate.a = 1.0
    voice_caption_label.text = line
    if voice_caption_tween != null and voice_caption_tween.is_running():
        voice_caption_tween.kill()
    voice_caption_tween = create_tween()
    voice_caption_tween.tween_interval(2.8)
    voice_caption_tween.tween_property(voice_caption, "modulate:a", 0.0, 0.65)
    voice_caption_tween.tween_callback(_hide_voice_caption)

func _hide_voice_caption() -> void:
    voice_caption.visible = false

func _check_voice_context() -> void:
    if farm_audio == null or not farm_audio.unlocked or not farm_audio.enabled:
        return
    if work_plot >= 0 or work_time > 0.0 or bag_panel.visible or shop_panel.visible:
        return
    var ready: bool = false
    var dry: bool = false
    var empty: bool = false
    var enough_seeds: bool = false
    for stock in seeds:
        enough_seeds = enough_seeds or int(stock) > 0
    for i in range(plots.size()):
        if not is_plot_unlocked(i):
            continue
        var pos: Vector3 = plot_places[i]
        if Vector2(pos.x-farmer.position.x, pos.z-farmer.position.z).length() > 3.3:
            continue
        if stage(i) >= 5:
            ready = true
            break
        if plots[i].has("crop") and not bool(plots[i].get("wet",false)):
            dry = true
        elif not plots[i].has("crop"):
            empty = true
    # Prioritize ripe crops, then thirsty crops, then empty fields.
    if ready:
        farm_audio.announce("harvest")
    elif dry:
        farm_audio.announce("water")
    elif empty and enough_seeds:
        farm_audio.announce("plant")

func refresh_labels() -> void:
    if money_label == null:
        return
    if sell_button != null:
        sell_button.text = tr("ขายผลผลิตทั้งหมด (%d เหรียญ)") % produce_value()
        sell_button.disabled = produce_value() == 0
    if shop_sell_grid != null:
        _refresh_shop_sell_grid()
    for garment_id in shop_wardrobe_buttons.keys():
        var buy_button: Button = shop_wardrobe_buttons[garment_id]
        var gender_ok: bool = str(CLOTHING_CATALOG[garment_id].get("gender", "")) == avatar_gender
        var already_owned: bool = int(clothing_owned.get(garment_id, 0)) > 0
        buy_button.visible = gender_ok
        buy_button.disabled = already_owned
        var item_art: Texture2D = _real_equipment_thumbnail(str(garment_id)) if gender_ok else null
        if item_art != null:
            buy_button.icon = item_art
            buy_button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
            buy_button.expand_icon = true
            buy_button.add_theme_constant_override("icon_max_width", 32)
            buy_button.text = ""
        buy_button.tooltip_text = "%s • %d เหรียญ%s" % [
            str(CLOTHING_CATALOG[garment_id]["name"]),
            WARDROBE.shop_price(str(garment_id)),
            " • ซื้อแล้ว" if already_owned else ""
        ]
    _refresh_shop_category()
    if get_viewport().get_visible_rect().size.x < 960.0:
        money_label.text = "เงิน %d | คอก %d | หมู %d/%d" % [coins, pens, pigs, pens*PEN_CAPACITY]
    else:
        money_label.text = "เงิน %d | คอก %d/%d | หมู %d/%d | อาหาร %d" % [coins, pens, MAX_PENS, pigs, pens*PEN_CAPACITY, feed]
    money_label.add_theme_font_size_override("font_size", 16)
    if character_panel != null and character_panel.is_visible_in_tree():
        refresh_character_panel()
    if shop_livestock_label != null:
        shop_livestock_label.text = "คอก %d/%d  |  หมู %d/%d ตัว" % [pens, MAX_PENS, pigs, pens*PEN_CAPACITY]
        shop_pen_button.text = tr("ขยายคอกหมู +1 (ราคา %d เหรียญ)") % pen_price() if pens < MAX_PENS else tr("คอกเต็มแล้ว (%d คอก)") % MAX_PENS
        shop_pig_button.text = tr("ซื้อลูกหมู +1 (%d เหรียญ)") % PIG_PRICE if pigs < pens*PEN_CAPACITY else "คอกเต็ม! ซื้อคอกเพิ่มก่อน"
        shop_pen_button.disabled = pens >= MAX_PENS
        shop_pig_button.disabled = pigs >= pens*PEN_CAPACITY
    status_label.text = message
    if farm_level >= MAX_FARM_LEVEL:
        farm_level_label.text = "ฟาร์ม Lv.10 MAX" if get_viewport().get_visible_rect().size.x < 700.0 else "Lv.10 MAX | ที่ดิน %d/324" % unlocked_zones.size()
    elif get_viewport().get_visible_rect().size.x < 700.0:
        farm_level_label.text = "Lv.%d %d/%d | ที่ดิน %d" % [farm_level, farm_xp, xp_to_next_level(), unlocked_zones.size()]
    else:
        farm_level_label.text = "Lv.%d EXP %d/%d | แปลง %d/50 | ที่ดิน %d/324" % [
            farm_level, farm_xp, xp_to_next_level(), unlocked_plot_count(), unlocked_zones.size()
        ]
    if not landscaping_mode:
        active_seed_label.text = "เมล็ด: %s ×%d" % [CROPS[selected_seed]["name"], int(seeds[selected_seed])]
    elif tool_mode == "place_plot":
        active_seed_label.text = "ชุดแปลง: %d" % plot_kits
    elif tool_mode == "plant_tree":
        active_seed_label.text = "ต้น%s ×%d" % [TREE_NAMES[selected_tree], int(tree_kits[selected_tree])]
    elif tool_mode == "place_decor":
        active_seed_label.text = "%s ×%d" % [DECOR_NAMES[selected_decor], int(decor_kits[selected_decor])]
    elif tool_mode == "buy_land":
        active_seed_label.text = "ที่ดิน %d/324 โซน" % unlocked_zones.size()
    else:
        active_seed_label.text = "ไม้ %d" % wood
    if landscape_button != null:
        landscape_button.text = "กลับทำฟาร์ม" if landscaping_mode else "จัดสวน"
        change_seed_button.visible = not landscaping_mode
        landscape_shop_button.visible = landscaping_mode
    _refresh_save_indicator()
    refresh_bag_cards()
    for key in action_buttons.keys():
        var is_garden: bool = ["place_plot", "plant_tree", "chop_tree", "place_decor", "buy_land"].has(str(key))
        action_buttons[key].visible = is_garden == landscaping_mode
        _select_cream_button(action_buttons[key], key == tool_mode)
    _fit_all_ui_text()

# Stable 200 slots. Only actual owned items get entries, the rest are empty.
# No fake gear: unprovided models remain empty equipment slots on the left.
func _inventory_contents() -> Array[Dictionary]:
    var out: Array[Dictionary] = []
    # Purchased 3D garments appear in the right-hand MMORPG inventory only.
    for id: String in CLOTHING_CATALOG:
        var item: Dictionary = CLOTHING_CATALOG[id]
        var bag_count := int(clothing_owned.get(id, 0)) - int(id in clothing_equipped.values())
        if str(item.get("gender", "")) == avatar_gender and bag_count > 0:
            out.append({"kind": "clothing", "item_id": id,
                "name": str(item["name"]), "count": bag_count})
    for i in range(CROPS.size()):
        if int(seeds[i]) > 0:
            out.append({"kind": "seed", "index": i, "name": str(CROPS[i]["name"]), "count": int(seeds[i])})
    for i in range(CROPS.size()):
        if int(produce[i]) > 0:
            out.append({"kind": "produce", "index": i, "name": str(CROPS[i]["name"])+" ผลผลิต", "count": int(produce[i])})
    if gender_change_tickets > 0:
        out.append({"kind": "gender", "name": "บัตรเปลี่ยนเพศ", "count": gender_change_tickets})
    if plot_kits > 0:
        out.append({"kind": "plot", "name": "ชุดแปลง", "count": plot_kits})
    for i in range(tree_kits.size()):
        if int(tree_kits[i]) > 0:
            out.append({"kind": "tree", "name": "ต้น"+str(TREE_NAMES[i]), "count": int(tree_kits[i])})
    for i in range(decor_kits.size()):
        if int(decor_kits[i]) > 0:
            out.append({"kind": "decor", "name": str(DECOR_NAMES[i]), "count": int(decor_kits[i])})
    if wood > 0:
        out.append({"kind": "wood", "name": "ไม้", "count": wood})
    if feed > 0:
        out.append({"kind": "feed", "name": "อาหารหมู", "count": feed})
    return out.slice(0, INVENTORY_CAPACITY)

func inventory_slot_pressed(index: int) -> void:
    if index < 0 or index >= inventory_entries.size():
        return
    inventory_selected_index = index
    var item: Dictionary = inventory_entries[index]
    if str(item.get("kind", "")) == "clothing":
        _show_inventory_item_details(item)
        refresh_bag_cards()
        return
    _close_inventory_item_details()
    refresh_bag_cards()
    match str(item.get("kind", "")):
        "seed":
            select_seed(int(item["index"]))
        "gender":
            request_gender_change()
        _:
            message = str(item.get("name", "ไอเทม"))
            refresh_labels()

# Render thumbnails from the exact generated 3D garment meshes worn in game.
func _real_equipment_thumbnail(item_id: String) -> Texture2D:
    if equipment_thumbnail_cache.has(item_id):
        return equipment_thumbnail_cache[item_id] as Texture2D
    if not REAL_CLOTHING_MESH_IDS.has(item_id):
        return null
    var shared_icon_path: String = WARDROBE.icon_path(item_id)
    if not shared_icon_path.is_empty() and ResourceLoader.exists(shared_icon_path):
        equipment_thumbnail_cache[item_id] = load(shared_icon_path)
        return equipment_thumbnail_cache[item_id] as Texture2D
    if item_id.begins_with("female_"):
        var icon_id := "female_" + WARDROBE.mesh_name(item_id).to_lower()
        var icon_path := "res://assets/ui/wardrobe/" + icon_id + ".png"
        if ResourceLoader.exists(icon_path):
            equipment_thumbnail_cache[item_id] = load(icon_path)
            return equipment_thumbnail_cache[item_id] as Texture2D
    if bag_panel == null:
        return null
    var image_viewport: SubViewport = EQUIPMENT_THUMBNAIL.new()
    image_viewport.name = "RealGearThumb_" + item_id
    bag_panel.add_child(image_viewport)
    if not bool(image_viewport.call("set_equipment_item", item_id)):
        image_viewport.queue_free()
        return null
    var texture: Texture2D = image_viewport.get_texture()
    equipment_thumbnail_cache[item_id] = texture
    return texture

func refresh_bag_cards() -> void:
    if bag_summary == null:
        return
    inventory_entries = _inventory_contents()
    var actual_outfits: int = 0
    for item_entry in inventory_entries:
        if str(item_entry.get("kind", "")) == "clothing":
            actual_outfits += 1
    bag_summary.text = "ชุดที่ซื้อแล้ว %d ชิ้น | %d/%d" % [actual_outfits, inventory_entries.size(), INVENTORY_CAPACITY]
    bag_footer.text = "แตะไอเทมเพื่อดูรายละเอียด แล้วกดสวมใส่ • ทำฟาร์มหาเงินซื้อชุดในร้านค้า"
    if inventory_selected_index >= 0 and inventory_selected_index < inventory_entries.size():
        var selected_entry: Dictionary = inventory_entries[inventory_selected_index]
        if str(selected_entry.get("kind", "")) == "clothing":
            bag_footer.text = str(selected_entry["name"]) + " • กดสวมใส่ในหน้ารายละเอียด"
    for i in range(inventory_slots.size()):
        var slot: Button = inventory_slots[i]
        var selected: bool = i == inventory_selected_index and i < inventory_entries.size()
        var state_skin: StyleBoxTexture = slot.get_theme_stylebox("normal") as StyleBoxTexture
        if state_skin != null:
            var displayed_skin: StyleBoxTexture = state_skin.duplicate()
            displayed_skin.texture = USER_INV_SELECTED if selected else USER_INV_SLOT
            slot.add_theme_stylebox_override("normal", displayed_skin)
            slot.add_theme_stylebox_override("hover", displayed_skin)
            slot.add_theme_stylebox_override("disabled", displayed_skin)
        if i >= inventory_entries.size():
            slot.text = ""
            slot.icon = null
            slot.tooltip_text = "ช่องว่าง %d" % (i+1)
            slot.disabled = true
            slot.modulate = Color.WHITE
            continue
        var entry: Dictionary = inventory_entries[i]
        # Render clothing type + collection as live text, not baked into art.
        slot.icon = null
        if str(entry.get("kind", "")) == "clothing":
            var item_id: String = str(entry["item_id"])
            var rendered_item: Texture2D = _real_equipment_thumbnail(item_id)
            if rendered_item != null:
                # Actual garment preview, kept separate from the slot background and label.
                slot.icon = rendered_item
                slot.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
                slot.expand_icon = true
                slot.add_theme_constant_override("icon_max_width", 31)
                var equipped_slot: String = str(CLOTHING_CATALOG[item_id].get("slot", ""))
                slot.text = "✓" if str(clothing_equipped.get(equipped_slot, "")) == item_id else ""
                slot.tooltip_text = str(entry["name"])
                slot.disabled = false
                slot.modulate = Color.WHITE
                continue
            var outfit: Dictionary = CLOTHING_CATALOG.get(item_id, {})
            var slot_id: String = str(outfit.get("slot", ""))
            var piece_code: String = {"headwear":"H", "top":"T", "gloves":"G", "bottom":"B", "shoes":"S"}.get(slot_id, "?")
            var set_code: String = {"villager":"V", "martial":"M", "survivor":"R"}.get(str(outfit.get("set", "")), "?")
            var worn: bool = str(clothing_equipped.get(slot_id, "")) == str(entry["item_id"])
            # Prefix V/M/R identifies the set, H/T/G/B/S the piece.
            # Full Thai equipment names remain in the live footer after a tap.
            slot.text = "%s%s%s" % [set_code, piece_code, "✓" if worn else ""]
            slot.add_theme_font_size_override("font_size", 12)
        else:
            slot.text = "×%d" % int(entry["count"])
        slot.tooltip_text = "%s (%d) • ช่อง %d" % [str(entry["name"]), int(entry["count"]), i+1]
        slot.disabled = false
        slot.modulate = Color.WHITE
func toggle_landscaping() -> void:
    if work_plot >= 0 or work_time > 0.0:
        message = "รอทำแปลงปัจจุบันให้เสร็จก่อน"
        refresh_labels()
        return
    landscaping_mode = not landscaping_mode
    tool_mode = "place_plot" if landscaping_mode else "plant"
    message = "เลือกวางแปลงบนพื้นหญ้าว่าง ไม่ต้องใช้เลเวล" if landscaping_mode else "แตะแปลงผักเพื่อทำฟาร์ม"
    if placement_preview != null:
        placement_preview.visible = false
    refresh_labels()

func pick_tool(key: String) -> void:
    if work_plot >= 0 or work_time > 0.0:
        message = "รอชาวสวนทำแปลงปัจจุบันให้เสร็จก่อน"
        refresh_labels()
        return
    if key == "plant_tree" and tool_mode == "plant_tree" and landscaping_mode:
        selected_tree = (selected_tree + 1) % TREE_VARIANTS.size()
    if key == "place_decor" and tool_mode == "place_decor" and landscaping_mode:
        for offset in range(1, DECOR_NAMES.size()+1):
            var next: int = (selected_decor + offset) % DECOR_NAMES.size()
            if int(decor_kits[next]) > 0:
                selected_decor = next
                break
    tool_mode = key
    landscaping_mode = ["place_plot", "plant_tree", "chop_tree", "place_decor", "buy_land"].has(key)
    if key == "place_plot":
        message = "แตะพื้นหญ้าที่ว่างเพื่อวางแปลง (มี %d ชุด)" % plot_kits
    elif key == "plant_tree":
        message = "เลือกต้น%s (%d ต้น) แล้วแตะพื้นที่ว่าง | กดปุ่มซ้ำเพื่อเปลี่ยนชนิด" % [TREE_NAMES[selected_tree], int(tree_kits[selected_tree])]
    elif key == "chop_tree":
        message = "แตะต้นไม้ที่ต้องการตัดเพื่อเคลียร์พื้นที่"
    elif key == "place_decor":
        message = "เลือก%s ×%d จากร้านค้า แล้วแตะพื้นว่าง (กดปุ่มซ้ำเพื่อเปลี่ยนชนิด)" % [DECOR_NAMES[selected_decor], int(decor_kits[selected_decor])]
    elif key == "buy_land":
        message = "แตะโซนสีเข้มที่ติดที่ดินเพื่อดูราคาซื้อพื้นที่ 40×40"
    else:
        message = "เลือกแปลงผักที่ต้องการ"
    if placement_preview != null:
        placement_preview.visible = false
    refresh_labels()

func select_seed(index: int) -> void:
    if work_plot >= 0 or work_time > 0.0:
        message = "รอชาวสวนทำแปลงปัจจุบันให้เสร็จก่อน"
        refresh_labels()
        return
    selected_seed = index
    tool_mode = "plant"
    landscaping_mode = false
    bag_panel.visible = false
    if int(seeds[index]) > 0:
        message = "เลือก%sแล้ว แตะแปลงเพื่อปลูก" % CROPS[index]["name"]
    else:
        message = "%sหมดแล้ว ซื้อเพิ่มได้ในร้านค้า" % CROPS[index]["name"]
    refresh_labels()

func toggle_run() -> void:
    run_toggle = not run_toggle
    _select_cream_button(run_button, run_toggle)

func show_bag() -> void:
    if shop_panel != null:
        shop_panel.visible = false
    bag_panel.visible = not bag_panel.visible
    if bag_panel.visible:
        open_backpack_view()
    else:
        _close_inventory_item_details()

func open_backpack_view() -> void:
    if bag_panel == null or character_panel == null:
        return
    bag_panel.visible = true
    _close_inventory_item_details()
    character_panel.visible = true
    bag_summary.visible = true
    bag_scroll.visible = true
    bag_footer.visible = true
    bag_save_status.visible = true
    bag_export_button.visible = true
    bag_import_button.visible = true
    if shop_panel != null:
        shop_panel.visible = false
    if gm_panel != null:
        gm_panel.visible = false
    refresh_character_panel()
    refresh_bag_cards()

# Compatibility for existing saved UI links: both now open one split backpack.
func show_bag_items_tab() -> void:
    open_backpack_view()

func open_wardrobe_tab() -> void:
    open_backpack_view()

func toggle_character_panel() -> void:
    if bag_panel != null and bag_panel.visible:
        bag_panel.visible = false
    else:
        open_backpack_view()

func _square_shop_slot(button: Button) -> void:
    var normal_style: StyleBoxFlat = StyleBoxFlat.new()
    normal_style.bg_color = Color("#fffaf5")
    normal_style.border_color = Color("#d6c9b9")
    normal_style.set_border_width_all(1)
    normal_style.set_corner_radius_all(0)
    var hover_style: StyleBoxFlat = normal_style.duplicate() as StyleBoxFlat
    hover_style.bg_color = Color("#f1e4ce")
    hover_style.border_color = Color("#b89d72")
    var disabled_style: StyleBoxFlat = normal_style.duplicate() as StyleBoxFlat
    disabled_style.bg_color = Color("#e8e4de")
    button.add_theme_stylebox_override("normal", normal_style)
    for state in ["hover", "pressed", "focus"]:
        button.add_theme_stylebox_override(state, hover_style)
    button.add_theme_stylebox_override("disabled", disabled_style)
    button.custom_minimum_size = Vector2(54, 54)
    button.add_theme_font_size_override("font_size", 10)
    button.clip_text = true

func _register_shop_product(button: Button, category: String, clothing_slot: String = "") -> void:
    if not button.name.begins_with("BuyWardrobe_"):
        button.name = "ShopProduct_%03d" % shop_item_categories.size()
    shop_item_categories[button.name] = category
    shop_item_slots[button.name] = clothing_slot

func _set_shop_category(category: String) -> void:
    if not shop_category_buttons.has(category):
        return
    shop_category = category
    shop_clothing_slot = "all"
    _refresh_shop_category()
    if shop_scroll != null:
        shop_scroll.scroll_vertical = 0

func _set_shop_clothing_slot(slot: String) -> void:
    if not shop_slot_buttons.has(slot):
        return
    shop_category = "clothing"
    shop_clothing_slot = slot
    _refresh_shop_category()
    if shop_scroll != null:
        shop_scroll.scroll_vertical = 0

func _refresh_shop_category() -> void:
    if shop_grid == null:
        return
    for key in shop_category_buttons.keys():
        var tab: Button = shop_category_buttons[key]
        tab.modulate = Color("#e6ceb0") if str(key) == shop_category else Color.WHITE
    for key in shop_slot_buttons.keys():
        var subtab: Button = shop_slot_buttons[key]
        subtab.visible = shop_category == "clothing"
        subtab.modulate = Color("#e6ceb0") if str(key) == shop_clothing_slot else Color.WHITE
    var labels: Dictionary = {
        "clothing":"ชุด • ซื้อแยกชิ้น", "seed":"เมล็ดพันธุ์",
        "tree":"ต้นไม้", "decor":"ของตกแต่ง", "other":"อุปกรณ์ฟาร์ม"
    }
    if shop_buy_title != null:
        shop_buy_title.text = str(labels.get(shop_category, "ซื้อสินค้า"))
    for child in shop_grid.get_children():
        if not (child is Button):
            continue
        var cat: String = str(shop_item_categories.get(child.name, ""))
        var part: String = str(shop_item_slots.get(child.name, ""))
        var matches_category: bool = cat == shop_category
        var matches_part: bool = cat != "clothing" or shop_clothing_slot == "all" or part == shop_clothing_slot
        var matches_gender: bool = true
        if child.name.begins_with("BuyWardrobe_"):
            var item_id: String = str(child.name).trim_prefix("BuyWardrobe_")
            matches_gender = str(CLOTHING_CATALOG.get(item_id, {}).get("gender", "")) == avatar_gender
        child.visible = matches_category and matches_part and matches_gender
    if shop_buy_information != null:
        shop_buy_information.text = "แตะไอเทมเพื่อดูรายละเอียด แล้วกดยืนยันซื้อ"

func show_shop() -> void:
    if bag_panel != null:
        bag_panel.visible = false
    _cancel_shop_trade()
    shop_panel.visible = not shop_panel.visible
    if shop_panel.visible and shop_scroll != null:
        shop_scroll.scroll_vertical = 0
        shop_sell_selected = -1
        _refresh_shop_category()
        _refresh_shop_sell_grid()

# Every shop icon is a transparent piece illustration, not an abbreviation.
# Clothing icons are previews of the same modular 3D geometry used by the avatar.
func _shop_item_picture(kind: String, item: Variant) -> Texture2D:
    if kind == "clothing":
        return _real_equipment_thumbnail(str(item))
    if kind in ["seed", "produce", "tree", "decor"]:
        return ITEM_ICONS.texture(kind, int(item))
    return ITEM_ICONS.texture(kind, 0)

func _shop_card_picture(button: Button, kind: String, item: Variant, description: String) -> void:
    button.icon = _shop_item_picture(kind, item)
    button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
    button.vertical_icon_alignment = VERTICAL_ALIGNMENT_CENTER
    button.expand_icon = true
    button.add_theme_constant_override("icon_max_width", 47)
    button.text = ""
    button.tooltip_text = description

func _shop_buy_capacity(kind: String, item: Variant) -> int:
    match kind:
        "clothing": return 1 if int(clothing_owned.get(str(item), 0)) == 0 else 0
        "seed": return maxi(0, 100000 - int(seeds[int(item)]))
        "tree": return maxi(0, 100000 - int(tree_kits[int(item)]))
        "decor": return maxi(0, 100000 - int(decor_kits[int(item)]))
        "plot": return maxi(0, 100000 - plot_kits)
        "gender": return maxi(0, 999 - gender_change_tickets)
        "feed": return maxi(0, int((100000 - feed) / 5))
        "pen", "pig": return 1
    return 0

func _show_trade_quantity(default_value: int, maximum: int, allow_edit: bool = true) -> void:
    if shop_trade_quantity == null:
        return
    shop_trade_quantity.set_block_signals(true)
    shop_trade_quantity.max_value = maxf(1.0, float(maximum))
    shop_trade_quantity.value = clampi(default_value, 1, maxi(1, maximum))
    shop_trade_quantity.editable = allow_edit
    shop_trade_quantity.set_block_signals(false)
    _update_shop_trade_preview()

func _shop_trade_quantity_changed(_value: float) -> void:
    _update_shop_trade_preview()

func _update_shop_trade_preview() -> void:
    if shop_pending_trade.is_empty() or shop_trade_details == null:
        return
    var pending: Dictionary = shop_pending_trade
    var mode: String = str(pending.get("mode", ""))
    var quantity: int = maxi(1, int(shop_trade_quantity.value))
    var unit_price: int = int(pending.get("price", 0))
    var amount: int = unit_price * quantity
    var valid: bool = false
    match mode:
        "buy":
            var max_count: int = _shop_buy_capacity(str(pending["kind"]), pending["item"])
            valid = quantity <= max_count and coins >= amount and unit_price >= 0
            shop_trade_details.text = "%s\n%s\nจำนวน %d × %d เหรียญ\nรวมจ่าย %d เหรียญ\nเงินคงเหลือ %d เหรียญ" % [
                str(pending["name"]), str(pending["description"]), quantity, unit_price, amount, coins - amount
            ]
        "sell_one":
            var crop_index: int = int(pending["crop"])
            valid = quantity <= int(produce[crop_index]) and coins <= 1000000000 - amount
            shop_trade_details.text = "%s ผลผลิต\nมีอยู่ %d ชิ้น\nขาย %d × %d เหรียญ\nรับเงิน %d เหรียญ\nเงินหลังขาย %d เหรียญ" % [
                str(CROPS[crop_index]["name"]), int(produce[crop_index]), quantity, unit_price, amount, coins + amount
            ]
        "sell_all":
            var value: int = produce_value()
            valid = value > 0 and coins <= 1000000000 - value
            shop_trade_details.text = "ผลผลิตรวม %d ชนิด\nรวม %d ชิ้น\nรับเงิน %d เหรียญ\nเงินหลังขาย %d เหรียญ" % [
                _count_shop_sale_types(), quantity, value, coins + value
            ]
    shop_trade_confirm.disabled = not valid

func _request_shop_buy(kind: String, item: Variant) -> void:
    var item_name: String = ""
    var item_price: int = -1
    var item_description: String = "รับไอเทมหลังยืนยันการซื้อ"
    var icon_texture: Texture2D = null
    match kind:
        "clothing":
            var id: String = str(item)
            if not CLOTHING_CATALOG.has(id) or int(clothing_owned.get(id, 0)) > 0:
                return
            item_name = str(CLOTHING_CATALOG[id]["name"])
            item_price = WARDROBE.shop_price(id)
            icon_texture = _real_equipment_thumbnail(id)
            item_description = "ชิ้นส่วนชุด • ซื้อแล้วเข้ากระเป๋าฝั่งขวา"
        "seed":
            var idx: int = int(item)
            if idx < 0 or idx >= CROPS.size():
                return
            item_name = "เมล็ด" + str(CROPS[idx]["name"])
            item_price = int(CROPS[idx]["price"])
            item_description = "เมล็ดพันธุ์สำหรับปลูกในฟาร์ม"
        "plot":
            item_name = "ชุดแปลงปลูก"
            item_price = PLOT_KIT_PRICE
        "tree":
            var idx: int = int(item)
            if idx < 0 or idx >= TREE_NAMES.size():
                return
            item_name = "ต้น" + str(TREE_NAMES[idx])
            item_price = int(TREE_PRICES[idx])
        "decor":
            var idx: int = int(item)
            if idx < 0 or idx >= DECOR_NAMES.size():
                return
            item_name = str(DECOR_NAMES[idx])
            item_price = int(DECOR_PRICES[idx])
        "gender":
            item_name = "บัตรเปลี่ยนเพศ"
            item_price = GENDER_CHANGE_CARD_PRICE
        "feed":
            item_name = "อาหารหมู ×5"
            item_price = 35
        "pen":
            item_name = "ขยายคอกหมู"
            item_price = pen_price()
        "pig":
            item_name = "ลูกหมู"
            item_price = PIG_PRICE
        _:
            return
    if item_price < 0 or shop_trade_panel == null:
        return
    shop_pending_trade = {"mode": "buy", "kind": kind, "item": item, "price": item_price,
        "name": item_name, "description": item_description}
    shop_trade_title.text = "รายละเอียดสินค้า • ซื้อ"
    shop_trade_icon.texture = _shop_item_picture(kind, item)
    shop_trade_confirm.text = "ยืนยันซื้อ"
    shop_trade_panel.visible = true
    var maximum: int = mini(9999, _shop_buy_capacity(kind, item))
    _show_trade_quantity(1, maximum)

func _request_sell_selected() -> void:
    if shop_sell_selected < 0 or shop_sell_selected >= shop_sell_entries.size():
        return
    var entry: Dictionary = shop_sell_entries[shop_sell_selected]
    var crop_idx: int = int(entry["crop"])
    if int(produce[crop_idx]) <= 0:
        return
    _show_shop_sell_confirmation(crop_idx, 1)

func _request_sell_all() -> void:
    if produce_value() <= 0:
        return
    shop_pending_trade = {"mode": "sell_all", "expected_value": produce_value()}
    shop_trade_title.text = "รายละเอียดสินค้า • ขายทั้งหมด"
    shop_trade_icon.texture = ITEM_ICONS.texture("basket")
    shop_trade_confirm.text = "ยืนยันขายทั้งหมด"
    shop_trade_panel.visible = true
    var total_count: int = 0
    for amount in produce:
        total_count += int(amount)
    _show_trade_quantity(total_count, total_count, false)

func _count_shop_sale_types() -> int:
    var total: int = 0
    for stock in produce:
        if int(stock) > 0:
            total += 1
    return total

func _show_shop_sell_confirmation(crop_idx: int, amount: int) -> void:
    var unit_price: int = int(CROPS[crop_idx]["reward"])
    shop_pending_trade = {"mode": "sell_one", "crop": crop_idx, "amount": amount, "price": unit_price}
    shop_trade_title.text = "รายละเอียดสินค้า • ขาย"
    shop_trade_icon.texture = _shop_item_picture("produce", crop_idx)
    shop_trade_confirm.text = "ยืนยันขาย"
    shop_trade_panel.visible = true
    _show_trade_quantity(amount, mini(9999, int(produce[crop_idx])))

func _cancel_shop_trade() -> void:
    shop_pending_trade.clear()
    if shop_trade_panel != null:
        shop_trade_panel.visible = false

func _confirm_shop_trade() -> void:
    # Confirmation always revalidates quantity, price and currency.
    if shop_pending_trade.is_empty():
        return
    var pending: Dictionary = shop_pending_trade.duplicate()
    var count: int = int(shop_trade_quantity.value)
    # Refuse malformed quantities rather than relying on UI clamping alone.
    if count < 1 or (count > 9999 and str(pending.get("mode", "")) != "sell_all"):
        return
    _cancel_shop_trade()
    match str(pending.get("mode", "")):
        "buy":
            var kind: String = str(pending["kind"])
            var item: Variant = pending["item"]
            # Check that prices haven't changed since the details appeared.
            var current_price: int = -1
            match kind:
                "clothing": current_price = WARDROBE.shop_price(str(item))
                "seed": current_price = int(CROPS[int(item)]["price"])
                "plot": current_price = PLOT_KIT_PRICE
                "tree": current_price = int(TREE_PRICES[int(item)])
                "decor": current_price = int(DECOR_PRICES[int(item)])
                "gender": current_price = GENDER_CHANGE_CARD_PRICE
                "feed": current_price = 35
                "pen": current_price = pen_price()
                "pig": current_price = PIG_PRICE
            var total_price: int = current_price * count
            if current_price != int(pending["price"]) or current_price < 0 or total_price > coins or count > _shop_buy_capacity(kind, item):
                message = "จำนวนเกินสต็อก ราคาเปลี่ยน หรือเหรียญไม่เพียงพอ"
                refresh_labels()
                return
            if count > 1:
                # Bulk stock updates use one atomic save (no loop of purchases).
                match kind:
                    "seed": seeds[int(item)] = int(seeds[int(item)]) + count
                    "tree": tree_kits[int(item)] = int(tree_kits[int(item)]) + count
                    "decor": decor_kits[int(item)] = int(decor_kits[int(item)]) + count
                    "plot": plot_kits += count
                    "feed": feed += count * 5
                    "gender": gender_change_tickets += count
                    _:
                        message = "สินค้านี้ซื้อได้ครั้งละ 1 ชิ้น"
                        refresh_labels()
                        return
                coins -= total_price
                message = "ซื้อสินค้า ×%d สำเร็จ ใช้เงิน %d เหรียญ" % [count, total_price]
                if farm_audio != null:
                    farm_audio.play_effect("buy")
                save_game()
                refresh_labels()
                return
            match kind:
                "clothing": buy_clothing(str(item))
                "seed": buy_seed(int(item))
                "plot": buy_plot_kit()
                "tree": buy_tree_kit(int(item))
                "decor": buy_decor_kit(int(item))
                "gender": buy_gender_change_ticket()
                "feed": buy_feed()
                "pen": buy_pen()
                "pig": buy_pig()
        "sell_one":
            var crop_idx: int = int(pending["crop"])
            if crop_idx < 0 or crop_idx >= CROPS.size():
                return
            var current_price: int = int(CROPS[crop_idx]["reward"])
            var payout: int = current_price * count
            if current_price != int(pending["price"]) or int(produce[crop_idx]) < count or coins > 1000000000 - payout:
                return
            produce[crop_idx] = int(produce[crop_idx]) - count
            coins += payout
            message = "ขาย%s ×%d +%d เหรียญ" % [str(CROPS[crop_idx]["name"]), count, payout]
            save_game()
            refresh_labels()
        "sell_all":
            var total_produce: int = 0
            for qty in produce:
                total_produce += int(qty)
            if count != total_produce:
                return
            if produce_value() != int(pending["expected_value"]):
                message = "จำนวนผลผลิตเปลี่ยน กรุณาเลือกขายอีกครั้ง"
                refresh_labels()
                return
            sell_produce()

# Right side of the shop lists only harvested produce that can be exchanged
# at the game's existing crop.reward price. Seeds, clothing, and farm tools
# cannot be accidentally sold.
func _refresh_shop_sell_grid() -> void:
    if shop_sell_grid == null or shop_sell_one_button == null:
        return
    shop_sell_entries.clear()
    for i in range(CROPS.size()):
        if int(produce[i]) > 0:
            shop_sell_entries.append({
                "crop": i,
                "name": str(CROPS[i]["name"]) + " ผลผลิต",
                "count": int(produce[i]),
                "price": int(CROPS[i]["reward"])
            })
    if shop_sell_selected >= shop_sell_entries.size():
        shop_sell_selected = -1
    for index in range(shop_sell_cards.size()):
        var card: Button = shop_sell_cards[index]
        if index >= shop_sell_entries.size():
            shop_sell_count_labels[index].text = ""
            card.text = ""
            card.tooltip_text = "ช่องว่าง"
            card.disabled = true
            card.icon = null
            card.modulate = Color.WHITE
        else:
            var entry: Dictionary = shop_sell_entries[index]
            card.icon = _shop_item_picture("produce", int(entry["crop"]))
            card.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
            card.expand_icon = true
            card.add_theme_constant_override("icon_max_width", 31)
            card.text = ""
            shop_sell_count_labels[index].text = str(entry["count"]) if int(entry["count"]) > 1 else ""
            card.tooltip_text = "%s ×%d • ขายได้ %d เหรียญ/ชิ้น" % [str(entry["name"]), int(entry["count"]), int(entry["price"])]
            card.disabled = false
            card.modulate = Color("#f1dbbb") if index == shop_sell_selected else Color.WHITE
    shop_sell_one_button.disabled = shop_sell_selected < 0
    if shop_sell_selected >= 0:
        var selected_entry: Dictionary = shop_sell_entries[shop_sell_selected]
        shop_sell_detail.text = "%s ×%d • ขาย 1 ชิ้น +%d เหรียญ" % [
            str(selected_entry["name"]), int(selected_entry["count"]), int(selected_entry["price"])
        ]
    else:
        shop_sell_detail.text = "เลือกผลผลิตทางขวาเพื่อขายแลกเหรียญ"

func _select_shop_sale_slot(index: int) -> void:
    if index < 0 or index >= shop_sell_entries.size():
        return
    shop_sell_selected = index
    _refresh_shop_sell_grid()
    _request_sell_selected()

func _sell_selected_shop_item() -> void:
    _request_sell_selected()

# Rotating the preview never rotates the farmer in the actual game.
# Mouse drag works on PC; ScreenDrag works on Android / iOS landscape.
func _on_character_preview_input(event: InputEvent) -> void:
    if character_preview_frame == null or not bag_panel.visible:
        return
    if event is InputEventMouseButton:
        if event.button_index == MOUSE_BUTTON_LEFT:
            character_preview_dragging = event.pressed
            character_preview_frame.accept_event()
    elif event is InputEventMouseMotion:
        if character_preview_dragging:
            rotate_character_preview(event.relative.x)
            character_preview_frame.accept_event()
    elif event is InputEventScreenDrag:
        rotate_character_preview(event.relative.x)
        character_preview_frame.accept_event()
    elif event is InputEventScreenTouch:
        character_preview_frame.accept_event()

func rotate_character_preview(delta_x: float) -> void:
    character_preview_rotation_y = wrapf(character_preview_rotation_y + delta_x*0.012, 0.0, TAU)
    if character_preview_avatar != null and is_instance_valid(character_preview_avatar):
        character_preview_avatar.rotation.y = character_preview_rotation_y

func on_equipment_slot_pressed(slot_name: String) -> void:
    # Left-side slots show information only; all equip/unequip actions require
    # explicit selection and confirmation from the right-hand inventory.
    if not CLOTHING_SLOTS.has(slot_name):
        return
    var worn_id: String = str(clothing_equipped.get(slot_name, ""))
    if worn_id.is_empty():
        message = "เลือกไอเทม%sจากกระเป๋าด้านขวาเพื่อดูรายละเอียด" % CLOTHING_SLOT_NAMES[slot_name]
        refresh_labels()
        return
    for i in range(inventory_entries.size()):
        if str(inventory_entries[i].get("item_id", "")) == worn_id:
            inventory_slot_pressed(i)
            return
    _show_inventory_item_details({"item_id": worn_id})

var detail_item_id: String = ""

func _close_inventory_item_details() -> void:
    detail_item_id = ""
    if inventory_detail_panel != null:
        inventory_detail_panel.visible = false

func _show_inventory_item_details(entry: Dictionary) -> void:
    if inventory_detail_panel == null:
        return
    var item_id: String = str(entry.get("item_id", ""))
    var data: Dictionary = CLOTHING_CATALOG.get(item_id, {})
    if data.is_empty():
        return
    detail_item_id = item_id
    var part: String = str(data.get("slot", ""))
    var equipped: bool = str(clothing_equipped.get(part, "")) == item_id
    var set_id: String = str(data.get("set", ""))
    var set_name: String = str(WARDROBE.SETS.get(set_id, {}).get("th", set_id))
    inventory_detail_name.text = str(data["name"])
    inventory_detail_description.text = "ชุด: %s   |   ประเภท: %s\nจำนวน: %d   |   %s" % [
        set_name, str(CLOTHING_SLOT_NAMES.get(part, part)),
        int(clothing_owned.get(item_id, 0)),
        "สวมอยู่แล้ว" if equipped else "ยังไม่ได้สวม"
    ]
    inventory_equip_button.text = "ถอด" if equipped else "สวมใส่"
    inventory_equip_button.disabled = int(clothing_owned.get(item_id, 0)) < 1
    inventory_detail_panel.visible = true

func _equip_selected_inventory_item() -> void:
    # Clicking an inventory slot never equips. Only this explicit action can.
    var item_id := detail_item_id
    var entry := {"item_id":item_id}
    if not CLOTHING_CATALOG.has(item_id) or int(clothing_owned.get(item_id, 0)) < 1:
        return
    var part: String = str(CLOTHING_CATALOG[item_id].get("slot", ""))
    if str(clothing_equipped.get(part, "")) == item_id:
        unequip_clothing(part)
    else:
        equip_clothing(item_id)
    _show_inventory_item_details(entry)

func refresh_character_preview() -> void:
    if character_preview_viewport == null or not character_panel.visible:
        return
    # Apply every equipped slot to the existing 3D avatar immediately.
    # Recreate the preview only when avatar gender changes; never rely on
    # shoes-only cache because shirts/gloves/pants/headwear are independent.
    if character_preview_avatar != null and is_instance_valid(character_preview_avatar):
        if character_preview_gender == avatar_gender:
            if character_preview_equipment != clothing_equipped:
                if character_preview_avatar.has_method("apply_equipment"):
                    character_preview_avatar.call("apply_equipment", clothing_equipped)
                character_preview_equipment = clothing_equipped.duplicate(true)
            return
        character_preview_viewport.remove_child(character_preview_avatar)
        character_preview_avatar.queue_free()
        character_preview_avatar = null
    var preview_model: Node3D = MODULAR_VISUAL.new()
    preview_model.name = "WardrobePlayerPreview"
    character_preview_viewport.add_child(preview_model)
    if preview_model.initialize(avatar_gender, character_profile):
        preview_model.apply_equipment(clothing_equipped)
        preview_model.set_state("Idle")
        # The imported base GLB faces away from the preview camera by default.
        # Start from a front-facing half-turn; keep the current angle while
        # swapping clothing and sex.
        preview_model.rotation.y = character_preview_rotation_y
        character_preview_avatar = preview_model
        character_preview_gender = avatar_gender
        character_preview_shoes = str(clothing_equipped.get("shoes", ""))
        character_preview_equipment = clothing_equipped.duplicate(true)
    else:
        preview_model.queue_free()

# Language-neutral artwork: all captions are runtime controls.
# Can be extended with additional locale dictionaries without changing PNGs.
func toggle_inventory_language() -> void:
    inventory_language = "en" if inventory_language == "th" else "th"
    TranslationServer.set_locale(inventory_language)
    bag_heading.text = INV_TEXT.label("bag_title", inventory_language)
    character_title.text = INV_TEXT.label("character_info", inventory_language)
    refresh_bag_cards()
    refresh_character_panel()
    refresh_labels()

func refresh_character_panel() -> void:
    if character_panel == null or character_slot_list == null:
        return
    var sex_name: String = INV_TEXT.label("gender_male" if avatar_gender == "male" else "gender_female", inventory_language)
    character_gender_label.text = "%s: %s" % [INV_TEXT.label("gender", inventory_language), sex_name]
    character_info_label.text = "%s: %s   •   %s%d   •   EXP %d/%d\n%s: %d   •   %s: %d/6" % [
        INV_TEXT.label("gender", inventory_language), sex_name,
        INV_TEXT.label("farm_level", inventory_language), farm_level, farm_xp, xp_to_next_level(),
        INV_TEXT.label("coins", inventory_language), coins,
        INV_TEXT.label("worn", inventory_language), clothing_equipped.size()
    ]
    for slot in CLOTHING_SLOTS:
        var item_id: String = str(clothing_equipped.get(slot, ""))
        var slot_label: String = INV_TEXT.label(slot, inventory_language)
        var button: Button = character_equipment_buttons[slot]
        button.text = slot_label
        button.vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP
        var equipment_images: Dictionary = {
            "headwear": USER_EQUIP_HAT, "top": USER_EQUIP_TOP,
            "gloves": USER_EQUIP_GLOVE, "bottom": USER_EQUIP_PANTS,
            "shoes": USER_EQUIP_SHOES, "back": USER_EQUIP_BACK
        }
        var rendered_worn: Texture2D = _real_equipment_thumbnail(item_id) if not item_id.is_empty() else null
        var default_slot_icon: Texture2D = equipment_images[slot] as Texture2D
        button.icon = rendered_worn if rendered_worn != null else default_slot_icon
        button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
        button.expand_icon = true
        button.add_theme_constant_override("icon_max_width", clampi(int(button.size.y)-24, 12, 35))
        button.tooltip_text = "%s: %s" % [slot_label, str(CLOTHING_CATALOG.get(item_id, {}).get("name", INV_TEXT.label("empty_equipment", inventory_language)))]
        button.modulate = Color.WHITE
        var equipped_skin: StyleBoxTexture = button.get_theme_stylebox("normal") as StyleBoxTexture
        if equipped_skin != null:
            var new_equipped_skin: StyleBoxTexture = equipped_skin.duplicate()
            new_equipped_skin.texture = USER_INV_SELECTED if not item_id.is_empty() else USER_INV_SLOT
            button.add_theme_stylebox_override("normal", new_equipped_skin)
            button.add_theme_stylebox_override("hover", new_equipped_skin)
    gender_item_button.text = "%s ×%d (%s %d)" % [INV_TEXT.label("gender_ticket", inventory_language), gender_change_tickets, INV_TEXT.label("buy_shop", inventory_language), GENDER_CHANGE_CARD_PRICE]
    gender_item_button.disabled = gender_change_tickets < 1 or work_plot >= 0
    for previous in character_slot_list.get_children():
        character_slot_list.remove_child(previous)
        previous.queue_free()
    var heading: Label = text_label(INV_TEXT.label("worn", inventory_language), 18, Color("#264b37"))
    heading.add_theme_font_override("font", THAI_BOLD)
    character_slot_list.add_child(heading)
    for slot in CLOTHING_SLOTS:
        var row: HBoxContainer = HBoxContainer.new()
        row.add_theme_constant_override("separation", 5)
        character_slot_list.add_child(row)
        var equipped_id: String = str(clothing_equipped.get(slot, ""))
        var worn_name: String = str(CLOTHING_CATALOG.get(equipped_id, {}).get("name", "ว่าง"))
        var slot_text: Label = text_label("%s: %s" % [INV_TEXT.label(slot, inventory_language), worn_name], 17, Color("#2b523e"))
        slot_text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
        row.add_child(slot_text)
        if not equipped_id.is_empty():
            var take_off: Button = btn("ถอด", unequip_clothing.bind(slot), Color("#987b62"))
            take_off.custom_minimum_size = Vector2(79, 38)
            row.add_child(take_off)
        var found_for_slot: bool = false
        for item_id in CLOTHING_CATALOG.keys():
            var entry: Dictionary = CLOTHING_CATALOG[item_id]
            if str(entry["slot"]) != slot or int(clothing_owned.get(item_id, 0)) < 1:
                continue
            found_for_slot = true
            var item_button: Button = btn("   %s  ×%d%s" % [
                str(entry["name"]), int(clothing_owned[item_id]),
                "  ✓ สวมแล้ว" if equipped_id == item_id else "  • แตะเพื่อสวม"
            ], equip_clothing.bind(item_id), Color("#578878"))
            item_button.custom_minimum_size = Vector2(190, 42)
            item_button.size_flags_horizontal = Control.SIZE_EXPAND_FILL
            item_button.disabled = str(entry["gender"]) != avatar_gender or equipped_id == item_id
            character_slot_list.add_child(item_button)
            if str(entry["gender"]) != avatar_gender:
                item_button.tooltip_text = "ไอเทมสำหรับตัวละครหญิงเท่านั้น"
        if not found_for_slot:
            var no_asset: Label = text_label("   ยังไม่มีชิ้นส่วนโมเดลสำหรับช่องนี้", 15, Color("#627566"))
            character_slot_list.add_child(no_asset)
    var note: Label = text_label("ชุดใหม่ 3 แบบ • ซื้อทีละชิ้นจากร้านค้า แล้วกดสวมใส่ในกระเป๋า", 15, Color("#445849"))
    note.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    character_slot_list.add_child(note)
    refresh_character_preview()

var gm_outfit_index := 0

func gm_grant_female_gear() -> void:
    if not GM_TEST_MODE:
        return
    for id: String in WARDROBE.FEMALE.ITEMS:
        clothing_owned[id] = maxi(1, int(clothing_owned.get(id, 0)))
    refresh_bag_cards()
    refresh_labels()
    save_game()

func gm_cycle_outfit() -> void:
    if not GM_TEST_MODE:
        return
    var sets := ["starter", "black_red", "pink"] if avatar_gender == "female" else ["starter", "villager", "martial", "survivor"]
    gm_outfit_index = (gm_outfit_index + 1) % sets.size()
    var selected: String = sets[gm_outfit_index]
    clothing_equipped.clear()
    for id in WARDROBE.available_item_ids():
        if not id.begins_with(avatar_gender + "_" + selected + "_"):
            continue
        if WARDROBE.full_set(id) and id.ends_with("_bottom"):
            continue
        clothing_owned[id] = maxi(1, int(clothing_owned.get(id, 0)))
        clothing_equipped = WARDROBE.wear(clothing_equipped, id, str(CLOTHING_CATALOG[id]["slot"]))
    if farmer_visual != null:
        farmer_visual.apply_equipment(clothing_equipped)
    refresh_character_preview()
    refresh_labels()
    save_game()

func equip_clothing(item_id: String) -> void:
    if not CLOTHING_CATALOG.has(item_id) or int(clothing_owned.get(item_id, 0)) < 1:
        return
    if not REAL_CLOTHING_MESH_IDS.has(item_id):
        message = "ชิ้นนี้ยังไม่มีโมเดล 3D จริง จึงยังสวมไม่ได้"
        refresh_labels()
        return
    var data: Dictionary = CLOTHING_CATALOG[item_id]
    if str(data["gender"]) != avatar_gender:
        message = "ไอเทมชิ้นนี้ใช้กับเพศปัจจุบันไม่ได้"
        refresh_labels()
        return
    var slot: String = str(data["slot"])
    clothing_equipped = WARDROBE.wear(clothing_equipped, item_id, slot)
    _close_inventory_item_details()
    if farmer_visual != null and farmer_visual.has_method("apply_equipment"):
        farmer_visual.apply_equipment(clothing_equipped)
    refresh_character_preview()
    var real_mesh: bool = farmer_visual != null and farmer_visual.has_method("has_equipment_mesh") and farmer_visual.has_equipment_mesh(item_id)
    message = "สวม%sแล้ว" % str(data["name"]) if real_mesh else "เลือก%sแล้ว (กำลังรอโมเดลชิ้นนี้)" % str(data["name"])
    save_game()
    refresh_labels()

func unequip_clothing(slot: String) -> void:
    if not CLOTHING_SLOTS.has(slot) or not clothing_equipped.has(slot):
        return
    clothing_equipped = WARDROBE.wear(clothing_equipped, "", slot)
    _close_inventory_item_details()
    if farmer_visual != null and farmer_visual.has_method("apply_equipment"):
        farmer_visual.apply_equipment(clothing_equipped)
    refresh_character_preview()
    message = "ถอด%sแล้ว" % str(CLOTHING_SLOT_NAMES[slot])
    save_game()
    refresh_labels()

func buy_gender_change_ticket() -> void:
    if coins < GENDER_CHANGE_CARD_PRICE:
        message = "เหรียญไม่พอซื้อบัตรเปลี่ยนเพศ"
    elif gender_change_tickets >= 999:
        message = "บัตรเปลี่ยนเพศเต็มกระเป๋าแล้ว"
    else:
        coins -= GENDER_CHANGE_CARD_PRICE
        gender_change_tickets += 1
        message = "ซื้อบัตรเปลี่ยนเพศแล้ว! กดปุ่มเปลี่ยนตัวละครเพื่อใช้"
        save_game()
        if shop_panel != null:
            shop_panel.visible = false
    refresh_labels()

func request_gender_change() -> void:
    if gender_change_tickets < 1:
        message = "ต้องมีบัตรเปลี่ยนเพศก่อน ซื้อได้ในร้านค้า"
        refresh_labels()
        return
    if work_plot >= 0:
        message = "ทำฟาร์มให้เสร็จก่อนเปลี่ยนเพศ"
        refresh_labels()
        return
    if gender_change_confirmation != null:
        var target_name: String = "ผู้ชาย" if avatar_gender == "female" else "ผู้หญิง"
        gender_change_confirmation.dialog_text = "ใช้บัตรเปลี่ยนเพศ 1 ใบ เพื่อเปลี่ยนเป็น%s?\nไอเทมเสื้อผ้าจะอยู่ในคลังเดิม แต่ชิ้นที่ใส่ไม่ได้จะถูกถอดออก" % target_name
        gender_change_confirmation.popup_centered()

func consume_gender_change_ticket() -> void:
    # Gate the actual mutation again, not only the button/menu callback.
    if gender_change_tickets < 1 or work_plot >= 0:
        return
    var target_gender: String = "male" if avatar_gender == "female" else "female"
    var previous_gender: String = avatar_gender
    var old_profile: Dictionary = character_profile.duplicate(true)
    var old_equipment: Dictionary = clothing_equipped.duplicate(true)
    var previous_preview: String = test_avatar_gender
    var previous_original: Dictionary = original_locked_profile.duplicate(true)
    avatar_gender = target_gender
    character_profile["sex"] = target_gender
    character_profile["locked"] = true
    # A ticket makes the change permanent, even when the page was in test mode.
    test_avatar_gender = ""
    original_locked_profile.clear()
    # Unequip every piece from the former gender, not just shoes.
    # Ownership stays in the bag for a future gender change.
    for worn_slot in clothing_equipped.keys():
        var worn_id: String = str(clothing_equipped[worn_slot])
        if str(CLOTHING_CATALOG.get(worn_id, {}).get("gender", "")) != target_gender:
            clothing_equipped.erase(worn_slot)
    gender_change_tickets -= 1
    if not save_game():
        avatar_gender = previous_gender
        character_profile = old_profile
        clothing_equipped = old_equipment
        test_avatar_gender = previous_preview
        original_locked_profile = previous_original
        gender_change_tickets += 1
        message = "บันทึกเซฟไม่สำเร็จ จึงยังไม่ได้ใช้บัตร"
        refresh_labels()
        return
    var last_position: Vector3 = farmer.position
    var last_rotation: Vector3 = farmer.rotation
    farmer.queue_free()
    farmer_visual = null
    build_farmer()
    farmer.position = last_position
    farmer.rotation = last_rotation
    if OS.has_feature("web"):
        # The character-creation lock must follow the item-confirmed change,
        # otherwise reloading the page silently changes the gender back.
        var saved_json: String = JSON.stringify(character_profile)
        JavaScriptBridge.eval("window.localStorage.setItem('farmflex_character_v1'," + JSON.stringify(saved_json) + ")", true)
    message = "ใช้บัตรเปลี่ยนเพศสำเร็จ เป็น%sแล้ว" % ("ผู้ชาย" if avatar_gender == "male" else "ผู้หญิง")
    refresh_labels()

func buy_clothing(item_id: String) -> void:
    if not CLOTHING_CATALOG.has(item_id) or not REAL_CLOTHING_MESH_IDS.has(item_id):
        message = "ยังไม่มีโมเดลชุดนี้ จึงไม่เปิดขาย"
    elif str(CLOTHING_CATALOG[item_id].get("gender", "")) != avatar_gender:
        message = "ชุดนี้ใช้กับเพศปัจจุบันไม่ได้"
    elif int(clothing_owned.get(item_id, 0)) > 0:
        message = "มีไอเทมชิ้นนี้ในกระเป๋าแล้ว"
    else:
        var price: int = WARDROBE.shop_price(item_id)
        if price < 0:
            message = "ไอเทมนี้ยังไม่วางขาย"
        elif coins < price:
            message = "เหรียญไม่พอ ต้องทำฟาร์มและขายผลผลิตเพื่อซื้อชุด"
        else:
            coins -= price
            clothing_owned[item_id] = 1
            message = "ซื้อ%sแล้ว เปิดกระเป๋าเพื่อสวม" % str(CLOTHING_CATALOG[item_id]["name"])
            if farm_audio != null:
                farm_audio.play_effect("buy")
            save_game()
    refresh_labels()

func buy_plot_kit() -> void:
    if coins < PLOT_KIT_PRICE:
        message = "เหรียญไม่พอซื้อชุดแปลงผัก"
    elif plot_kits >= 100000:
        message = "เก็บชุดแปลงมากเกินไปแล้ว"
    else:
        coins -= PLOT_KIT_PRICE
        plot_kits += 1
        landscaping_mode = true
        tool_mode = "place_plot"
        shop_panel.visible = false
        message = "ซื้อชุดแปลงแล้ว แตะพื้นหญ้าว่างเพื่อวางได้เลย"
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
    refresh_labels()

func buy_tree_kit(index: int) -> void:
    if index < 0 or index >= TREE_VARIANTS.size():
        return
    if coins < int(TREE_PRICES[index]):
        message = "เหรียญไม่พอซื้อต้นกล้า"
    elif int(tree_kits[index]) >= 100000:
        message = "เก็บต้นกล้ามากเกินไปแล้ว"
    else:
        coins -= int(TREE_PRICES[index])
        tree_kits[index] = int(tree_kits[index]) + 1
        selected_tree = index
        landscaping_mode = true
        tool_mode = "plant_tree"
        shop_panel.visible = false
        message = "ซื้อต้น%sแล้ว แตะพื้นหญ้าที่ว่างเพื่อปลูก" % TREE_NAMES[index]
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
    refresh_labels()

func buy_decor_kit(index: int) -> void:
    if index < 0 or index >= DECOR_NAMES.size():
        return
    if coins < int(DECOR_PRICES[index]):
        message = "เหรียญไม่พอซื้อ%s" % DECOR_NAMES[index]
    elif int(decor_kits[index]) >= 100000:
        message = "เก็บของตกแต่งเกินจำนวนสูงสุดแล้ว"
    else:
        coins -= int(DECOR_PRICES[index])
        decor_kits[index] = int(decor_kits[index]) + 1
        selected_decor = index
        landscaping_mode = true
        tool_mode = "place_decor"
        shop_panel.visible = false
        message = "ซื้อ%sแล้ว! แตะที่ดินที่ปลดล็อกเพื่อวาง" % DECOR_NAMES[index]
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
    refresh_labels()

func toggle_gm_construction() -> void:
    if not GM_TEST_MODE:
        return
    gm_build_panel.visible = not gm_build_panel.visible
    if gm_build_panel.visible:
        gm_panel.visible = false
        shop_panel.visible = false
        bag_panel.visible = false
        _gm_select_category(gm_build_category)

func _gm_select_category(category: String) -> void:
    if not GM_TEST_MODE or not GM_PROPS.GROUPS.has(category) or gm_build_grid == null:
        return
    gm_build_category = category
    var count: int = 0
    for key in gm_build_category_buttons.keys():
        gm_build_category_buttons[key].modulate = Color("#dec5a2") if str(key) == category else Color.WHITE
    for key in gm_build_item_buttons.keys():
        var button: Button = gm_build_item_buttons[key]
        button.visible = GM_PROPS.GROUPS[category].has(str(key))
        button.disabled = not GM_PROPS.exists(str(key))
        button.tooltip_text = "พร้อมวาง" if not button.disabled else "ยังไม่พบ FBX ใน assets/gm_models/"
        if button.visible and not button.disabled:
            count += 1
    gm_build_description.text = "%s • นำเข้าแล้ว %d/%d แบบ" % [GM_PROPS.GROUP_LABELS[category], count, GM_PROPS.GROUPS[category].size()]

func _gm_select_asset(name: String) -> void:
    if not GM_TEST_MODE or not GM_PROPS.exists(name):
        message = "ไม่มีไฟล์ต้นฉบับ: " + name + ".fbx"
        refresh_labels()
        return
    gm_selected_asset = name
    _gm_set_build_mode("place")

func _gm_scale_changed(value: float) -> void:
    gm_scale_value = clampf(value, 0.1, 10.0)

func _gm_rotation_changed(value: float) -> void:
    gm_rotation_deg = value

func _gm_set_build_mode(mode: String) -> void:
    if not GM_TEST_MODE or mode not in ["place", "move", "rotate", "delete", "stop"]:
        return
    if mode == "stop":
        gm_build_mode = ""
        gm_target_index = -1
        gm_build_panel.visible = false
        message = "GM: หยุดแก้ไขแมพแล้ว"
        refresh_labels()
        return
    if mode == "place" and (gm_selected_asset.is_empty() or not GM_PROPS.exists(gm_selected_asset)):
        message = "เลือกไฟล์โมเดลที่นำเข้าแล้วก่อน"
        refresh_labels()
        return
    gm_build_mode = mode
    gm_target_index = -1
    gm_build_panel.visible = false
    message = {"place":"แตะพื้นเพื่อวาง","move":"แตะวัตถุ แล้วแตะจุดใหม่",
        "rotate":"แตะวัตถุเพื่อหมุน 15 องศา","delete":"แตะวัตถุเพื่อลบ"}[mode]
    refresh_labels()

func _gm_spawn_prop(entry: Dictionary) -> Node3D:
    var obj: Node3D = GM_PROPS.create_prop(str(entry["name"]))
    if obj == null:
        return null
    obj.name = "GM_" + str(entry["name"])
    add_child(obj)
    obj.position = Vector3(float(entry["x"]), 0.0, float(entry["z"]))
    obj.rotation_degrees.y = float(entry["rotation"])
    obj.scale = Vector3.ONE * float(entry["scale"])
    return obj

func _gm_rebuild_props() -> void:
    for node in gm_prop_nodes:
        if node != null and is_instance_valid(node):
            node.queue_free()
    gm_prop_nodes.clear()
    for entry in gm_placed_props:
        gm_prop_nodes.append(_gm_spawn_prop(entry))

func _gm_map_action(pixel: Vector2) -> void:
    if not GM_TEST_MODE or gm_build_mode.is_empty():
        return
    var pos: Vector3 = _ground_at(pixel)
    if not is_finite(pos.x) or pos.x < WORLD_MIN or pos.x >= WORLD_MAX or pos.z < WORLD_MIN or pos.z >= WORLD_MAX:
        return
    if gm_build_mode == "place":
        if not GM_PROPS.exists(gm_selected_asset) or gm_placed_props.size() >= 500:
            return
        var entry: Dictionary = {"name":gm_selected_asset,"x":pos.x,"z":pos.z,
            "rotation":gm_rotation_deg,"scale":gm_scale_value}
        var obj: Node3D = _gm_spawn_prop(entry)
        if obj == null:
            message = "โมเดล FBX นำเข้าไม่สำเร็จ"
            refresh_labels()
            return
        gm_placed_props.append(entry)
        gm_prop_nodes.append(obj)
        message = "วาง " + gm_selected_asset + " แล้ว"
    elif gm_build_mode == "move" and gm_target_index >= 0:
        gm_placed_props[gm_target_index]["x"] = pos.x
        gm_placed_props[gm_target_index]["z"] = pos.z
        var obj: Node3D = gm_prop_nodes[gm_target_index]
        if obj != null and is_instance_valid(obj):
            obj.position = pos
        gm_target_index = -1
        message = "ย้ายวัตถุแล้ว"
    else:
        var best: int = -1
        var distance: float = 2.8
        for i in range(gm_placed_props.size()):
            var item: Dictionary = gm_placed_props[i]
            var d: float = Vector2(float(item["x"])-pos.x,float(item["z"])-pos.z).length()
            if d < distance:
                best = i
                distance = d
        if best < 0:
            message = "ไม่พบวัตถุ GM ใกล้จุดที่แตะ"
            refresh_labels()
            return
        match gm_build_mode:
            "move":
                gm_target_index = best
                message = "เลือกแล้ว แตะตำแหน่งใหม่เพื่อย้าย"
                refresh_labels()
                return
            "rotate":
                gm_placed_props[best]["rotation"] = fposmod(float(gm_placed_props[best]["rotation"])+15.0,360.0)
                if gm_prop_nodes[best] != null and is_instance_valid(gm_prop_nodes[best]):
                    gm_prop_nodes[best].rotation_degrees.y = float(gm_placed_props[best]["rotation"])
                message = "หมุนวัตถุแล้ว"
            "delete":
                if gm_prop_nodes[best] != null and is_instance_valid(gm_prop_nodes[best]):
                    gm_prop_nodes[best].queue_free()
                gm_prop_nodes.remove_at(best)
                gm_placed_props.remove_at(best)
                message = "ลบวัตถุแล้ว"
    save_game()
    refresh_labels()

func toggle_gm_panel() -> void:
    if not GM_TEST_MODE:
        if gm_panel != null:
            gm_panel.visible = false
        return
    if gm_build_panel != null:
        gm_build_panel.visible = false
    gm_panel.visible = not gm_panel.visible
    if gm_panel.visible:
        shop_panel.visible = false
        bag_panel.visible = false
        gm_coin_input.value = coins
        gm_level_input.value = farm_level

func gm_grant_coins(amount: int) -> void:
    # Never call this in a public economy. A browser-only GM switch is
    # suitable for testing, not for secure production currency.
    if not GM_TEST_MODE or amount <= 0:
        return
    coins = mini(1000000000, coins + amount)
    message = "GM TEST เติมเหรียญทดลอง %d (ยอดรวม %d)" % [amount, coins]
    save_game()
    refresh_labels()

func produce_value() -> int:
    var value: int = 0
    for i in range(CROPS.size()):
        value += int(produce[i]) * int(CROPS[i]["reward"])
    return value

func sell_produce() -> void:
    var value: int = produce_value()
    if value <= 0 or coins > 1000000000 - value:
        return
    coins += value
    produce.fill(0)
    message = "ขายผลผลิตแล้ว +%d เหรียญ" % value
    refresh_labels()
    save_game()

func gm_set_level(amount: int) -> void:
    if not GM_TEST_MODE:
        return
    farm_level = clampi(farm_level + amount, 1, MAX_FARM_LEVEL)
    farm_xp = 0
    update_plot_locks()
    refresh_labels()
    save_game()

func gm_set_money() -> void:
    if not GM_TEST_MODE:
        return
    coins = clampi(int(gm_coin_input.value), 0, 1000000000)
    refresh_labels()
    save_game()

func gm_set_exact_level() -> void:
    if not GM_TEST_MODE:
        return
    farm_level = clampi(int(gm_level_input.value), 1, MAX_FARM_LEVEL)
    farm_xp = 0
    update_plot_locks()
    refresh_labels()
    save_game()

func gm_change_gender(gender: String) -> void:
    if not GM_TEST_MODE or bool(character_profile.get("locked", false)) or gender not in ["male", "female"] or gender == avatar_gender or work_plot >= 0:
        return
    avatar_gender = gender
    for worn_slot in clothing_equipped.keys():
        var worn_id: String = str(clothing_equipped[worn_slot])
        if str(CLOTHING_CATALOG.get(worn_id, {}).get("gender", "")) != gender:
            clothing_equipped.erase(worn_slot)
    var old_position: Vector3 = farmer.position
    var old_rotation: Vector3 = farmer.rotation
    farmer.queue_free()
    farmer_visual = null
    build_farmer()
    farmer.position = old_position
    farmer.rotation = old_rotation
    refresh_labels()
    save_game()

func buy_seed(index: int) -> void:
    var price: int = int(CROPS[index]["price"])
    if coins >= price:
        coins -= price
        seeds[index] = int(seeds[index])+1
        message = "ซื้อเมล็ดพันธุ์สำเร็จ"
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
    else:
        message = "เงินไม่พอ"
    refresh_labels()

func buy_feed() -> void:
    if coins >= 35:
        coins -= 35
        feed += 5
        message = "ซื้ออาหารหมูสำเร็จ"
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
    else:
        message = "เงินไม่พอ"
    refresh_labels()

func buy_pen() -> void:
    if pens >= MAX_PENS:
        message = "ขยายคอกครบ %d คอกแล้ว" % MAX_PENS
    elif not is_land_owned(pen_locations[pens] + Vector3(3.4,0,3.4)) or not is_land_owned(pen_locations[pens] - Vector3(3.4,0,3.4)):
        message = "ปลดล็อกที่ดินด้านขวาก่อนขยายคอก"
    elif coins < pen_price():
        message = "เหรียญไม่พอสำหรับขยายคอก"
    else:
        var cost: int = pen_price()
        coins -= cost
        pens += 1
        rebuild_livestock()
        message = "ขยายคอกหมูสำเร็จ! มีพื้นที่เลี้ยงได้ %d ตัว" % (pens*PEN_CAPACITY)
        if farm_audio != null:
            farm_audio.play_effect("buy")
        save_game()
    refresh_labels()

func buy_pig() -> void:
    if pigs >= pens*PEN_CAPACITY:
        message = "คอกเต็มแล้ว! ขยายคอกเพิ่มก่อนซื้อหมู"
    elif coins < PIG_PRICE:
        message = "เหรียญไม่พอสำหรับซื้อลูกหมู"
    else:
        coins -= PIG_PRICE
        pigs += 1
        rebuild_livestock()
        message = "มีลูกหมูตัวใหม่แล้ว! ตอนนี้เลี้ยง %d ตัว" % pigs
        if farm_audio != null:
            farm_audio.play_effect("pig")
        save_game()
    refresh_labels()

func give_feed() -> void:
    if feed <= 0:
        message = "อาหารหมูหมดแล้ว"
    else:
        feed -= 1
        message = "ให้อาหารหมูแล้ว"
        if farm_audio != null:
            farm_audio.play_effect("pig")
        save_game()
    refresh_labels()

func snapshot() -> Dictionary:
    var free_cells: Array = []
    for i in range(FARM_ROWS * FARM_COLUMNS, plots.size()):
        var cell: Dictionary = plots[i].duplicate(true)
        cell["x"] = plot_places[i].x
        cell["z"] = plot_places[i].z
        free_cells.append(cell)
    return {
        "coins": coins,
        "land_grid": 2,
        "produce": produce.duplicate(),
        # Never overwrite a player's committed avatar choice during previews.
        "avatar_gender": str(original_locked_profile.get("sex", avatar_gender)) if not test_avatar_gender.is_empty() else avatar_gender,
        "character_profile": original_locked_profile.duplicate(true) if not test_avatar_gender.is_empty() else character_profile.duplicate(true),
        "gender_change_tickets": gender_change_tickets,
        "wardrobe_market_v1": true,
        "clothing_owned": clothing_owned.duplicate(true),
        "clothing_equipped": clothing_equipped.duplicate(true),
        "feed": feed,
        "pigs": pigs,
        "pens": pens,
        "farm_level": farm_level,
        "farm_xp": farm_xp,
        "plot_kits": plot_kits,
        "tree_kits": tree_kits.duplicate(),
        "wood": wood,
        "extra_plots": free_cells,
        "placed_trees": placed_trees_data.duplicate(true),
        "removed_trees": removed_trees.duplicate(),
        "unlocked_zones": unlocked_zones.duplicate(),
        "decor_kits": decor_kits.duplicate(),
        "gm_placed_props": gm_placed_props.duplicate(true),
        "placed_decor": placed_decor_data.duplicate(true),
        "seeds": seeds.duplicate(),
        "plots": plots.slice(0, FARM_ROWS * FARM_COLUMNS).duplicate(true)
    }

func _apply_snapshot(state: Dictionary) -> void:
    coins = int(state["coins"])
    produce = state.get("produce", [0,0,0,0,0,0]).duplicate()
    var restored_gender: String = str(state.get("avatar_gender", "female"))
    var previous_gender: String = avatar_gender
    avatar_gender = restored_gender
    character_profile = state.get("character_profile", {}).duplicate(true)
    gender_change_tickets = int(state.get("gender_change_tickets", 0))
    clothing_owned = WARDROBE.migrate_inventory(state.get("clothing_owned", {}))
    clothing_equipped = WARDROBE.restore_equipped(state.get("clothing_equipped", {}), clothing_owned, restored_gender)
    if farmer != null:
        if previous_gender != restored_gender:
            var old_position: Vector3 = farmer.position
            var old_rotation: Vector3 = farmer.rotation
            farmer.queue_free()
            farmer_visual = null
            build_farmer()
            farmer.position = old_position
            farmer.rotation = old_rotation
        elif farmer_visual != null and farmer_visual.has_method("apply_equipment"):
            farmer_visual.apply_equipment(clothing_equipped)
    feed = int(state["feed"])
    pigs = int(state["pigs"])
    pens = int(state["pens"])
    farm_level = int(state.get("farm_level", 1))
    farm_xp = int(state.get("farm_xp", 0))
    plot_kits = int(state.get("plot_kits", 0))
    tree_kits = state.get("tree_kits", [0, 0, 0, 0, 0]).duplicate()
    wood = int(state.get("wood", 0))
    saved_extra_plots = state.get("extra_plots", []).duplicate(true)
    placed_trees_data = state.get("placed_trees", []).duplicate(true)
    removed_trees = state.get("removed_trees", []).duplicate()
    unlocked_zones = state.get("unlocked_zones", STARTER_ZONES.duplicate()).duplicate()
    decor_kits = state.get("decor_kits", [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]).duplicate()
    placed_decor_data = state.get("placed_decor", []).duplicate(true)
    gm_placed_props = state.get("gm_placed_props", []).duplicate(true)
    seeds = state["seeds"].duplicate()
    plots = state["plots"].duplicate(true)

func _set_save_indicator(label_text: String, is_good: bool) -> void:
    save_status_text = label_text
    save_status_ok = is_good
    _refresh_save_indicator()

func _refresh_save_indicator() -> void:
    if save_status_label == null:
        return
    save_status_label.text = save_status_text
    save_status_label.add_theme_color_override("font_color", Color("#317454") if save_status_ok else Color("#a46b3e"))
    if bag_save_status != null:
        bag_save_status.text = save_status_text + " (เฉพาะเครื่องนี้)"

func load_save() -> void:
    plots.clear()
    for i in range(FARM_ROWS*FARM_COLUMNS):
        plots.append({})
    var data: Dictionary = SAVE_DATA.load_from(SAVE)
    if not data.is_empty():
        _apply_snapshot(data)
        _set_save_indicator("โหลดเซฟแล้ว", true)
        return
    if FileAccess.file_exists(SAVE):
        var old_data: Dictionary = SAVE_DATA.load_from(SAVE_DATA.PREVIOUS)
        if not old_data.is_empty():
            _apply_snapshot(old_data)
            _set_save_indicator("กู้เซฟเก่าแล้ว", true)
            return
        _set_save_indicator("เซฟอ่านไม่ได้", false)
    else:
        _set_save_indicator("ยังไม่มีเซฟ", false)

func save_game() -> bool:
    var okay: bool = SAVE_DATA.save_to(SAVE, snapshot())
    if okay:
        if OS.has_feature("web") and not OS.is_userfs_persistent():
            _set_save_indicator("เซฟชั่วคราว", false)
        else:
            _set_save_indicator("บันทึกแล้ว", true)
    else:
        _set_save_indicator("เซฟไม่สำเร็จ", false)
    return okay

func export_save_backup() -> void:
    var package_data: Dictionary = SAVE_DATA.package(snapshot())
    var data_text: String = JSON.stringify(package_data, "  ")
    var filename: String = "HappyFarm_Save_%d.json" % int(Time.get_unix_time_from_system())
    if OS.has_feature("web"):
        # Called synchronously from the inventory backup button.
        JavaScriptBridge.download_buffer(data_text.to_utf8_buffer(), filename, "application/json")
        message = "ตรวจสอบไฟล์เซฟในรายการดาวน์โหลดของเบราว์เซอร์"
    else:
        var native_path: String = "user://" + filename
        var file: FileAccess = FileAccess.open(native_path, FileAccess.WRITE)
        if file != null:
            file.store_string(data_text)
            file.close()
            message = "สำรองเซฟไว้ที่ " + native_path
        else:
            message = "ไม่สามารถสร้างไฟล์สำรองได้"
    refresh_labels()

func request_import_backup() -> void:
    if work_plot >= 0 or work_time > 0.0:
        message = "รอชาวสวนทำงานเสร็จก่อนนำเข้าเซฟ"
        refresh_labels()
        return
    if not OS.has_feature("web"):
        message = "การนำเข้าเซฟรองรับ Chrome และ Safari เวอร์ชันเว็บ"
        refresh_labels()
        return
    # Fixed JavaScript source; selected file content is never evaluated as code.
    JavaScriptBridge.eval("""
(function () {
  var picker = document.createElement('input');
  picker.type = 'file';
  picker.accept = '.json,application/json';
  picker.style.display = 'none';
  document.body.appendChild(picker);
  picker.onchange = function () {
    var file = picker.files && picker.files[0];
    if (!file) { picker.remove(); return; }
    if (file.size > 524288) {
      window.happyFarmReceiveSave('__HF_TOO_LARGE__');
      picker.remove();
      return;
    }
    var reader = new FileReader();
    reader.onload = function () {
      window.happyFarmReceiveSave(String(reader.result || ''));
      picker.remove();
    };
    reader.onerror = function () {
      window.happyFarmReceiveSave('__HF_READ_ERROR__');
      picker.remove();
    };
    reader.readAsText(file, 'UTF-8');
  };
  picker.click();
})();
""", true)

func _on_browser_import(args: Array) -> void:
    if args.is_empty():
        return
    var input_text: String = str(args[0])
    if input_text == "__HF_TOO_LARGE__":
        message = "ไฟล์ใหญ่เกิน 512 KB"
        refresh_labels()
        return
    if input_text == "__HF_READ_ERROR__":
        message = "อ่านไฟล์เซฟไม่สำเร็จ"
        refresh_labels()
        return
    if input_text.to_utf8_buffer().size() > SAVE_DATA.MAX_BYTES:
        message = "ไฟล์เซฟมีขนาดใหญ่เกินไป"
        refresh_labels()
        return
    var state: Dictionary = SAVE_DATA.normalize(JSON.parse_string(input_text))
    if state.is_empty():
        message = "ไฟล์ไม่ถูกต้องหรือไม่ใช่เซฟ Happy Farm"
        refresh_labels()
        return
    pending_restore = state
    var total: int = 0
    for value in state["seeds"]:
        total += int(value)
    restore_confirm.dialog_text = "ข้อมูลปัจจุบันในเครื่องนี้จะถูกแทนที่\n\nไฟล์ใหม่: %d เหรียญ / %d ซองเมล็ด\n\nแนะนำให้ดาวน์โหลดเซฟเดิมก่อน" % [state["coins"], total]
    restore_confirm.popup_centered(Vector2i(440, 215))

func _confirm_import_backup() -> void:
    if pending_restore.is_empty():
        return
    if work_plot >= 0 or work_time > 0.0:
        message = "รอชาวสวนทำงานเสร็จก่อนนำเข้าเซฟ"
        refresh_labels()
        return
    var to_restore: Dictionary = pending_restore.duplicate(true)
    pending_restore.clear()
    _apply_snapshot(to_restore)
    if not is_land_owned(farmer.position):
        farmer.position = Vector3(-1,0,7.8)
    _refresh_land_zones()
    update_plot_locks()
    rebuild_livestock()
    _rebuild_placed_world()
    if placement_preview != null:
        placement_preview.visible = false
    for i in range(grow_stages.size()):
        grow_stages[i] = -1
    refresh_plants()
    bag_panel.visible = false
    shop_panel.visible = false
    if save_game():
        message = "นำเข้าเซฟสำเร็จ! ตรวจสอบเงิน แปลง และกระเป๋าได้เลย"
    else:
        message = "นำเข้าข้อมูลแล้ว แต่เขียนเซฟในเครื่องไม่สำเร็จ"
    refresh_labels()
