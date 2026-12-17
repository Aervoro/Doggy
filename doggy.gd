extends Node

var overlay_layer: CanvasLayer = null
var overlay: Control = null

func _ready() -> void:
	print("[Doggy] mod loaded")
	call_deferred("_install")

func _install() -> void:
	await get_tree().process_frame
	overlay_layer = CanvasLayer.new()
	overlay_layer.name = "DoggyLayer"
	overlay_layer.layer = 128
	get_tree().get_root().add_child.call_deferred(overlay_layer)
	await get_tree().process_frame
	overlay = DoggyOverlay.new()
	overlay.name = "DoggyOverlay"
	overlay_layer.add_child(overlay)
	print("[Doggy] overlay installed, layer=", overlay_layer, " overlay=", overlay)

class DoggyOverlay extends Control:
	# --- KeyAuth gate ---
	const KEYAUTH_REQUIRED: bool = true
	const KEYAUTH_APP_NAME: String   = "Doggy"
	const KEYAUTH_OWNER_ID: String   = "RbbaYzA2GT"
	const KEYAUTH_APP_SECRET: String = "a6c6a0d55f1c8a85685b737abaaf23c630a183ec72c4ac5746d94e0f8f6ba3d6"
	const KEYAUTH_APP_VER: String    = "1.0"
	const KEYAUTH_URL: String        = "https://keyauth.win/api/1.3/"
	const KEY_CACHE_PATH: String     = "user://doggy_key.dat"

	const C_BG         = Color(0.067, 0.071, 0.078, 0.95)
	const C_PANEL      = Color(0.106, 0.114, 0.125, 1.0)
	const C_TITLE      = Color(0.055, 0.059, 0.067, 1.0)
	const C_BORDER     = Color(0.25, 0.27, 0.30, 1.0)
	const C_BORDER_HOT = Color(0.34, 0.60, 0.93, 1.0)
	const C_ACCENT     = Color(0.34, 0.60, 0.93, 1.0)
	const C_ACCENT_2   = Color(0.34, 0.60, 0.93, 1.0)
	const C_TEXT       = Color(0.90, 0.92, 0.94, 1.0)
	const C_TEXT_DIM   = Color(0.58, 0.60, 0.64, 1.0)
	const C_TAB_ACTIVE = Color(0.17, 0.18, 0.20, 1.0)
	const C_TAB_IDLE   = Color(0.10, 0.11, 0.12, 1.0)
	const C_CHECK_ON   = Color(0.34, 0.60, 0.93, 1.0)
	const C_CHECK_OFF  = Color(0.20, 0.22, 0.25, 1.0)
	const C_ROW_HOVER  = Color(0.20, 0.23, 0.28, 0.60)
	const C_SLIDER_BG  = Color(0.06, 0.07, 0.08, 1.0)
	const C_SLIDER_FILL= Color(0.34, 0.60, 0.93, 1.0)
	const C_SHADOW     = Color(0, 0, 0, 0.0)

	var cfg: Dictionary = {
		"silent_aim_enabled": false,
		"mouse_aim_lock": false,
		"esp_enabled": false,
		"show_enemies": false,
		"show_allies": false,
		"show_hp_bars": false,
		"show_names": false,
		"show_fov_circle": false,
		"show_aim_preview": false,
		"bullet_tracers": false,
		"chams_enabled": false,
		"chams_allies": false,
		"perfect_aim": false,
		"silent_aim_flash": false,
		"instant_hit": false,
		"show_skeleton": false,
		"auto_reload": false,
		"trigger_bot": false,
		"rapid_fire": false,
		"radar": false,
		"item_esp": false,
		"kill_feed": false,
		"fullbright": false,
		"speed_hack": false,
		"thirdperson": false,
		"zoom_key_enabled": false,
		"infinite_ammo": false,
		"no_reload_delay": false,
		"no_fall_damage": false,
		"noclip": false,
		"nade_tp": false,
		"damage_mult": false,
		"instant_fuse": false,
		"super_jump": false,
		"enemy_aim_ray": false,
		"free_cam": false,
		"thermal": false,
		"weapon_spam": false,
		"tp_to_target_key": false,
		"bhop": false,
		"low_grav": false,
		"auto_dodge": false,
		"rubberband": false,
		"inf_stamina": false,
		"fast_switch": false,
		"nade_spam": false,
		"dupe_nades": false,
		"melee_range": false,
		"spin_bot": false,
		"fake_death": false,
		"no_smoke": false,
		"no_flash": false,
		"no_self_flash": false,
		"xray_walls": false,
		"nade_arc": false,
		"enemy_nade_pred": false,
		"enemy_weapon_label": false,
		"loot_rarity": false,
		"spoofed_name": false,
		"emote_spam": false,
		"auto_cockback": false,
		"host_give_weapon": false,
		"host_give_mag": false,
		"host_tp_enemies": false,
		"host_kill_all": false,
		"host_set_score": false,
		"host_spawn_boom": false,
		"host_control_npcs": false,
		"host_force_end": false,
	}
	var cfg_labels: Dictionary = {
		"silent_aim_enabled": "Silent Aim",
		"esp_enabled":      "ESP",
		"show_enemies":     "Enemy Boxes",
		"show_allies":      "Ally Boxes",
		"show_hp_bars":     "HP Bars",
		"show_names":       "Names",
		"show_fov_circle":  "FOV Circle",
		"show_aim_preview": "Aim Preview",
		"mouse_aim_lock":   "Aimbot",
		"bullet_tracers":   "Bullet Tracers",
		"chams_enabled":    "Chams",
		"chams_allies":     "Chams Allies",
		"perfect_aim":      "No Recoil",
		"silent_aim_flash": "Hit Marker",
		"instant_hit":      "Instant Hit",
		"show_skeleton":    "Skeleton",
		"auto_reload":      "Auto Reload",
		"trigger_bot":      "Trigger Bot",
		"rapid_fire":       "Rapid Fire",
		"radar":            "Radar",
		"item_esp":         "Item ESP",
		"kill_feed":        "Kill Feed",
		"fullbright":       "Fullbright",
		"speed_hack":       "Speed Hack",
		"thirdperson":      "Thirdperson",
		"zoom_key_enabled": "Zoom Key",
		"infinite_ammo":    "Infinite Ammo",
		"no_reload_delay":  "Fast Reload",
		"no_fall_damage":   "No Fall Damage",
		"noclip":           "Ghost Mode",
		"nade_tp":          "Grenade TP",
		"damage_mult":      "Damage Mult",
		"instant_fuse":     "Instant Fuse",
		"super_jump":       "Super Jump",
		"enemy_aim_ray":    "Enemy Aim Lines",
		"free_cam":         "Free Cam",
		"thermal":          "Thermal",
		"weapon_spam":      "Weapon Spam",
		"tp_to_target_key": "TP To Target",
		"bhop":             "Bhop",
		"low_grav":         "Low Gravity",
		"auto_dodge":       "Auto Dodge",
		"rubberband":       "Rubberband",
		"inf_stamina":      "Infinite Stamina",
		"fast_switch":      "Fast Switch",
		"nade_spam":        "Grenade Spam",
		"dupe_nades":       "Grenade Dupe",
		"melee_range":      "Melee Range",
		"spin_bot":         "Spin Bot",
		"fake_death":       "Fake Death",
		"no_smoke":         "No Smoke",
		"no_flash":         "No Flashbang",
		"no_self_flash":    "No Muzzle Flash",
		"xray_walls":       "X-Ray Walls",
		"nade_arc":         "My Nade Arc",
		"enemy_nade_pred":  "Enemy Nade Arc",
		"enemy_weapon_label": "Enemy Weapon",
		"loot_rarity":      "Rarity Colors",
		"spoofed_name":     "Fake Name",
		"emote_spam":       "Emote Spam",
		"auto_cockback":    "Auto Cockback (shotguns/bolt)",
		"host_give_weapon": "Give Self Weapon (press hotkey)",
		"host_give_mag":    "Give Self Mag (press hotkey)",
		"host_tp_enemies":  "TP All Enemies To Me (press hotkey)",
		"host_kill_all":    "Kill All Enemies (press hotkey)",
		"host_set_score":   "Max My Score",
		"host_spawn_boom":  "Explode Target (press hotkey)",
		"host_control_npcs":"Freeze All NPCs",
		"host_force_end":   "Force End Round",
	}

	var sliders: Dictionary = {
		"aimbot_fov": {"min": 1.0, "max": 90.0, "value": 30.0, "label": "Aimbot FOV (deg)"},
		"speed_mult": {"min": 0.5, "max": 3.0, "value": 1.8, "label": "Speed multiplier"},
		"thirdperson_dist": {"min": 0.5, "max": 4.0, "value": 2.0, "label": "Thirdperson distance"},
		"dmg_mult_val":  {"min": 1.0, "max": 100.0, "value": 25.0, "label": "Damage multiplier x"},
		"jump_power":    {"min": 2.0, "max": 20.0, "value": 8.0, "label": "Jump power"},
		"grav_mult":     {"min": 0.05, "max": 1.0, "value": 0.25, "label": "Gravity scale"},
		"melee_range_mult": {"min": 1.0, "max": 10.0, "value": 3.0, "label": "Melee range x"},
		"rubberband_amp": {"min": 0.1, "max": 3.0, "value": 1.0, "label": "Rubberband amount"},
	}

	var tabs: Array = ["Aimbot", "Visuals", "Chams", "Player", "Exploits", "Troll", "Keybinds", "Host Only", "Misc"]
	var tab_toggles: Dictionary = {
		"Aimbot":   ["silent_aim_enabled", "instant_hit", "mouse_aim_lock", "trigger_bot", "rapid_fire", "perfect_aim", "silent_aim_flash", "nade_tp", "auto_dodge"],
		"Visuals":  ["esp_enabled", "show_enemies", "show_allies", "show_hp_bars", "show_names", "show_skeleton", "show_fov_circle", "show_aim_preview", "bullet_tracers", "radar", "item_esp", "kill_feed", "enemy_aim_ray", "enemy_weapon_label", "loot_rarity", "nade_arc", "enemy_nade_pred", "no_smoke", "no_flash", "no_self_flash", "xray_walls", "fullbright"],
		"Chams":    ["chams_enabled", "chams_allies", "thermal"],
		"Player":   ["speed_hack", "super_jump", "bhop", "low_grav", "rubberband", "inf_stamina", "fast_switch", "thirdperson", "zoom_key_enabled", "noclip", "free_cam", "tp_to_target_key", "auto_reload", "infinite_ammo", "no_reload_delay", "no_fall_damage"],
		"Exploits": ["damage_mult", "instant_fuse", "weapon_spam", "nade_spam", "dupe_nades", "melee_range"],
		"Troll":    ["spin_bot", "fake_death", "spoofed_name", "emote_spam"],
		"Keybinds": [],
		"Host Only":[],
		"Misc":     [],
	}
	var tab_sliders: Dictionary = {
		"Aimbot":   ["aimbot_fov"],
		"Visuals":  [],
		"Chams":    [],
		"Player":   ["speed_mult", "thirdperson_dist", "jump_power", "grav_mult", "rubberband_amp"],
		"Exploits": ["dmg_mult_val", "melee_range_mult"],
		"Troll":    [],
		"Keybinds": [],
		"Host Only":[],
		"Misc":     [],
	}
	var tab_groups: Dictionary = {
		"Aimbot":   [{"title":"Aim", "keys":["silent_aim_enabled","mouse_aim_lock","trigger_bot","rapid_fire","auto_dodge"]},
		             {"title":"Shots", "keys":["perfect_aim","silent_aim_flash","nade_tp"]}],
		"Visuals":  [{"title":"ESP", "keys":["esp_enabled","show_enemies","show_allies","show_hp_bars","show_names","show_skeleton","show_fov_circle","show_aim_preview","enemy_weapon_label"]},
		             {"title":"World", "keys":["bullet_tracers","radar","item_esp","loot_rarity","kill_feed","enemy_aim_ray","fullbright"]},
		             {"title":"Grenades", "keys":["nade_arc","enemy_nade_pred"]},
		             {"title":"Anti-Visuals", "keys":["no_smoke","no_flash","no_self_flash","xray_walls"]}],
		"Chams":    [{"title":"Chams", "keys":["chams_enabled","chams_allies","thermal"]}],
		"Player":   [{"title":"Movement", "keys":["speed_hack","super_jump","bhop","low_grav","rubberband","inf_stamina"]},
		             {"title":"View", "keys":["thirdperson","zoom_key_enabled","free_cam"]},
		             {"title":"Mobility Exploits", "keys":["noclip","tp_to_target_key"]},
		             {"title":"Weapon Handling", "keys":["fast_switch","auto_reload","auto_cockback","infinite_ammo","no_reload_delay","no_fall_damage"]}],
		"Exploits": [{"title":"Damage", "keys":["weapon_spam","melee_range"]},
		             {"title":"Grenades", "keys":["instant_fuse","nade_spam","dupe_nades"]}],
		"Troll":    [{"title":"Troll", "keys":["spin_bot","fake_death","spoofed_name","emote_spam"]}],
		"Keybinds": [],
		"Host Only":[],
		"Misc":     [],
	}
	var host_only_toggles: Array = [
		"damage_mult",
		"instant_hit",
		"host_give_weapon",
		"host_give_mag",
		"host_tp_enemies",
		"host_kill_all",
		"host_set_score",
		"host_spawn_boom",
		"host_control_npcs",
		"host_force_end",
	]
	var host_only_features: Array = [
		{"name": "True God Mode", "desc": "Requires PCK patch to humanbone — ask if you want it done."},
	]
	var keybind_rows: Array = [
		{"key": "menu_key",        "label": "Menu Toggle",        "default": KEY_INSERT},
		{"key": "panic_key",       "label": "Panic (Disable All)","default": KEY_DELETE},
		{"key": "tp_key",          "label": "TP To Target",       "default": KEY_T},
		{"key": "weapon_spam_key", "label": "Weapon Spam",        "default": KEY_B},
		{"key": "nade_spam_key",   "label": "Grenade Spam",       "default": KEY_G},
		{"key": "emote_spam_key",  "label": "Emote Spam",         "default": KEY_K},
		{"key": "zoom_key",        "label": "Zoom Hold",          "default": KEY_Z},
		{"key": "free_cam_fwd",    "label": "Free Cam Forward",   "default": KEY_W},
		{"key": "free_cam_back",   "label": "Free Cam Back",      "default": KEY_S},
	]
	var color_rows: Array = [
		{"key": "col_enemy_box",    "label": "Enemy Box"},
		{"key": "col_ally_box",     "label": "Ally Box"},
		{"key": "col_name",         "label": "Name Text"},
		{"key": "col_skeleton",     "label": "Skeleton"},
		{"key": "col_enemy_aim",    "label": "Enemy Aim Line"},
		{"key": "col_weapon_label", "label": "Weapon Label"},
		{"key": "col_chams_enemy",  "label": "Chams Enemy"},
		{"key": "col_chams_ally",   "label": "Chams Ally"},
	]
	var color_presets: Array = [
		Color(1.0, 0.25, 0.25, 1.0),  # red
		Color(1.0, 0.72, 0.18, 1.0),  # orange
		Color(1.0, 1.0, 0.25, 1.0),   # yellow
		Color(0.35, 1.0, 0.40, 1.0),  # green
		Color(0.3, 0.75, 1.0, 1.0),   # cyan
		Color(0.55, 0.45, 1.0, 1.0),  # purple
		Color(1.0, 0.45, 0.85, 1.0),  # pink
		Color(1.0, 1.0, 1.0, 1.0),    # white
	]
	var colors: Dictionary = {
		"col_enemy_box":    Color(1.0, 0.25, 0.25, 1.0),
		"col_ally_box":     Color(0.35, 1.0, 0.40, 1.0),
		"col_name":         Color(1.0, 1.0, 1.0, 1.0),
		"col_skeleton":     Color(0.3, 0.75, 1.0, 1.0),
		"col_enemy_aim":    Color(1.0, 0.72, 0.18, 1.0),
		"col_weapon_label": Color(0.3, 0.75, 1.0, 1.0),
		"col_chams_enemy":  Color(1.0, 0.25, 0.25, 1.0),
		"col_chams_ally":   Color(0.35, 1.0, 0.40, 1.0),
	}
	var aim_modes: Dictionary = {
		"silent_aim_enabled": "always",
		"mouse_aim_lock":     "hold",
	}
	var keybinds: Dictionary = {
		"menu_key":        KEY_INSERT,
		"panic_key":       KEY_DELETE,
		"tp_key":          KEY_T,
		"weapon_spam_key": KEY_B,
		"nade_spam_key":   KEY_G,
		"emote_spam_key":  KEY_K,
		"zoom_key":        KEY_Z,
		"free_cam_fwd":    KEY_W,
		"free_cam_back":   KEY_S,
	}
	var aim_toggle_states: Dictionary = {}
	var rebinding_key: String = ""
	var scroll_y: float = 0.0
	var last_content_height: float = 0.0
	var current_tab: int = 0

	var menu_open: bool = false
	var win_pos: Vector2 = Vector2(120, 120)
	var win_size: Vector2 = Vector2(520, 460)
	var dragging: bool = false
	var drag_offset: Vector2 = Vector2.ZERO
	var slider_dragging: String = ""
	var hover_widget: int = -1
	var hover_tab: int = -1
	var previous_mouse_mode: int = Input.MOUSE_MODE_CAPTURED

	var chams_mat_enemy: StandardMaterial3D = null
	var chams_mat_ally: StandardMaterial3D = null
	var chams_applied: Dictionary = {}
	var esp_cache: Dictionary = {}
	const ESP_SMOOTH: float = 0.45

	var font: Font = null
	var frame_count: int = 0
	var preview_target = null
	var shot_count: int = 0
	var last_shot_lock: String = "<never>"
	var aim_lock_log: String = "<idle>"
	var silent_flash_timer: float = 0.0
	var silent_flash_name: String = ""

	var prev_insert: bool = false
	var prev_lmb: bool = false
	var prev_delete: bool = false
	var known_alive: Dictionary = {}
	var kill_feed: Array = []
	var original_light_energies: Dictionary = {}
	var original_camera_target_offset: Vector3 = Vector3.ZERO
	var saved_camera_target_offset: bool = false
	var noclip_bone_state: Dictionary = {}
	var noclip_active: bool = false
	var free_cam_active: bool = false
	var free_cam_pos: Vector3 = Vector3.ZERO
	var free_cam_yaw: float = 0.0
	var free_cam_pitch: float = 0.0
	var free_cam_saved_parent: Node = null
	var free_cam_saved_xform: Transform3D = Transform3D.IDENTITY
	var free_cam_node: Camera3D = null
	var free_cam_prev_cam: Camera3D = null
	var death_contributors_known: Dictionary = {}
	var prev_tp_key: bool = false
	var rubberband_t: float = 0.0
	var prev_spam_nade: float = 0.0
	var prev_emote: float = 0.0
	var orig_displayname: String = ""
	var original_grav: Dictionary = {}
	var original_stamina_sent: bool = false
	var hidden_fx: Dictionary = {}
	var xray_mats: Dictionary = {}
	var silent_snap_frames: int = 0
	var silent_snap_saved_rot: Vector3 = Vector3.ZERO
	var silent_snap_pivot = null

	# KeyAuth state
	var auth_state: String = "disabled"   # disabled | checking_init | need_key | checking_license | valid | invalid | error
	var auth_message: String = ""
	var auth_session_id: String = ""
	var auth_enckey: String = ""
	var http_init: HTTPRequest = null
	var http_license: HTTPRequest = null
	var key_input: LineEdit = null
	var cached_key: String = ""

	# ---- KeyAuth 1.3 crypto helpers (AES-256-CBC, key=sha256(secret)[:32] ascii, iv=sha256(iv)[:16] ascii) ----
	func _ka_sha256_hex(s: String) -> String:
		var ctx = HashingContext.new()
		ctx.start(HashingContext.HASH_SHA256)
		ctx.update(s.to_utf8_buffer())
		var bytes = ctx.finish()
		var out: String = ""
		for b in bytes:
			out += "%02x" % b
		return out

	func _ka_pkcs7_pad(data: PackedByteArray) -> PackedByteArray:
		var pad_len: int = 16 - (data.size() % 16)
		var out: PackedByteArray = data.duplicate()
		for i in range(pad_len):
			out.append(pad_len)
		return out

	func _ka_pkcs7_unpad(data: PackedByteArray) -> PackedByteArray:
		if data.size() == 0: return data
		var pad: int = data[data.size() - 1]
		if pad <= 0 or pad > 16: return data
		return data.slice(0, data.size() - pad)

	func _ka_hex_encode(bytes: PackedByteArray) -> String:
		var s: String = ""
		for b in bytes:
			s += "%02x" % b
		return s

	func _ka_hex_decode(hex: String) -> PackedByteArray:
		var out: PackedByteArray = PackedByteArray()
		var n: int = hex.length()
		var i: int = 0
		while i + 1 < n:
			var byte_val: int = ("0x" + hex.substr(i, 2)).hex_to_int()
			out.append(byte_val)
			i += 2
		return out

	func _ka_encrypt(plain: String, iv_src: String) -> String:
		var key_ascii: String = _ka_sha256_hex(KEYAUTH_APP_SECRET).substr(0, 32)
		var iv_ascii: String  = _ka_sha256_hex(iv_src).substr(0, 16)
		var aes = AESContext.new()
		aes.start(AESContext.MODE_CBC_ENCRYPT, key_ascii.to_utf8_buffer(), iv_ascii.to_utf8_buffer())
		var padded: PackedByteArray = _ka_pkcs7_pad(plain.to_utf8_buffer())
		var ct: PackedByteArray = aes.update(padded)
		aes.finish()
		return _ka_hex_encode(ct)

	func _ka_decrypt(hex_ct: String, iv_src: String) -> String:
		var key_ascii: String = _ka_sha256_hex(KEYAUTH_APP_SECRET).substr(0, 32)
		var iv_ascii: String  = _ka_sha256_hex(iv_src).substr(0, 16)
		var aes = AESContext.new()
		aes.start(AESContext.MODE_CBC_DECRYPT, key_ascii.to_utf8_buffer(), iv_ascii.to_utf8_buffer())
		var ct: PackedByteArray = _ka_hex_decode(hex_ct)
		var pt: PackedByteArray = aes.update(ct)
		aes.finish()
		pt = _ka_pkcs7_unpad(pt)
		return pt.get_string_from_utf8()

	func _ka_random_iv() -> String:
		# 16 alphanumeric chars, matches KeyAuth SDK's `init_iv = random.choices(..., k=16)`
		var alphabet: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
		var crypto := Crypto.new()
		var raw: PackedByteArray = crypto.generate_random_bytes(16)
		var out: String = ""
		for b in raw:
			out += alphabet[b % alphabet.length()]
		return out

	func _ka_hex_str(s: String) -> String:
		# Hex-encode a UTF-8 string (how KeyAuth expects plain fields like type/name/ownerid)
		return _ka_hex_encode(s.to_utf8_buffer())

	func _ready() -> void:
		mouse_filter = Control.MOUSE_FILTER_IGNORE
		anchor_left = 0.0
		anchor_top = 0.0
		anchor_right = 1.0
		anchor_bottom = 1.0
		offset_left = 0
		offset_top = 0
		offset_right = 0
		offset_bottom = 0
		z_index = 4096
		var sf := SystemFont.new()
		sf.font_names = PackedStringArray(["Segoe UI Variable", "Segoe UI", "Inter", "Arial", "sans-serif"])
		sf.antialiasing = TextServer.FONT_ANTIALIASING_GRAY
		sf.hinting = TextServer.HINTING_NORMAL
		sf.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
		sf.force_autohinter = true
		sf.allow_system_fallback = true
		font = sf

		chams_mat_enemy = StandardMaterial3D.new()
		chams_mat_enemy.albedo_color = Color(1.0, 0.0, 0.85, 0.65)
		chams_mat_enemy.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		chams_mat_enemy.no_depth_test = true
		chams_mat_enemy.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		chams_mat_enemy.cull_mode = BaseMaterial3D.CULL_DISABLED
		chams_mat_enemy.emission_enabled = true
		chams_mat_enemy.emission = Color(1.0, 0.0, 0.85)
		chams_mat_enemy.emission_energy_multiplier = 2.2
		chams_mat_enemy.render_priority = 100
		chams_mat_enemy.disable_fog = true

		chams_mat_ally = StandardMaterial3D.new()
		chams_mat_ally.albedo_color = Color(0.1, 1.0, 1.0, 0.55)
		chams_mat_ally.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
		chams_mat_ally.no_depth_test = true
		chams_mat_ally.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
		chams_mat_ally.cull_mode = BaseMaterial3D.CULL_DISABLED
		chams_mat_ally.emission_enabled = true
		chams_mat_ally.emission = Color(0.1, 1.0, 1.0)
		chams_mat_ally.emission_energy_multiplier = 2.0
		chams_mat_ally.render_priority = 100
		chams_mat_ally.disable_fog = true

		print("[WarDogs] overlay _ready")

		_load_config()

		if KEYAUTH_REQUIRED:
			_init_keyauth()
		else:
			auth_state = "valid"

	func _process(delta: float) -> void:
		frame_count += 1
		if auth_state != "valid":
			_process_auth_gate()
			queue_redraw()
			return
		_handle_menu_toggle()
		_pump_silent_aim_flag()
		_update_preview_target()
		_apply_silent_snap()
		_apply_mouse_aim_lock()
		_apply_perfect_aim()
		_push_aimbot_fov()
		_apply_chams()
		_poll_last_shot()
		_apply_bullet_teleport()
		_apply_auto_reload()
		_apply_infinite_ammo()
		_apply_no_reload_delay()
		_apply_trigger_bot()
		_apply_rapid_fire()
		_apply_speed_hack()
		_apply_thirdperson()
		_apply_zoom_key()
		_apply_fullbright()
		_handle_panic_key()
		_update_kill_feed()
		_apply_no_fall_damage()
		_apply_noclip(delta)
		_apply_nade_tp()
		_apply_damage_mult()
		_apply_instant_fuse()
		_apply_super_jump()
		_apply_free_cam(delta)
		_apply_thermal()
		_apply_weapon_spam()
		_handle_tp_to_target_key()
		_apply_bhop()
		_apply_low_grav()
		_apply_rubberband(delta)
		_apply_inf_stamina()
		_apply_fast_switch()
		_apply_nade_spam()
		_apply_dupe_nades()
		_apply_melee_range()
		_apply_spin_bot()
		_apply_fake_death()
		_apply_no_smoke()
		_apply_no_flash()
		_apply_xray_walls()
		_apply_spoofed_name()
		_apply_emote_spam()
		_apply_auto_dodge()
		_apply_host_only_features()
		_apply_auto_cockback()
		if silent_flash_timer > 0.0:
			silent_flash_timer = max(0.0, silent_flash_timer - delta)
		if menu_open:
			_update_hover()
		queue_redraw()

	func _init_keyauth() -> void:
		mouse_filter = Control.MOUSE_FILTER_STOP
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)

		http_init = HTTPRequest.new()
		add_child(http_init)
		http_init.request_completed.connect(_on_keyauth_init_done)

		http_license = HTTPRequest.new()
		add_child(http_license)
		http_license.request_completed.connect(_on_keyauth_license_done)

		key_input = LineEdit.new()
		key_input.placeholder_text = "enter key"
		key_input.secret = true
		key_input.custom_minimum_size = Vector2(340, 32)
		key_input.mouse_filter = Control.MOUSE_FILTER_STOP
		key_input.text_submitted.connect(_on_key_submitted)
		add_child(key_input)
		key_input.hide()

		auth_state = "checking_init"
		auth_message = "contacting keyauth..."
		auth_enckey = _ka_random_iv()   # init IV (16 alphanumeric chars)
		# Matches KeyAuth 1.3 Python SDK init:
		#   type = hex("init"),   ver = enc(ver),  hash = "",
		#   enckey = enc(init_iv),  name = hex(name),  ownerid = hex(ownerid),  init_iv = plain
		var body: String = "type=%s&ver=%s&hash=&enckey=%s&name=%s&ownerid=%s&init_iv=%s" % [
			_ka_hex_str("init"),
			_ka_encrypt(KEYAUTH_APP_VER, auth_enckey),
			_ka_encrypt(auth_enckey, auth_enckey),
			_ka_hex_str(KEYAUTH_APP_NAME),
			_ka_hex_str(KEYAUTH_OWNER_ID),
			auth_enckey
		]
		var err: int = http_init.request(KEYAUTH_URL, ["Content-Type: application/x-www-form-urlencoded"], HTTPClient.METHOD_POST, body)
		if err != OK:
			auth_state = "error"
			auth_message = "init request failed: " + str(err)

	func _ka_parse(raw: String, iv: String) -> Dictionary:
		# Response is hex ciphertext we decrypt to JSON (except a few early error cases that are plain JSON)
		if raw.length() > 0 and raw[0] == "{":
			var jj = JSON.parse_string(raw)
			if typeof(jj) == TYPE_DICTIONARY: return jj
			return {}
		var plain: String = _ka_decrypt(raw, iv)
		var j = JSON.parse_string(plain)
		if typeof(j) == TYPE_DICTIONARY: return j
		return {}

	func _on_keyauth_init_done(_result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
		if code != 200:
			auth_state = "error"
			auth_message = "init http " + str(code)
			return
		var text: String = body.get_string_from_utf8()
		var j: Dictionary = _ka_parse(text, auth_enckey)
		if j.is_empty() or not j.get("success", false):
			auth_state = "error"
			auth_message = "init: " + str(j.get("message", text.substr(0, 80)))
			return
		auth_session_id = str(j.get("sessionid", ""))
		if auth_session_id == "":
			auth_state = "error"
			auth_message = "init: no sessionid"
			return

		if FileAccess.file_exists(KEY_CACHE_PATH):
			var f: FileAccess = FileAccess.open(KEY_CACHE_PATH, FileAccess.READ)
			if f != null:
				cached_key = f.get_as_text().strip_edges()
				f.close()
				if cached_key != "":
					_submit_license(cached_key)
					return
		auth_state = "need_key"
		auth_message = "enter your key"
		if key_input != null:
			key_input.text = ""
			key_input.show()
			key_input.grab_focus()

	func _on_key_submitted(text: String) -> void:
		var k: String = text.strip_edges()
		if k == "": return
		cached_key = k
		_submit_license(k)

	func _submit_license(key: String) -> void:
		auth_state = "checking_license"
		auth_message = "verifying..."
		if key_input != null: key_input.hide()
		var hwid: String = OS.get_unique_id()
		if hwid == "": hwid = "nohwid"
		# Fresh per-call IV, matches KeyAuth 1.3 Python SDK license:
		#   type=hex, key=enc, hwid=enc, sessionid=hex, name=hex, ownerid=hex, init_iv=plain
		auth_enckey = _ka_random_iv()
		var body: String = "type=%s&key=%s&hwid=%s&sessionid=%s&name=%s&ownerid=%s&init_iv=%s" % [
			_ka_hex_str("license"),
			_ka_encrypt(key, auth_enckey),
			_ka_encrypt(hwid, auth_enckey),
			_ka_hex_str(auth_session_id),
			_ka_hex_str(KEYAUTH_APP_NAME),
			_ka_hex_str(KEYAUTH_OWNER_ID),
			auth_enckey
		]
		var err: int = http_license.request(KEYAUTH_URL, ["Content-Type: application/x-www-form-urlencoded"], HTTPClient.METHOD_POST, body)
		if err != OK:
			auth_state = "error"
			auth_message = "license request failed: " + str(err)

	func _on_keyauth_license_done(_result: int, code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
		if code != 200:
			auth_state = "invalid"
			auth_message = "license http " + str(code)
			_show_key_retry()
			return
		var text: String = body.get_string_from_utf8()
		var j: Dictionary = _ka_parse(text, auth_enckey)
		if j.is_empty():
			auth_state = "invalid"
			auth_message = "bad response"
			_show_key_retry()
			return
		if j.get("success", false):
			auth_state = "valid"
			auth_message = "OK"
			var f: FileAccess = FileAccess.open(KEY_CACHE_PATH, FileAccess.WRITE)
			if f != null:
				f.store_string(cached_key)
				f.close()
			mouse_filter = Control.MOUSE_FILTER_IGNORE
			# don't touch Input.mouse_mode - let the game manage it
		else:
			auth_state = "invalid"
			auth_message = str(j.get("message", "key rejected"))
			_show_key_retry()

	func _show_key_retry() -> void:
		if key_input != null:
			key_input.text = ""
			key_input.show()
			key_input.grab_focus()
		auth_state = "need_key"

	func _process_auth_gate() -> void:
		if key_input == null: return
		var vp: Vector2 = get_viewport_rect().size
		key_input.position = Vector2(round((vp.x - key_input.custom_minimum_size.x) * 0.5), round(vp.y * 0.5))

	func _draw_auth_gate() -> void:
		var vp: Vector2 = get_viewport_rect().size
		draw_rect(Rect2(Vector2.ZERO, vp), Color(0, 0, 0, 0.88), true)
		var mw: float = 420.0
		var mh: float = 220.0
		var mx: float = round((vp.x - mw) * 0.5)
		var my: float = round((vp.y - mh) * 0.5) - 40.0
		var modal: Rect2 = Rect2(mx, my, mw, mh)
		_rounded_shadow(modal, 10, 24)
		_rounded_rect(modal, C_BG, 10, C_BORDER, 1)
		var title_sb := StyleBoxFlat.new()
		title_sb.bg_color = C_TITLE
		title_sb.corner_radius_top_left = 10
		title_sb.corner_radius_top_right = 10
		title_sb.anti_aliasing = true
		draw_style_box(title_sb, Rect2(mx, my, mw, 40))
		_rounded_rect(Rect2(mx + 16, my + 34, 48, 2), C_ACCENT, 1)
		draw_string(font, _px(Vector2(mx + 18, my + 26)), "DOGGY  //  licence", HORIZONTAL_ALIGNMENT_LEFT, -1, 16, C_TEXT)

		var state_col: Color = C_TEXT_DIM
		if auth_state == "valid": state_col = Color(0.4, 1.0, 0.5)
		elif auth_state == "invalid" or auth_state == "error": state_col = Color(1.0, 0.4, 0.4)
		elif auth_state == "checking_init" or auth_state == "checking_license": state_col = C_ACCENT_2
		draw_string(font, _px(Vector2(mx + 18, my + 70)), "status:  " + auth_state, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, state_col)
		draw_string(font, _px(Vector2(mx + 18, my + 92)), auth_message, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, C_TEXT_DIM)

		if auth_state == "need_key":
			draw_string(font, _px(Vector2(mx + 18, my + 130)), "enter your key and press ENTER", HORIZONTAL_ALIGNMENT_LEFT, -1, 12, C_TEXT_DIM)

	func _handle_menu_toggle() -> void:
		var ins_now: bool = Input.is_key_pressed(keybinds.get("menu_key", KEY_INSERT))
		if ins_now and not prev_insert:
			menu_open = not menu_open
			if menu_open:
				previous_mouse_mode = Input.get_mouse_mode()
				Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
				mouse_filter = Control.MOUSE_FILTER_STOP
			else:
				Input.set_mouse_mode(previous_mouse_mode)
				mouse_filter = Control.MOUSE_FILTER_IGNORE
		prev_insert = ins_now

	func _pump_silent_aim_flag() -> void:
		var active: bool = _is_aim_feature_on("silent_aim_enabled")
		var globals_node = get_node_or_null("/root/Globals")
		if globals_node != null:
			globals_node.set_meta("wd_silent_aim_active", active)
			globals_node.set_meta("wd_bullet_speed_mult", 50.0 if cfg["instant_hit"] else 1.0)

	func _is_aim_feature_on(key: String) -> bool:
		if not cfg.has(key) or not cfg[key]: return false
		var mode: String = aim_modes.get(key, "always")
		match mode:
			"always": return true
			"hold":
				if key == "silent_aim_enabled":
					return Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
				elif key == "mouse_aim_lock":
					return Input.is_mouse_button_pressed(MOUSE_BUTTON_XBUTTON1) or Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT)
				return false
			"toggle": return aim_toggle_states.get(key, false)
		return true

	func _apply_silent_snap() -> void:
		pass

	func _input(event: InputEvent) -> void:
		# Global key capture for rebinding — must come first and consume event
		if rebinding_key != "" and event is InputEventKey and event.pressed and not event.echo:
			if event.keycode != KEY_ESCAPE:
				keybinds[rebinding_key] = event.keycode
			rebinding_key = ""
			get_viewport().set_input_as_handled()
			return
		if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			_try_silent_snap()
		if cfg["free_cam"] and free_cam_active and event is InputEventMouseMotion:
			free_cam_yaw -= event.relative.x * 0.003
			free_cam_pitch -= event.relative.y * 0.003
			free_cam_pitch = clamp(free_cam_pitch, -1.5, 1.5)

	func _try_silent_snap() -> void:
		if not cfg["silent_aim_enabled"]: return
		if preview_target == null or not is_instance_valid(preview_target): return
		if not ("head" in preview_target) or not is_instance_valid(preview_target.head): return
		var local_human = _find_local_human()
		if local_human == null: return
		if not ("pivot" in local_human): return
		var pivot = local_human.pivot
		if pivot == null or not is_instance_valid(pivot): return
		var muzzle = _get_local_muzzle(local_human)
		var origin: Vector3 = muzzle.global_position if muzzle != null else pivot.global_position
		var target_pos: Vector3 = preview_target.head.global_position
		var saved_rot: Vector3 = pivot.rotation
		for _i in range(3):
			var dv: Vector3 = target_pos - origin
			var horiz: float = Vector2(dv.x, dv.z).length()
			pivot.rotation.y = atan2(dv.x, dv.z)
			pivot.rotation.x = atan2(dv.y, horiz)
			if muzzle != null and is_instance_valid(muzzle):
				origin = muzzle.global_position
		pivot.force_update_transform()
		call_deferred("_restore_pivot_rot", pivot, saved_rot)

	func _restore_pivot_rot(pivot, saved_rot: Vector3) -> void:
		if pivot != null and is_instance_valid(pivot):
			pivot.rotation = saved_rot
			pivot.force_update_transform()

	func _held_weapon(local_human):
		if local_human == null: return null
		for arm_name in ["armR_manager", "armL_manager"]:
			if not (arm_name in local_human): continue
			var arm = local_human.get(arm_name)
			if arm == null or not is_instance_valid(arm): continue
			if not ("attached_item" in arm): continue
			var item = arm.attached_item
			if item == null or not is_instance_valid(item): continue
			if "bullet_velocity" in item:
				return item
		return null

	const NOCLIP_BONES: Array = ["head","shoulders","midsection","hips","upper_arm_L","upper_arm_R","forearm_L","forearm_R","hand_L","hand_R","thigh_L","thigh_R","shin_L","shin_R","foot_L","foot_R"]

	func _apply_noclip(delta: float) -> void:
		var lh = _find_local_human()
		if lh == null:
			return
		if cfg["noclip"]:
			if not noclip_active:
				noclip_bone_state.clear()
				for bn in NOCLIP_BONES:
					if bn in lh:
						var b = lh.get(bn)
						if b != null and is_instance_valid(b):
							var st: Dictionary = {
								"mask": b.collision_mask if "collision_mask" in b else 0,
							}
							if "freeze_mode" in b: st["freeze_mode"] = b.freeze_mode
							if "freeze" in b: st["freeze"] = b.freeze
							noclip_bone_state[bn] = st
							if "freeze_mode" in b: b.freeze_mode = RigidBody3D.FREEZE_MODE_KINEMATIC
							if "freeze" in b: b.freeze = true
							if "collision_mask" in b: b.collision_mask = 0
				noclip_active = true
			var cam: Camera3D = get_viewport().get_camera_3d()
			if cam == null: return
			var move: Vector3 = Vector3.ZERO
			if Input.is_key_pressed(KEY_W): move -= cam.global_transform.basis.z
			if Input.is_key_pressed(KEY_S): move += cam.global_transform.basis.z
			if Input.is_key_pressed(KEY_A): move -= cam.global_transform.basis.x
			if Input.is_key_pressed(KEY_D): move += cam.global_transform.basis.x
			if Input.is_key_pressed(KEY_SPACE): move += Vector3.UP
			if Input.is_key_pressed(KEY_CTRL): move += Vector3.DOWN
			if move.length() < 0.01: return
			move = move.normalized()
			var spd: float = 8.0
			if Input.is_key_pressed(KEY_SHIFT): spd = 22.0
			var step: Vector3 = move * spd * delta
			for bn in NOCLIP_BONES:
				if bn in lh:
					var b = lh.get(bn)
					if b != null and is_instance_valid(b):
						b.global_position += step
			if "global_position" in lh:
				lh.global_position += step
		else:
			if noclip_active:
				for bn in noclip_bone_state.keys():
					if bn in lh:
						var b = lh.get(bn)
						if b != null and is_instance_valid(b):
							var st = noclip_bone_state[bn]
							if "freeze" in b and "freeze" in st: b.freeze = st["freeze"]
							if "freeze_mode" in b and "freeze_mode" in st: b.freeze_mode = st["freeze_mode"]
							if "collision_mask" in b: b.collision_mask = st["mask"]
				noclip_bone_state.clear()
				noclip_active = false

	func _apply_damage_mult() -> void:
		if not cfg["damage_mult"]: return
		var lh = _find_local_human()
		if lh == null: return
		var w = _held_weapon(lh)
		if w == null: return
		var mult: float = float(sliders["dmg_mult_val"]["value"])
		if "bullet_damage_multiplier" in w: w.bullet_damage_multiplier = mult
		if "damage" in w: w.set_meta("wd_orig_dmg", w.damage) if not w.has_meta("wd_orig_dmg") else null
		if "damage" in w: w.damage = max(float(w.damage), mult * 10.0)

	func _apply_instant_fuse() -> void:
		if not cfg["instant_fuse"]: return
		_instant_fuse_scan(get_tree().get_root())

	func _instant_fuse_scan(node: Node) -> void:
		for c in node.get_children():
			if "fuse_duration" in c and "primed" in c and "exploded" in c:
				if not c.exploded:
					c.fuse_duration = 0.35
					if "explosion_radius" in c: c.explosion_radius = max(float(c.explosion_radius), 12.0)
			if c.get_child_count() > 0:
				_instant_fuse_scan(c)

	func _apply_super_jump() -> void:
		if not cfg["super_jump"]: return
		var lh = _find_local_human()
		if lh == null: return
		var v: float = float(sliders["jump_power"]["value"])
		if "jump_linear_velocity" in lh: lh.jump_linear_velocity = v
		if "jump_power" in lh: lh.jump_power = v
		if "jump_strength" in lh: lh.jump_strength = v

	func _apply_thermal() -> void:
		if not cfg["thermal"]: return
		if chams_mat_enemy != null:
			chams_mat_enemy.albedo_color = Color(1.0, 0.25, 0.08, 1.0)
			chams_mat_enemy.emission_enabled = true
			chams_mat_enemy.emission = Color(1.0, 0.35, 0.10, 1.0)
			chams_mat_enemy.emission_energy_multiplier = 2.0

	func _apply_weapon_spam() -> void:
		if not cfg["weapon_spam"]: return
		if not Input.is_key_pressed(keybinds.get("weapon_spam_key", KEY_B)): return
		var lh = _find_local_human()
		if lh == null: return
		var w = _held_weapon(lh)
		if w == null: return
		var g = get_node_or_null("/root/Globals")
		var net = get_node_or_null("/root/Network")
		if g == null or net == null: return
		var muzzle: Vector3 = w.muzzle_point.global_position if "muzzle_point" in w else w.global_position
		var fwd: Vector3
		if preview_target != null and is_instance_valid(preview_target):
			var head_pos: Vector3 = preview_target.global_position + Vector3(0, 1.6, 0)
			if "head" in preview_target and preview_target.head != null:
				head_pos = preview_target.head.global_position
			fwd = (head_pos - muzzle).normalized()
		else:
			var cam: Camera3D = get_viewport().get_camera_3d()
			if cam == null: return
			fwd = -cam.global_transform.basis.z
		var owner_player = null
		if "player" in lh: owner_player = lh.player
		var opath: String = str(owner_player.get_path()) if owner_player != null and is_instance_valid(owner_player) else ""
		var ipath: String = str(w.get_path())
		if net.has_method("send"):
			net.send(1, g, "RPC_request_spawn_bullet", [muzzle, fwd, opath, ipath, false])

	func _handle_tp_to_target_key() -> void:
		if not cfg["tp_to_target_key"]: return
		var pressed: bool = Input.is_key_pressed(keybinds.get("tp_key", KEY_T))
		if pressed and not prev_tp_key:
			if preview_target != null and is_instance_valid(preview_target):
				var lh = _find_local_human()
				if lh != null:
					var dst: Vector3 = preview_target.global_position + Vector3(0, 0.1, 0)
					var offset: Vector3 = dst - lh.global_position
					for bn in NOCLIP_BONES:
						if bn in lh:
							var b = lh.get(bn)
							if b != null and is_instance_valid(b):
								b.global_position += offset
								if "linear_velocity" in b: b.linear_velocity = Vector3.ZERO
					lh.global_position = dst
		prev_tp_key = pressed

	func _apply_free_cam(delta: float) -> void:
		if cfg["free_cam"]:
			var cur: Camera3D = get_viewport().get_camera_3d()
			if cur == null: return
			if not free_cam_active:
				free_cam_pos = cur.global_position
				free_cam_yaw = cur.rotation.y
				free_cam_pitch = cur.rotation.x
				free_cam_prev_cam = cur
				free_cam_active = true
			var mv: Vector3 = Vector3.ZERO
			var basis: Basis = Basis(Vector3(1,0,0), free_cam_pitch) if false else Basis()
			basis = basis.rotated(Vector3.UP, free_cam_yaw).rotated(basis.rotated(Vector3.UP, free_cam_yaw).x, free_cam_pitch)
			var yaw_b: Basis = Basis().rotated(Vector3.UP, free_cam_yaw)
			var flat_fwd: Vector3 = -yaw_b.z
			var flat_right: Vector3 = yaw_b.x
			if Input.is_key_pressed(KEY_W): mv += flat_fwd
			if Input.is_key_pressed(KEY_S): mv -= flat_fwd
			if Input.is_key_pressed(KEY_A): mv -= flat_right
			if Input.is_key_pressed(KEY_D): mv += flat_right
			if Input.is_key_pressed(KEY_SPACE): mv += Vector3.UP
			if Input.is_key_pressed(KEY_CTRL): mv += Vector3.DOWN
			var spd: float = 10.0
			if Input.is_key_pressed(KEY_SHIFT): spd = 28.0
			if mv.length() > 0.01:
				free_cam_pos += mv.normalized() * spd * delta
			var look_b: Basis = Basis().rotated(Vector3.UP, free_cam_yaw)
			look_b = look_b.rotated(look_b.x, free_cam_pitch)
			cur.global_transform = Transform3D(look_b, free_cam_pos)
		else:
			free_cam_active = false

	func _apply_bhop() -> void:
		if not cfg["bhop"]: return
		if not Input.is_key_pressed(KEY_SPACE): return
		var lh = _find_local_human()
		if lh == null: return
		var on_ground: bool = true
		if "on_ground" in lh: on_ground = lh.on_ground
		elif "is_grounded" in lh: on_ground = lh.is_grounded
		elif "grounded" in lh: on_ground = lh.grounded
		if on_ground:
			if lh.has_method("jump"): lh.jump()
			elif "jump_queued" in lh: lh.jump_queued = true

	func _apply_low_grav() -> void:
		var lh = _find_local_human()
		if lh == null: return
		var target: float = float(sliders["grav_mult"]["value"]) if cfg["low_grav"] else 1.0
		for bn in ["hips", "midsection", "upper_arm_L", "upper_arm_R", "forearm_L", "forearm_R", "thigh_L", "thigh_R", "shin_L", "shin_R", "foot_L", "foot_R", "shoulders", "head"]:
			if bn in lh:
				var b = lh.get(bn)
				if b == null or not is_instance_valid(b): continue
				if not ("gravity_scale" in b): continue
				if not original_grav.has(bn): original_grav[bn] = b.gravity_scale
				if cfg["low_grav"]:
					b.gravity_scale = target
				else:
					b.gravity_scale = original_grav[bn]

	func _apply_rubberband(delta: float) -> void:
		if not cfg["rubberband"]: return
		if noclip_active: return
		var lh = _find_local_human()
		if lh == null: return
		rubberband_t += delta * 12.0
		var amp: float = float(sliders["rubberband_amp"]["value"])
		var off: Vector3 = Vector3(sin(rubberband_t) * amp, 0.0, cos(rubberband_t * 1.3) * amp)
		if "global_position" in lh: lh.global_position += off * delta

	func _apply_inf_stamina() -> void:
		if not cfg["inf_stamina"]: return
		var lh = _find_local_human()
		if lh == null: return
		for n in ["stamina", "sprint_stamina", "endurance", "wind"]:
			if n in lh: lh.set(n, 999.0)
		if "player" in lh and lh.player != null:
			for n in ["stamina", "sprint_stamina"]:
				if n in lh.player: lh.player.set(n, 999.0)

	func _apply_fast_switch() -> void:
		if not cfg["fast_switch"]: return
		var lh = _find_local_human()
		if lh == null: return
		for arm_name in ["armR_manager", "armL_manager"]:
			if not (arm_name in lh): continue
			var arm = lh.get(arm_name)
			if arm == null or not is_instance_valid(arm): continue
			for n in ["switch_time", "attach_time", "detach_time", "swap_time", "animation_speed"]:
				if n in arm: arm.set(n, 0.01 if n != "animation_speed" else 20.0)

	func _apply_nade_spam() -> void:
		if not cfg["nade_spam"]: return
		if not Input.is_key_pressed(keybinds.get("nade_spam_key", KEY_G)): return
		var now: float = float(Time.get_ticks_msec()) / 1000.0
		if now - prev_spam_nade < 0.6: return
		prev_spam_nade = now
		var lh = _find_local_human()
		if lh == null: return
		if lh.has_method("primary_item_action"): lh.primary_item_action()
		elif "primary_action" in lh: lh.primary_action = true

	func _apply_dupe_nades() -> void:
		if not cfg["dupe_nades"]: return
		_dupe_nades_scan(get_tree().get_root())

	func _dupe_nades_scan(node: Node) -> void:
		for c in node.get_children():
			if "fuse_duration" in c and "primed" in c and "exploded" in c and "fuse_timer" in c:
				if c.primed and not c.exploded and "fuse_timer" in c:
					var ft = c.fuse_timer
					if ft != null and is_instance_valid(ft) and "time_left" in ft and ft.time_left > 0 and ft.time_left < 0.4:
						ft.wait_time = c.fuse_duration
						ft.start(c.fuse_duration)
			if c.get_child_count() > 0:
				_dupe_nades_scan(c)

	func _apply_melee_range() -> void:
		if not cfg["melee_range"]: return
		var lh = _find_local_human()
		if lh == null: return
		var w = _held_weapon(lh)
		if w == null:
			for arm_name in ["armR_manager", "armL_manager"]:
				if not (arm_name in lh): continue
				var arm = lh.get(arm_name)
				if arm == null or not is_instance_valid(arm): continue
				if not ("attached_item" in arm): continue
				var it = arm.attached_item
				if it == null or not is_instance_valid(it): continue
				var mult: float = float(sliders["melee_range_mult"]["value"])
				for n in ["range", "attack_range", "reach", "hit_range"]:
					if n in it:
						if not it.has_meta("wd_orig_" + n): it.set_meta("wd_orig_" + n, it.get(n))
						it.set(n, float(it.get_meta("wd_orig_" + n)) * mult)

	func _apply_spin_bot() -> void:
		if not cfg["spin_bot"]: return
		var lh = _find_local_human()
		if lh == null: return
		if not ("pivot" in lh): return
		var p = lh.pivot
		if p == null or not is_instance_valid(p): return
		p.rotation.y += 0.6

	func _apply_fake_death() -> void:
		if not cfg["fake_death"]: return
		var lh = _find_local_human()
		if lh == null: return
		if "hips" in lh:
			var hips = lh.hips
			if hips != null and is_instance_valid(hips) and "freeze" in hips:
				hips.freeze = false
				if "gravity_scale" in hips: hips.gravity_scale = 1.0
		for bn in ["head", "shoulders", "upper_arm_L", "upper_arm_R", "forearm_L", "forearm_R"]:
			if bn in lh:
				var b = lh.get(bn)
				if b != null and is_instance_valid(b) and "angular_velocity" in b:
					b.angular_velocity = Vector3(randf_range(-6, 6), randf_range(-6, 6), randf_range(-6, 6))

	func _apply_no_smoke() -> void:
		if not cfg["no_smoke"]: return
		_no_smoke_scan(get_tree().get_root())

	func _no_smoke_scan(node: Node) -> void:
		for c in node.get_children():
			var nm: String = str(c.name).to_lower()
			if (nm.contains("smoke") or nm.contains("gas_propagule") or nm.contains("tear_gas") or nm.contains("flash_explosion")) and c is Node3D:
				if "visible" in c: c.visible = false
				if c is GPUParticles3D: c.emitting = false
				if c is CPUParticles3D: c.emitting = false
			if c.get_child_count() > 0 and c.get_child_count() < 200:
				_no_smoke_scan(c)

	func _apply_no_flash() -> void:
		if not cfg["no_flash"]: return
		var lh = _find_local_human()
		if lh != null:
			for n in ["flash_amount", "flashbang_amount", "flashed", "blind_amount", "flash_intensity", "flash_time"]:
				if n in lh: lh.set(n, 0.0)
			if "player" in lh and lh.player != null:
				for n in ["flash_amount", "flashbang_amount", "flashed", "blind_amount"]:
					if n in lh.player: lh.player.set(n, 0.0)
		var g = get_node_or_null("/root/Globals")
		if g != null:
			for n in ["flash_amount", "flashbang_amount", "flash_white"]:
				if n in g: g.set(n, 0.0)
		if cfg["no_self_flash"]:
			_no_smoke_scan(get_tree().get_root())

	func _apply_xray_walls() -> void:
		if not cfg["xray_walls"]: return

	func _apply_spoofed_name() -> void:
		var lh = _find_local_human()
		if lh == null: return
		if not ("displayname" in lh): return
		if cfg["spoofed_name"]:
			if orig_displayname == "": orig_displayname = str(lh.displayname)
			lh.displayname = "WarDog"
		else:
			if orig_displayname != "":
				lh.displayname = orig_displayname
				orig_displayname = ""

	func _apply_emote_spam() -> void:
		if not cfg["emote_spam"]: return
		if not Input.is_key_pressed(keybinds.get("emote_spam_key", KEY_K)): return
		var now: float = float(Time.get_ticks_msec()) / 1000.0
		if now - prev_emote < 0.4: return
		prev_emote = now
		var lh = _find_local_human()
		if lh == null: return
		for m in ["emote", "play_emote", "wave", "do_emote", "taunt"]:
			if lh.has_method(m):
				lh.call(m)
				break

	var prev_cockback_time: float = 0.0

	func _apply_auto_cockback() -> void:
		if not cfg["auto_cockback"]: return
		var lh = _find_local_human()
		if lh == null: return
		var w = _held_weapon(lh)
		if w == null: return
		# Bolt action / shotgun has these flags
		if not ("is_chambered_shell_active" in w and "is_shell_in_chamber" in w): return
		# Only auto-pump if we have ammo and no shell is ready
		if w.is_chambered_shell_active: return
		var has_ammo: bool = false
		if "bullets_left" in w and w.bullets_left > 0: has_ammo = true
		if not has_ammo and w.has_method("find_attachment"):
			var mag_check = w.find_attachment("magazine")
			if mag_check != null and is_instance_valid(mag_check) and "bullets_left" in mag_check and mag_check.bullets_left > 0:
				has_ammo = true
		if not has_ammo: return
		# Rate-limit so we don't RPC-flood during the pump animation
		var now: float = float(Time.get_ticks_msec()) / 1000.0
		var cooldown: float = 0.6
		if "chambering_speed" in w: cooldown = max(0.25, float(w.chambering_speed) + 0.1)
		if now - prev_cockback_time < cooldown: return
		# Figure out which arm holds the weapon and which is the off-arm
		var holding_arm = null
		var off_arm = null
		for arm_name in ["armR_manager", "armL_manager"]:
			if not (arm_name in lh): continue
			var arm = lh.get(arm_name)
			if arm == null or not is_instance_valid(arm): continue
			if "attached_item" in arm and arm.attached_item == w:
				holding_arm = arm
				var other_name = "armL_manager" if arm_name == "armR_manager" else "armR_manager"
				if other_name in lh:
					off_arm = lh.get(other_name)
				break
		if off_arm == null or not is_instance_valid(off_arm): return
		# Don't disturb an ongoing sequence
		if off_arm.has_method("is_sequence_running") and off_arm.is_sequence_running(): return
		var mag_path: String = ""
		if w.has_method("find_attachment"):
			var mag = w.find_attachment("magazine")
			if mag != null and is_instance_valid(mag): mag_path = str(mag.get_path())
		var net = get_node_or_null("/root/Network")
		if net == null or not net.has_method("send"): return
		net.send(0, w, "RPC_secondary_action_sequence", [str(off_arm.get_path()), mag_path])
		prev_cockback_time = now

	func _apply_host_only_features() -> void:
		var net = get_node_or_null("/root/Network")
		if net == null: return
		if not ("is_host" in net) or not net.is_host: return
		var lh = _find_local_human()
		if lh == null: return
		# TP all enemies: hold H
		if cfg["host_tp_enemies"] and Input.is_key_pressed(KEY_H):
			var dst: Vector3 = lh.global_position + Vector3(0, 0.1, 0)
			for h in _get_humans():
				if h == null or not is_instance_valid(h) or h == lh: continue
				var friendly: bool = ("team" in h and "team" in lh and h.team == lh.team and lh.team != 0)
				if friendly: continue
				if "global_position" in h: h.global_position = dst
				for bn in ["hips","head","shoulders","midsection"]:
					if bn in h:
						var b = h.get(bn)
						if b != null and is_instance_valid(b): b.global_position = dst
		# Kill all enemies: hold J
		if cfg["host_kill_all"] and Input.is_key_pressed(KEY_J):
			for h in _get_humans():
				if h == null or not is_instance_valid(h) or h == lh: continue
				var friendly2: bool = ("team" in h and "team" in lh and h.team == lh.team and lh.team != 0)
				if friendly2: continue
				if "is_hostage" in h and h.is_hostage: continue
				if "blood" in h: h.blood = 0.0
				if "alive" in h: h.alive = false
				if h.has_method("die"): h.die()
		# Max score
		if cfg["host_set_score"]:
			var gm = get_node_or_null("/root/GamemodeManager")
			if gm == null:
				var gmroot = get_tree().get_root().find_child("gamemode_manager", true, false)
				if gmroot != null: gm = gmroot
			if gm != null and "score" in gm: gm.score = 999999
		# Freeze NPCs: continuously zero their velocity
		if cfg["host_control_npcs"]:
			for h in _get_humans():
				if h == null or not is_instance_valid(h) or h == lh: continue
				if "player" in h and h.player != null: continue  # skip real players
				for bn in ["hips","midsection","shoulders","head","upper_arm_L","upper_arm_R","thigh_L","thigh_R"]:
					if bn in h:
						var b = h.get(bn)
						if b != null and is_instance_valid(b):
							if "linear_velocity" in b: b.linear_velocity = Vector3.ZERO
							if "angular_velocity" in b: b.angular_velocity = Vector3.ZERO
		# Force end round: single trigger — hold Y
		if cfg["host_force_end"] and Input.is_key_pressed(KEY_Y):
			var gm2 = get_tree().get_root().find_child("gamemode_manager", true, false)
			if gm2 != null:
				for m in ["end_round", "force_end_round", "finish_round", "end_match"]:
					if gm2.has_method(m):
						gm2.call(m)
						break
		# Give self weapon / mag / explode target: hotkeys, not yet implemented beyond stubs
		# (These would need Globals.spawn_object calls which only work on host, and the right item IDs.)

	func _apply_auto_dodge() -> void:
		if not cfg["auto_dodge"]: return
		var lh = _find_local_human()
		if lh == null: return
		var threatened: bool = false
		for h in _get_humans():
			if h == null or not is_instance_valid(h) or h == lh: continue
			var alive: bool = true
			if "alive" in h: alive = h.alive
			if not alive: continue
			if not ("pivot" in h and h.pivot != null): continue
			var fwd: Vector3 = -h.pivot.global_transform.basis.z
			var origin: Vector3 = h.global_position + Vector3(0, 1.6, 0)
			if "head" in h and h.head != null: origin = h.head.global_position
			var to_me: Vector3 = (lh.global_position + Vector3(0, 1.0, 0) - origin).normalized()
			if to_me.dot(fwd.normalized()) > 0.985:
				threatened = true
				break
		if threatened:
			rubberband_t += 0.5
			var amp: float = 1.0
			var off: Vector3 = Vector3(sin(rubberband_t) * amp, 0.0, cos(rubberband_t * 1.3) * amp)
			if "global_position" in lh: lh.global_position += off * 0.02

	func _apply_nade_tp() -> void:
		if not cfg["nade_tp"]: return
		if preview_target == null or not is_instance_valid(preview_target): return
		var net = get_node_or_null("/root/Network")
		if net == null: return
		var my_sid: int = 0
		if "steam_id" in net: my_sid = net.steam_id
		if my_sid == 0: return
		_nade_tp_scan(get_tree().get_root(), my_sid, preview_target.global_position)

	func _nade_tp_scan(node: Node, my_sid: int, target_pos: Vector3) -> void:
		for c in node.get_children():
			if "primed" in c and "exploded" in c and "fuse_duration" in c:
				if c.primed and not c.exploded and ("anchor" in c) and c.anchor == null:
					if c.has_meta("authority") and c.get_meta("authority") == my_sid:
						c.global_position = target_pos + Vector3(0, 0.2, 0)
						if "linear_velocity" in c: c.linear_velocity = Vector3.ZERO
						if "angular_velocity" in c: c.angular_velocity = Vector3.ZERO
			if c.get_child_count() > 0:
				_nade_tp_scan(c, my_sid, target_pos)

	func _apply_no_fall_damage() -> void:
		if not cfg["no_fall_damage"]: return
		var lh = _find_local_human()
		if lh == null: return
		var bones: Array = []
		for bn in ["head","shoulders","midsection","hips","upper_arm_L","upper_arm_R","forearm_L","forearm_R","hand_L","hand_R","thigh_L","thigh_R","shin_L","shin_R","foot_L","foot_R"]:
			if bn in lh:
				var b = lh.get(bn)
				if b != null and is_instance_valid(b) and "impact_damage_timeout" in b:
					b.impact_damage_timeout = 999999

	func _apply_infinite_ammo() -> void:
		if not cfg["infinite_ammo"]: return
		var lh = _find_local_human()
		if lh == null: return
		var w = _held_weapon(lh)
		if w == null: return
		# Only refill the MAGAZINE (not weapon.bullets_left) — the chamber cycles from the mag via
		# cycle_round(), so topping mag is enough. Writing to w.bullets_left while LMB is held can
		# race the game's can_chamber_round gate and cause runaway rapid fire (especially when ADS).
		if w.has_method("find_attachment"):
			var mag = w.find_attachment("magazine")
			if mag != null and is_instance_valid(mag):
				if "max_bullets" in mag and "bullets_left" in mag and mag.max_bullets > 0:
					if mag.bullets_left < mag.max_bullets:
						mag.bullets_left = mag.max_bullets

	func _apply_no_reload_delay() -> void:
		if not cfg["no_reload_delay"]: return
		var lh = _find_local_human()
		if lh == null: return
		var w = _held_weapon(lh)
		if w == null: return
		if "mag_insert_speed" in w: w.mag_insert_speed = 0.01
		if "chambering_speed" in w: w.chambering_speed = 0.01

	func _apply_trigger_bot() -> void:
		if not cfg["trigger_bot"]: return
		if preview_target == null or not is_instance_valid(preview_target): return
		var lh = _find_local_human()
		if lh == null: return
		if lh.has_method("primary_item_action"):
			lh.primary_item_action()

	func _apply_rapid_fire() -> void:
		if not cfg["rapid_fire"]: return
		if not Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT): return
		var lh = _find_local_human()
		if lh == null: return
		if lh.has_method("primary_item_action"):
			lh.primary_item_action()

	func _apply_speed_hack() -> void:
		var lh = _find_local_human()
		if lh == null: return
		if cfg["speed_hack"]:
			if "speed" in lh:
				lh.speed = lh.speed * sliders["speed_mult"]["value"]

	func _apply_thirdperson() -> void:
		var lh = _find_local_human()
		if lh == null: return
		if not ("camera_target" in lh): return
		var ct = lh.camera_target
		if ct == null or not is_instance_valid(ct): return
		if cfg["thirdperson"]:
			if not saved_camera_target_offset:
				original_camera_target_offset = ct.position
				saved_camera_target_offset = true
			var dist: float = sliders["thirdperson_dist"]["value"]
			ct.position = original_camera_target_offset + Vector3(0, 0.1, dist)
		else:
			if saved_camera_target_offset:
				ct.position = original_camera_target_offset
				saved_camera_target_offset = false

	func _apply_zoom_key() -> void:
		if not cfg["zoom_key_enabled"]: return
		if not Input.is_key_pressed(keybinds.get("zoom_key", KEY_Z)): return
		var player = _find_player_node()
		if player == null: return
		if "fov_override" in player:
			player.fov_override = 20.0
			if "fov_override_enabled" in player:
				player.fov_override_enabled = true

	func _find_player_node():
		var lh = _find_local_human()
		if lh != null and "player" in lh and lh.player != null:
			return lh.player
		return null

	func _apply_fullbright() -> void:
		if not cfg["fullbright"]:
			for id in original_light_energies.keys():
				var node = instance_from_id(id)
				if node != null and is_instance_valid(node):
					node.light_energy = original_light_energies[id]
			original_light_energies.clear()
			return
		var lights: Array = []
		_collect_lights_recursive(get_tree().get_root(), lights, 0)
		for l in lights:
			var id = l.get_instance_id()
			if not original_light_energies.has(id):
				original_light_energies[id] = l.light_energy
			l.light_energy = max(l.light_energy, 2.0)

	func _collect_lights_recursive(node: Node, out: Array, depth: int) -> void:
		if depth > 12: return
		if node is DirectionalLight3D or node is OmniLight3D or node is SpotLight3D:
			out.append(node)
		for child in node.get_children():
			_collect_lights_recursive(child, out, depth + 1)

	func _handle_panic_key() -> void:
		var del_now: bool = Input.is_key_pressed(keybinds.get("panic_key", KEY_DELETE))
		if del_now and not prev_delete:
			for key in cfg.keys():
				cfg[key] = false
			_save_config()
		prev_delete = del_now

	func _update_kill_feed() -> void:
		if not cfg["kill_feed"]: return
		var g = get_node_or_null("/root/Globals")
		for h in _get_humans():
			if h == null or not is_instance_valid(h): continue
			var hid: int = h.get_instance_id()
			var is_alive: bool = true
			if "alive" in h: is_alive = h.alive
			elif "blood" in h: is_alive = h.blood > 0.0
			if not known_alive.has(hid):
				known_alive[hid] = is_alive
				continue
			if known_alive[hid] == true and is_alive == false:
				var victim_nm: String = "?"
				if "displayname" in h: victim_nm = str(h.displayname)
				var killer_nm: String = "?"
				var is_self: bool = false
				if "death_contributors" in h and h.death_contributors is Array and h.death_contributors.size() > 0:
					var killer_id = h.death_contributors[-1]
					if g != null and g.has_method("get_human_by_id"):
						var kh = g.get_human_by_id(killer_id)
						if kh != null and "displayname" in kh:
							killer_nm = str(kh.displayname)
							if kh == h: is_self = true
					if killer_nm == "?" and g != null and g.has_method("get_displayname_by_id"):
						killer_nm = str(g.get_displayname_by_id(killer_id))
				var line: String
				if is_self:
					line = victim_nm + "  [self]"
				else:
					line = killer_nm + "  >  " + victim_nm
				var my_sid: int = 0
				var net = get_node_or_null("/root/Network")
				if net != null and "steam_id" in net: my_sid = net.steam_id
				var is_my_kill: bool = false
				if "death_contributors" in h and h.death_contributors is Array and h.death_contributors.size() > 0 and my_sid != 0:
					if int(h.death_contributors[-1]) == my_sid: is_my_kill = true
				kill_feed.push_front({"text": line, "time": Time.get_ticks_msec(), "mine": is_my_kill})
				if kill_feed.size() > 6:
					kill_feed.resize(6)
			known_alive[hid] = is_alive

	func _save_config() -> void:
		var out: Dictionary = {"cfg": cfg, "sliders": {}}
		for k in sliders.keys():
			out["sliders"][k] = sliders[k]["value"]
		var f: FileAccess = FileAccess.open("user://doggy_cfg.json", FileAccess.WRITE)
		if f == null: return
		f.store_string(JSON.stringify(out))
		f.close()

	func _load_config() -> void:
		if not FileAccess.file_exists("user://doggy_cfg.json"): return
		var f: FileAccess = FileAccess.open("user://doggy_cfg.json", FileAccess.READ)
		if f == null: return
		var txt: String = f.get_as_text()
		f.close()
		var j = JSON.parse_string(txt)
		if typeof(j) != TYPE_DICTIONARY: return
		var loaded_cfg = j.get("cfg", {})
		for k in loaded_cfg.keys():
			if cfg.has(k): cfg[k] = loaded_cfg[k]
		var loaded_sl = j.get("sliders", {})
		for k in loaded_sl.keys():
			if sliders.has(k): sliders[k]["value"] = float(loaded_sl[k])

	func _apply_auto_reload() -> void:
		if not cfg["auto_reload"]: return
		var local_human = _find_local_human()
		if local_human == null: return
		var w = _held_weapon(local_human)
		if w == null: return
		if not ("bullets_left" in w and "max_bullets" in w): return
		# Only kick in when EVERYTHING is empty (chamber AND mag) — so firing feels normal
		# until the real mag runs dry, then we top it back up. This is NOT infinite_ammo.
		if w.bullets_left > 0: return
		var mag = null
		if w.has_method("find_attachment"):
			mag = w.find_attachment("magazine")
		if mag != null and is_instance_valid(mag) and "bullets_left" in mag:
			if mag.bullets_left > 0: return
		# Both dry → refill the mag (not the chamber), so the next shot needs a real chamber cycle
		if mag != null and is_instance_valid(mag) and "max_bullets" in mag:
			mag.bullets_left = mag.max_bullets

	func _apply_bullet_teleport() -> void:
		if not cfg["instant_hit"]: return
		var local_human = _find_local_human()
		if local_human == null: return
		var my_player = null
		if "player" in local_human and local_human.player != null:
			my_player = local_human.player
		if preview_target == null or not is_instance_valid(preview_target): return
		if not ("head" in preview_target) or not is_instance_valid(preview_target.head): return
		var target_head_pos: Vector3 = preview_target.head.global_position
		var bullets = _collect_bullets()
		for b in bullets:
			if not is_instance_valid(b): continue
			if not ("velocity" in b): continue
			if my_player != null and "owner_player" in b and b.owner_player != my_player:
				continue
			if b.velocity.length() < 1.0: continue
			var speed: float = b.velocity.length()
			var to_tgt: Vector3 = target_head_pos - b.global_position
			if to_tgt.length() < 0.2: continue
			b.velocity = to_tgt.normalized() * max(speed, 500.0)
			b.global_position = target_head_pos - to_tgt.normalized() * 0.3

	func _apply_perfect_aim() -> void:
		if not cfg["perfect_aim"]: return
		var local_human = _find_local_human()
		if local_human == null: return
		# Kill camera shake
		if "screen_shake_offset" in local_human:
			local_human.screen_shake_offset = Vector3.ZERO
		if "screen_shake_tween" in local_human:
			var tw = local_human.screen_shake_tween
			if tw != null and is_instance_valid(tw) and tw.is_running():
				tw.stop()
		# Zero arm kick (safe: kick fields only, not aim/holding offsets)
		for arm_name in ["armR_manager", "armL_manager"]:
			if arm_name in local_human:
				var arm = local_human.get(arm_name)
				if arm != null and is_instance_valid(arm):
					for n in ["kick_amount", "kick_progress", "recoil_amount"]:
						if n in arm: arm.set(n, 0.0)
		# Zero leg kick + kill its tween — this is what makes arms fly up when shooting
		# (arm_manager.gd line 489: ik_base rotates by legL.kick_progress + legR.kick_progress)
		for leg in ["legL_manager", "legR_manager"]:
			if leg in local_human:
				var lg = local_human.get(leg)
				if lg != null and is_instance_valid(lg):
					if "kick_tween" in lg:
						var ktw = lg.kick_tween
						if ktw != null and is_instance_valid(ktw) and ktw.is_running():
							ktw.kill()
					if "kick_progress" in lg: lg.kick_progress = 0.0
		# Clamp kick_fatigue so it never builds up
		if "kick_fatigue" in local_human:
			local_human.kick_fatigue = 0.0
		# Reset shooter rotation so any kick between shots is wiped
		var w = _held_weapon(local_human)
		if w != null and is_instance_valid(w):
			if "shooter" in w and w.shooter != null and "original_shooter_rotation" in w:
				w.shooter.rotation = w.original_shooter_rotation
			if "linear_velocity" in w: w.linear_velocity = Vector3.ZERO
			if "angular_velocity" in w: w.angular_velocity = Vector3.ZERO
			if "final_accuracy" in w: w.final_accuracy = 0.0
			if "bullet_spread" in w: w.bullet_spread = 0.0
		# Zero blindfire
		if "blindfire_dir" in local_human:
			local_human.blindfire_dir = Vector2.ZERO

	func _push_aimbot_fov() -> void:
		var g = get_node_or_null("/root/Globals")
		if g == null: return
		g.set_meta("wd_aimbot_dot", cos(deg_to_rad(sliders["aimbot_fov"]["value"])))

	func _gui_input(event: InputEvent) -> void:
		if not menu_open: return
		# Rebinding hotkey: next physical key press is captured
		if rebinding_key != "" and event is InputEventKey and event.pressed:
			if event.keycode != KEY_ESCAPE:
				keybinds[rebinding_key] = event.keycode
			rebinding_key = ""
			accept_event()
			return
		if event is InputEventMouseButton:
			var mp: Vector2 = event.position
			if event.button_index == MOUSE_BUTTON_WHEEL_UP and event.pressed:
				scroll_y = max(0.0, scroll_y - 32.0)
				accept_event()
				return
			if event.button_index == MOUSE_BUTTON_WHEEL_DOWN and event.pressed:
				var max_scroll: float = max(0.0, last_content_height - (win_size.y - 160.0))
				scroll_y = min(max_scroll, scroll_y + 32.0)
				accept_event()
				return
			if event.button_index != MOUSE_BUTTON_LEFT and event.button_index != MOUSE_BUTTON_RIGHT: return
			if event.pressed:
				var title_rect: Rect2 = Rect2(win_pos, Vector2(win_size.x - 40, 56))
				var close_rect: Rect2 = Rect2(win_pos + Vector2(win_size.x - 32, 20), Vector2(16, 16))
				if event.button_index == MOUSE_BUTTON_LEFT and close_rect.has_point(mp):
					menu_open = false
					Input.set_mouse_mode(previous_mouse_mode)
					accept_event()
					return
				if event.button_index == MOUSE_BUTTON_LEFT and title_rect.has_point(mp):
					dragging = true
					drag_offset = mp - win_pos
					accept_event()
					return
				# Tabs
				var tab_y: float = win_pos.y + 56 + 12
				var tab_x: float = win_pos.x + 24
				var tab_gap: float = 18.0
				for i in range(tabs.size()):
					var tlabel: String = tabs[i].to_lower()
					var lw: float = font.get_string_size(tlabel, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
					var tr: Rect2 = Rect2(tab_x - 8, tab_y, lw + 16, 28)
					if tr.has_point(mp):
						if event.button_index == MOUSE_BUTTON_LEFT:
							current_tab = i
							scroll_y = 0.0
						accept_event()
						return
					tab_x += lw + tab_gap
				# Content clicks (hit-test via precomputed rects)
				var hit = _menu_hit_test(mp)
				if hit == null:
					dragging = false
					slider_dragging = ""
					return
				var tname: String = tabs[current_tab]
				if hit["type"] == "toggle":
					if event.button_index == MOUSE_BUTTON_LEFT:
						cfg[hit["key"]] = not cfg[hit["key"]]
						_save_config()
					elif event.button_index == MOUSE_BUTTON_RIGHT:
						if aim_modes.has(hit["key"]):
							var cur: String = aim_modes[hit["key"]]
							var nxt: String = "hold"
							match cur:
								"always": nxt = "hold"
								"hold":   nxt = "toggle"
								"toggle": nxt = "always"
							aim_modes[hit["key"]] = nxt
						elif hit["key"] in cfg:
							# right-click any toggle = cycle to "toggle mode" style on/off
							aim_toggle_states[hit["key"]] = not aim_toggle_states.get(hit["key"], false)
					accept_event()
					return
				if hit["type"] == "slider":
					if event.button_index == MOUSE_BUTTON_LEFT:
						slider_dragging = hit["key"]
						_update_slider(hit["key"], mp.x, hit["srect"])
					accept_event()
					return
				if hit["type"] == "keybind":
					if event.button_index == MOUSE_BUTTON_LEFT:
						rebinding_key = hit["key"]
					elif event.button_index == MOUSE_BUTTON_RIGHT:
						# right-click resets to default
						for kr in keybind_rows:
							if kr["key"] == hit["key"]:
								keybinds[hit["key"]] = kr["default"]
								break
					accept_event()
					return
				if hit["type"] == "color":
					var idx: int = 0
					for i in range(color_presets.size()):
						if color_presets[i].is_equal_approx(colors[hit["key"]]):
							idx = i
							break
					if event.button_index == MOUSE_BUTTON_LEFT:
						idx = (idx + 1) % color_presets.size()
					else:
						idx = (idx - 1 + color_presets.size()) % color_presets.size()
					colors[hit["key"]] = color_presets[idx]
					accept_event()
					return
			else:
				dragging = false
				slider_dragging = ""
		elif event is InputEventMouseMotion:
			if dragging:
				win_pos = event.position - drag_offset
				win_pos.x = clamp(win_pos.x, -win_size.x + 80, get_viewport_rect().size.x - 80)
				win_pos.y = clamp(win_pos.y, 0, get_viewport_rect().size.y - 40)
				accept_event()
			elif slider_dragging != "":
				# Recompute via menu hit test geometry
				var hit = _menu_hit_test(event.position, true)
				if hit != null and hit.get("type") == "slider" and hit["key"] == slider_dragging:
					_update_slider(slider_dragging, event.position.x, hit["srect"])
					accept_event()

	func _update_slider(key: String, mx: float, srect: Rect2) -> void:
		var s = sliders[key]
		var t: float = clamp((mx - srect.position.x) / srect.size.x, 0.0, 1.0)
		s["value"] = lerp(s["min"], s["max"], t)
		_save_config()

	func _update_hover() -> void:
		var mp: Vector2 = get_viewport().get_mouse_position()
		hover_widget = -1
		hover_tab = -1
		var tab_y: float = win_pos.y + 56 + 12
		var tab_x: float = win_pos.x + 24
		var tab_gap: float = 24.0
		for i in range(tabs.size()):
			var tlabel: String = tabs[i].to_lower()
			var lw: float = font.get_string_size(tlabel, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			var tr: Rect2 = Rect2(tab_x - 8, tab_y, lw + 16, 28)
			if tr.has_point(mp):
				hover_tab = i
				return
			tab_x += lw + tab_gap
		var keys: Array = tab_toggles[tabs[current_tab]]
		var row_y: float = win_pos.y + 56 + 12 + 36 + 14
		var row_h: float = 30.0
		for i in range(keys.size()):
			var rr: Rect2 = Rect2(win_pos.x + 16, row_y, win_size.x - 32, row_h - 4)
			if rr.has_point(mp):
				hover_widget = i
				return
			row_y += row_h

	func _find_local_human():
		var globals_node = get_node_or_null("/root/Globals")
		var network_node = get_node_or_null("/root/Network")
		if globals_node == null or network_node == null: return null
		if not globals_node.has_method("get_all_humans"): return null
		var my_id = 0
		if "steam_id" in network_node: my_id = network_node.steam_id
		for h in globals_node.get_all_humans():
			if h == null or not is_instance_valid(h): continue
			if "id" in h and h.id == my_id: return h
		return null

	func _get_humans() -> Array:
		var g = get_node_or_null("/root/Globals")
		if g == null or not g.has_method("get_all_humans"): return []
		return g.get_all_humans()

	func _update_preview_target() -> void:
		preview_target = null
		if not cfg["show_aim_preview"]: return
		var cam: Camera3D = get_viewport().get_camera_3d()
		if cam == null: return
		var local_human = _find_local_human()
		var my_team: int = 0
		if local_human != null and "team" in local_human:
			my_team = local_human.team
		var fwd: Vector3 = -cam.global_transform.basis.z
		var origin: Vector3 = cam.global_position
		var best = null
		var best_dot: float = cos(deg_to_rad(sliders["aimbot_fov"]["value"]))
		for h in _get_humans():
			if h == null or not is_instance_valid(h): continue
			if h == local_human: continue
			if "team" in h and my_team != 0 and h.team == my_team: continue
			if "is_hostage" in h and h.is_hostage == true: continue
			if "blood" in h and h.blood <= 0.0: continue
			if "alive" in h and h.alive == false: continue
			if not ("head" in h) or not is_instance_valid(h.head): continue
			var to_t: Vector3 = (h.head.global_position - origin).normalized()
			var d: float = fwd.dot(to_t)
			if d > best_dot:
				best_dot = d
				best = h
		preview_target = best

	func _get_local_muzzle(local_human):
		if local_human == null: return null
		for arm_name in ["armR_manager", "armL_manager"]:
			if not (arm_name in local_human): continue
			var arm = local_human.get(arm_name)
			if arm == null or not is_instance_valid(arm): continue
			if not ("attached_item" in arm): continue
			var item = arm.attached_item
			if item == null or not is_instance_valid(item): continue
			if "muzzle_point" in item and item.muzzle_point != null and is_instance_valid(item.muzzle_point):
				return item.muzzle_point
		return null

	func _apply_mouse_aim_lock() -> void:
		if not cfg["mouse_aim_lock"]:
			aim_lock_log = "<disabled>"
			return
		var mode: String = aim_modes.get("mouse_aim_lock", "hold")
		var active: bool = false
		match mode:
			"always": active = true
			"toggle": active = aim_toggle_states.get("mouse_aim_lock", false)
			"hold":   active = Input.is_mouse_button_pressed(MOUSE_BUTTON_XBUTTON1) or Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT)
		if not active:
			aim_lock_log = "<" + mode + ": not active>"
			return
		if preview_target == null or not is_instance_valid(preview_target):
			aim_lock_log = "<no target>"
			return
		var local_human = _find_local_human()
		if local_human == null:
			aim_lock_log = "<no local human>"
			return
		if not ("pivot" in local_human):
			aim_lock_log = "<no pivot prop>"
			return
		var pivot = local_human.pivot
		if pivot == null or not is_instance_valid(pivot):
			aim_lock_log = "<pivot null>"
			return
		var head = preview_target.head
		if head == null or not is_instance_valid(head):
			aim_lock_log = "<target head null>"
			return

		var target_pos: Vector3 = head.global_position
		var muzzle = _get_local_muzzle(local_human)
		var origin: Vector3 = muzzle.global_position if muzzle != null else pivot.global_position

		for _i in range(3):
			var delta_vec: Vector3 = target_pos - origin
			var horizontal: float = Vector2(delta_vec.x, delta_vec.z).length()
			pivot.rotation.y = atan2(delta_vec.x, delta_vec.z)
			pivot.rotation.x = atan2(delta_vec.y, horizontal)
			if muzzle != null and is_instance_valid(muzzle):
				origin = muzzle.global_position

		var tn: String = "?"
		if "displayname" in preview_target: tn = str(preview_target.displayname)
		var src: String = "muzzle" if muzzle != null else "eye"
		aim_lock_log = "LOCKED -> " + tn + " (" + src + ")"

	func _collect_bullets() -> Array:
		var out: Array = []
		var root = get_tree().get_root()
		_collect_bullets_recursive(root, out, 0)
		return out

	func _collect_bullets_recursive(node: Node, out: Array, depth: int) -> void:
		if depth > 12: return
		if node is Node3D and "init_velocity" in node and "velocity_divider" in node:
			out.append(node)
		for child in node.get_children():
			_collect_bullets_recursive(child, out, depth + 1)

	func _collect_enemy_meshes(local_human) -> Array:
		var out: Array = []
		var my_team: int = 0
		if local_human != null and "team" in local_human:
			my_team = local_human.team
		for h in _get_humans():
			if h == null or not is_instance_valid(h): continue
			if h == local_human: continue
			if "blood" in h and h.blood <= 0.0: continue
			if "alive" in h and h.alive == false: continue
			var their_team: int = 0
			if "team" in h: their_team = h.team
			var is_friendly: bool = (my_team != 0 and their_team == my_team)
			var meshes: Array = []
			_gather_meshes_recursive(h, meshes, 0)
			out.append({"h": h, "meshes": meshes, "friendly": is_friendly})
		return out

	func _gather_meshes_recursive(node: Node, out: Array, depth: int) -> void:
		if depth > 6: return
		if node is MeshInstance3D:
			out.append(node)
		for child in node.get_children():
			_gather_meshes_recursive(child, out, depth + 1)

	func _apply_chams() -> void:
		var want_on: bool = cfg["chams_enabled"] and cfg["esp_enabled"]
		var local_human = _find_local_human()
		var enemies = _collect_enemy_meshes(local_human) if want_on else []
		var seen: Dictionary = {}
		for entry in enemies:
			var mat = chams_mat_ally if entry["friendly"] else chams_mat_enemy
			if entry["friendly"] and not cfg["chams_allies"]: continue
			if not entry["friendly"] and not cfg["show_enemies"]: continue
			for m in entry["meshes"]:
				if not is_instance_valid(m): continue
				var id = m.get_instance_id()
				seen[id] = true
				if m.material_override != mat:
					m.material_override = mat
				chams_applied[id] = m
		var to_remove: Array = []
		for id in chams_applied.keys():
			if not seen.has(id):
				var m = chams_applied[id]
				if is_instance_valid(m):
					m.material_override = null
				to_remove.append(id)
		for id in to_remove:
			chams_applied.erase(id)

	func _poll_last_shot() -> void:
		var g = get_node_or_null("/root/Globals")
		if g == null or not g.has_meta("wd_shot_count"): return
		var c = int(g.get_meta("wd_shot_count"))
		if c != shot_count:
			shot_count = c
			var name_str: String = "<no lock>"
			if g.has_meta("wd_last_aimbot_target"):
				var t = g.get_meta("wd_last_aimbot_target")
				if t != null and is_instance_valid(t) and "displayname" in t:
					name_str = str(t.displayname)
			last_shot_lock = name_str
			if cfg["silent_aim_flash"] and cfg["silent_aim_enabled"] and name_str != "<no lock>":
				silent_flash_timer = 0.55
				silent_flash_name = name_str

	func _draw() -> void:
		if auth_state != "valid":
			_draw_auth_gate()
			return
		var cam: Camera3D = get_viewport().get_camera_3d()
		var local_human = _find_local_human()
		var humans = _get_humans()
		var enemies: int = 0
		for h in humans:
			if h == null or not is_instance_valid(h): continue
			if h == local_human: continue
			enemies += 1

		_draw_watermark()

		if cam != null and cfg["esp_enabled"]:
			_draw_fov_circle(cam)
			_draw_esp_boxes(cam, local_human, humans)

		if cam != null and cfg["bullet_tracers"]:
			_draw_tracers(cam)

		if cam != null:
			_draw_silent_debug_line(cam)

		if cam != null and cfg["item_esp"]:
			_draw_item_esp(cam, local_human)

		if cam != null and cfg["radar"]:
			_draw_radar(cam, local_human, humans)

		if cam != null and cfg["enemy_aim_ray"]:
			_draw_enemy_aim_rays(cam, local_human, humans)

		if cam != null and (cfg["nade_arc"] or cfg["enemy_nade_pred"]):
			_draw_nade_arcs(cam, local_human)

		if cfg["kill_feed"]:
			_draw_kill_feed()

		if silent_flash_timer > 0.0:
			_draw_silent_flash()

		if menu_open:
			_draw_menu()
			_draw_cursor_pointer()

	func _draw_silent_flash() -> void:
		var vp: Vector2 = get_viewport_rect().size
		var alpha: float = clamp(silent_flash_timer / 0.55, 0.0, 1.0)
		var w: float = 320.0
		var h: float = 44.0
		var x: float = (vp.x - w) * 0.5
		var y: float = vp.y * 0.28
		draw_rect(Rect2(x, y, w, h), Color(0.08, 0.09, 0.10, 0.85 * alpha), true)
		draw_rect(Rect2(x, y, w, h), Color(1.0, 0.0, 0.85, alpha), false, 2.0)
		var text: String = "SILENT HIT  ->  " + silent_flash_name
		var tw: float = font.get_string_size(text, HORIZONTAL_ALIGNMENT_LEFT, -1, 18).x
		draw_string(font, Vector2(x + (w - tw) * 0.5, y + 28), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 18, Color(1.0, 0.3, 0.95, alpha))

	func _draw_watermark() -> void:
		var vp: Vector2 = get_viewport_rect().size
		var txt: String = "doggy.gd"
		var tsize: Vector2 = font.get_string_size(txt, HORIZONTAL_ALIGNMENT_LEFT, -1, 14)
		var pad_x: float = 12.0
		var pad_y: float = 6.0
		var w: float = tsize.x + pad_x * 2 + 10.0
		var h: float = 24.0
		var x: float = vp.x - w - 12.0
		var y: float = 12.0
		# Rounded card bg
		draw_rect(Rect2(x, y, w, h), Color(0.06, 0.06, 0.07, 0.72), true)
		draw_rect(Rect2(x, y, w, h), Color(0.80, 0.22, 0.22, 0.75), false, 1.0)
		# Red accent bar
		draw_rect(Rect2(x, y, 3, h), Color(0.90, 0.26, 0.26, 1.0), true)
		# Text: white "doggy" + red ".gd"
		var tx: float = x + pad_x
		var ty: float = y + h - pad_y - 2
		draw_string(font, _px(Vector2(tx, ty)), "doggy", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.95, 0.95, 0.95, 1.0))
		var doggy_w: float = font.get_string_size("doggy", HORIZONTAL_ALIGNMENT_LEFT, -1, 14).x
		draw_string(font, _px(Vector2(tx + doggy_w, ty)), ".gd", HORIZONTAL_ALIGNMENT_LEFT, -1, 14, Color(0.95, 0.30, 0.30, 1.0))

	func _draw_cursor_pointer() -> void:
		var mp: Vector2 = get_viewport().get_mouse_position()
		# 8x8 red box centered on the cursor, 1px black outline + small hotspot dot
		var size: float = 8.0
		var r: Rect2 = Rect2(mp.x - size * 0.5, mp.y - size * 0.5, size, size)
		draw_rect(r, Color(0.0, 0.0, 0.0, 0.85), false, 2.0)
		draw_rect(r, Color(0.95, 0.20, 0.20, 1.0), true)
		draw_rect(Rect2(mp.x - 1, mp.y - 1, 2, 2), Color(1.0, 1.0, 1.0, 1.0), true)

	func _draw_fov_circle(cam: Camera3D) -> void:
		if not cfg["show_fov_circle"]: return
		var vp_size: Vector2 = get_viewport_rect().size
		var center: Vector2 = vp_size * 0.5
		var cam_fov: float = cam.fov
		var pixels_per_deg: float = vp_size.y / cam_fov
		var half_angle_deg: float = sliders["aimbot_fov"]["value"]
		var r: float = half_angle_deg * pixels_per_deg
		draw_arc(center, r, 0, TAU, 64, C_ACCENT, 1.2, true)

	func _draw_radar(cam: Camera3D, local_human, humans: Array) -> void:
		if local_human == null: return
		if not ("pivot" in local_human): return
		var pivot = local_human.pivot
		if pivot == null or not is_instance_valid(pivot): return
		var vp: Vector2 = get_viewport_rect().size
		var radius: float = 90.0
		var center: Vector2 = Vector2(vp.x - radius - 20, radius + 20)
		var scale_m: float = 0.5
		draw_circle(center, radius + 2, Color(0, 0, 0, 0.5))
		draw_circle(center, radius, Color(0.05, 0.06, 0.08, 0.85))
		draw_arc(center, radius, 0, TAU, 48, C_BORDER, 1.0, true)
		draw_arc(center, radius * 0.66, 0, TAU, 32, Color(C_BORDER.r, C_BORDER.g, C_BORDER.b, 0.3), 1.0, true)
		draw_arc(center, radius * 0.33, 0, TAU, 24, Color(C_BORDER.r, C_BORDER.g, C_BORDER.b, 0.3), 1.0, true)
		draw_line(center + Vector2(0, -5), center + Vector2(0, 5), C_BORDER, 1.0, true)
		draw_line(center + Vector2(-5, 0), center + Vector2(5, 0), C_BORDER, 1.0, true)
		var my_pos: Vector3 = local_human.global_position
		var my_yaw: float = pivot.rotation.y
		var my_team: int = 0
		if "team" in local_human: my_team = local_human.team
		for h in humans:
			if h == null or not is_instance_valid(h): continue
			if h == local_human: continue
			if "blood" in h and h.blood <= 0.0: continue
			if "alive" in h and h.alive == false: continue
			var rel: Vector3 = h.global_position - my_pos
			var rx: float = rel.x
			var rz: float = rel.z
			var rot_x: float = rx * cos(-my_yaw) - rz * sin(-my_yaw)
			var rot_z: float = rx * sin(-my_yaw) + rz * cos(-my_yaw)
			var dot_pos: Vector2 = center + Vector2(rot_x, -rot_z) * scale_m
			if dot_pos.distance_to(center) > radius - 3:
				var dir: Vector2 = (dot_pos - center).normalized()
				dot_pos = center + dir * (radius - 3)
			var their_team: int = 0
			if "team" in h: their_team = h.team
			var is_friendly: bool = (my_team != 0 and their_team == my_team)
			var is_hostage: bool = ("is_hostage" in h) and h.is_hostage == true
			var col: Color
			if is_hostage: col = Color(0.5, 1.0, 0.5)
			elif is_friendly: col = Color(0.3, 0.8, 1.0)
			else: col = Color(1.0, 0.25, 0.25)
			draw_circle(dot_pos, 3.5, Color(0, 0, 0, 0.85))
			draw_circle(dot_pos, 2.5, col)
		draw_circle(center, 3.0, Color(1.0, 0.9, 0.2))

	func _draw_item_esp(cam: Camera3D, local_human) -> void:
		var root = get_tree().get_root()
		var items: Array = []
		_collect_loose_items(root, items, 0, local_human)
		for item in items:
			if not is_instance_valid(item): continue
			var pos: Vector3 = item.global_position
			if cam.is_position_behind(pos): continue
			var dist: float = pos.distance_to(cam.global_position)
			if dist > 40.0: continue
			var sp: Vector2 = cam.unproject_position(pos)
			var label: String = "?"
			if "id" in item: label = str(item.id)
			elif "name" in item: label = str(item.name)
			var alpha: float = clamp(1.0 - (dist / 40.0), 0.3, 1.0)
			var col: Color = Color(1.0, 0.9, 0.2, alpha)
			if cfg["loot_rarity"]:
				var lower: String = label.to_lower()
				if lower.contains("rpg") or lower.contains("launcher") or lower.contains("sniper") or lower.contains("svd") or lower.contains("vsk"):
					col = Color(1.0, 0.3, 1.0, alpha)
				elif lower.contains("ak") or lower.contains("groza") or lower.contains("rifle"):
					col = Color(0.3, 0.6, 1.0, alpha)
				elif lower.contains("shotgun") or lower.contains("toz") or lower.contains("izh"):
					col = Color(1.0, 0.55, 0.15, alpha)
				elif lower.contains("grenade") or lower.contains("frag") or lower.contains("flash"):
					col = Color(0.3, 1.0, 0.4, alpha)
				elif lower.contains("pm") or lower.contains("tt") or lower.contains("revolver") or lower.contains("pistol"):
					col = Color(0.75, 0.75, 0.75, alpha)
			draw_circle(sp, 3.0, col)
			draw_string(font, _px(sp + Vector2(6, 4)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, col)

	func _collect_loose_items(node: Node, out: Array, depth: int, local_human) -> void:
		if depth > 10: return
		if node is Node3D and "bullet_velocity" in node:
			var parent = node.get_parent()
			var in_arm: bool = false
			while parent != null:
				if parent == local_human:
					in_arm = true
					break
				parent = parent.get_parent()
			if not in_arm:
				out.append(node)
		elif node is Node3D and ("max_bullets" in node) and node.get_class() == "RigidBody3D":
			out.append(node)
		for child in node.get_children():
			_collect_loose_items(child, out, depth + 1, local_human)

	func _draw_nade_arcs(cam: Camera3D, local_human) -> void:
		_arc_scan(get_tree().get_root(), cam, local_human)

	func _arc_scan(node: Node, cam: Camera3D, local_human) -> void:
		for c in node.get_children():
			if "fuse_duration" in c and "primed" in c and c is RigidBody3D:
				if not c.exploded:
					var is_mine: bool = c.has_meta("authority") and local_human != null and "player" in local_human and local_human.player != null and "steam_id" in local_human.player and c.get_meta("authority") == local_human.player.steam_id
					if (is_mine and cfg["nade_arc"]) or ((not is_mine) and cfg["enemy_nade_pred"]):
						var pos: Vector3 = c.global_position
						var vel: Vector3 = c.linear_velocity if "linear_velocity" in c else Vector3.ZERO
						var prev2: Vector2 = cam.unproject_position(pos) if not cam.is_position_behind(pos) else Vector2.ZERO
						var started: bool = not cam.is_position_behind(pos)
						var col: Color = Color(0.3, 0.9, 0.4, 0.9) if is_mine else Color(1.0, 0.4, 0.3, 0.9)
						for i in range(40):
							vel.y -= 9.8 * 0.05
							pos += vel * 0.05
							if cam.is_position_behind(pos): continue
							var p2: Vector2 = cam.unproject_position(pos)
							if started: draw_line(prev2, p2, col, 1.2, true)
							prev2 = p2
							started = true
						if started: draw_circle(prev2, 4.0, col)
			if c.get_child_count() > 0:
				_arc_scan(c, cam, local_human)

	func _draw_enemy_aim_rays(cam: Camera3D, local_human, humans: Array) -> void:
		for h in humans:
			if h == null or not is_instance_valid(h): continue
			if h == local_human: continue
			var is_alive: bool = true
			if "alive" in h: is_alive = h.alive
			if not is_alive: continue
			var origin: Vector3 = h.global_position + Vector3(0, 1.6, 0)
			if "head" in h and h.head != null and is_instance_valid(h.head):
				origin = h.head.global_position
			var fwd: Vector3 = -Vector3.FORWARD
			if "pivot" in h and h.pivot != null and is_instance_valid(h.pivot):
				fwd = -h.pivot.global_transform.basis.z
			var tip: Vector3 = origin + fwd.normalized() * 40.0
			if cam.is_position_behind(origin) and cam.is_position_behind(tip): continue
			var p1: Vector2 = cam.unproject_position(origin)
			var p2: Vector2 = cam.unproject_position(tip)
			var aiming_at_me: bool = false
			if local_human != null and "global_position" in local_human:
				var me_pos: Vector3 = local_human.global_position + Vector3(0, 1.0, 0)
				var to_me: Vector3 = (me_pos - origin).normalized()
				if to_me.dot(fwd.normalized()) > 0.95:
					aiming_at_me = true
			var base_col: Color = colors.get("col_enemy_aim", Color(1.0, 0.75, 0.25, 1.0))
			var col: Color = Color(1.0, 0.25, 0.25, 0.9) if aiming_at_me else Color(base_col.r, base_col.g, base_col.b, 0.6)
			draw_line(p1, p2, col, 1.4 if aiming_at_me else 1.0, true)

	func _draw_kill_feed() -> void:
		if kill_feed.size() == 0: return
		var vp: Vector2 = get_viewport_rect().size
		var w: float = 320.0
		var x: float = vp.x - w - 20
		var y: float = 230
		var now: int = Time.get_ticks_msec()
		for i in range(kill_feed.size()):
			var entry = kill_feed[i]
			var age_ms: int = now - int(entry["time"])
			if age_ms > 7000: continue
			var alpha: float = clamp(1.0 - float(age_ms - 5000) / 2000.0, 0.0, 1.0)
			if age_ms < 5000: alpha = 1.0
			var text: String = str(entry["text"]) if entry.has("text") else "?"
			var mine: bool = entry.has("mine") and bool(entry["mine"])
			var accent: Color = Color(1.0, 0.72, 0.18, alpha) if mine else Color(0.95, 0.30, 0.30, alpha)
			draw_rect(Rect2(x, y + i * 24, w, 22), Color(0, 0, 0, 0.72 * alpha), true)
			draw_rect(Rect2(x, y + i * 24, 3, 22), accent, true)
			draw_string(font, _px(Vector2(x + 10, y + i * 24 + 15)), text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(1, 1, 1, alpha))

	func _draw_silent_debug_line(cam: Camera3D) -> void:
		var g = get_node_or_null("/root/Globals")
		if g == null: return
		if not g.has_meta("wd_last_shot_time"): return
		var age_ms: int = Time.get_ticks_msec() - int(g.get_meta("wd_last_shot_time"))
		if age_ms > 4000: return
		if not g.has_meta("wd_last_muzzle") or not g.has_meta("wd_last_fwd"): return
		var muzzle: Vector3 = g.get_meta("wd_last_muzzle")
		var fwd: Vector3 = g.get_meta("wd_last_fwd")
		var tip: Vector3 = muzzle + fwd.normalized() * 30.0
		if cam.is_position_behind(muzzle) and cam.is_position_behind(tip):
			return
		if cam.is_position_behind(tip):
			tip = muzzle + fwd.normalized() * 0.5
		var a: float = clamp(1.0 - float(age_ms) / 1500.0, 0.0, 1.0)
		var p1: Vector2 = cam.unproject_position(muzzle)
		var p2: Vector2 = cam.unproject_position(tip)
		draw_line(p1 + Vector2(1, 1), p2 + Vector2(1, 1), Color(0, 0, 0, 0.8 * a), 3.0, true)
		draw_line(p1, p2, Color(0.3, 1.0, 0.4, a), 1.6, true)
		draw_arc(p2, 7.0, 0, TAU, 24, Color(0.3, 1.0, 0.4, a), 2.0, true)
		if g.has_meta("wd_last_aimbot_target"):
			var t = g.get_meta("wd_last_aimbot_target")
			if t != null and is_instance_valid(t) and "head" in t and is_instance_valid(t.head):
				var hp: Vector3 = t.head.global_position
				if not cam.is_position_behind(hp):
					var hs: Vector2 = cam.unproject_position(hp)
					draw_arc(hs, 10.0, 0, TAU, 20, Color(1.0, 0.2, 0.2, a), 2.0, true)

	func _draw_tracers(cam: Camera3D) -> void:
		var local_human = _find_local_human()
		if local_human == null:
			return
		var my_player = null
		if "player" in local_human and local_human.player != null:
			my_player = local_human.player
		var bullets = _collect_bullets()
		for b in bullets:
			if not is_instance_valid(b): continue
			if not ("velocity" in b): continue
			if my_player != null and "owner_player" in b and b.owner_player != my_player:
				continue
			var vel: Vector3 = b.velocity
			var speed: float = vel.length()
			if speed < 10.0:
				continue
			var trail_len: float = 2.5
			var tail_world: Vector3 = b.global_position - vel.normalized() * trail_len
			var head_world: Vector3 = b.global_position
			if cam.is_position_behind(head_world):
				continue
			if cam.is_position_behind(tail_world):
				tail_world = b.global_position - vel.normalized() * 0.3
			var tail_s: Vector2 = cam.unproject_position(tail_world)
			var head_s: Vector2 = cam.unproject_position(head_world)
			draw_line(tail_s + Vector2(1, 1), head_s + Vector2(1, 1), Color(0, 0, 0, 0.8), 2.0, true)
			draw_line(tail_s, head_s, Color(1.0, 0.95, 0.15, 0.95), 1.1, true)

	func _draw_skeleton(cam: Camera3D, h, col: Color) -> void:
		var bone_pairs: Array = [
			["head", "shoulders"],
			["shoulders", "midsection"],
			["midsection", "hips"],
			["shoulders", "upper_arm_L"], ["upper_arm_L", "forearm_L"], ["forearm_L", "hand_L"],
			["shoulders", "upper_arm_R"], ["upper_arm_R", "forearm_R"], ["forearm_R", "hand_R"],
			["hips", "thigh_L"], ["thigh_L", "shin_L"], ["shin_L", "foot_L"],
			["hips", "thigh_R"], ["thigh_R", "shin_R"], ["shin_R", "foot_R"],
		]
		for pair in bone_pairs:
			var a = null
			var b = null
			if pair[0] in h: a = h.get(pair[0])
			if pair[1] in h: b = h.get(pair[1])
			if a == null or b == null or not is_instance_valid(a) or not is_instance_valid(b): continue
			if cam.is_position_behind(a.global_position) or cam.is_position_behind(b.global_position): continue
			var p1: Vector2 = cam.unproject_position(a.global_position)
			var p2: Vector2 = cam.unproject_position(b.global_position)
			draw_line(p1 + Vector2(1, 1), p2 + Vector2(1, 1), Color(0, 0, 0, 0.65), 1.2, true)
			draw_line(p1, p2, col, 0.7, true)

	func _draw_esp_boxes(cam: Camera3D, local_human, humans: Array) -> void:
		var vp_size: Vector2 = get_viewport_rect().size
		var center: Vector2 = vp_size * 0.5
		var my_team: int = 0
		if local_human != null and "team" in local_human:
			my_team = local_human.team
		var stale: Array = []
		for hid in esp_cache.keys():
			if frame_count - int(esp_cache[hid].get("frame", 0)) > 10:
				stale.append(hid)
		for hid in stale:
			esp_cache.erase(hid)

		for h in humans:
			if h == null or not is_instance_valid(h): continue
			if h == local_human: continue
			if not ("head" in h) or not ("hips" in h): continue
			if not is_instance_valid(h.head) or not is_instance_valid(h.hips): continue
			if "blood" in h and h.blood <= 0.0: continue
			if "alive" in h and h.alive == false: continue
			if "is_ragdoll" in h and h.is_ragdoll == true: continue

			var their_team: int = 0
			if "team" in h: their_team = h.team
			var is_friendly: bool = (my_team != 0 and their_team == my_team)
			var is_hostage: bool = ("is_hostage" in h) and h.is_hostage == true

			if is_hostage:
				pass
			elif is_friendly and not cfg["show_allies"]: continue
			elif not is_friendly and not cfg["show_enemies"]: continue

			var head_world: Vector3 = h.head.global_position + Vector3(0, 0.15, 0)
			var feet_world: Vector3 = h.hips.global_position + Vector3(0, -0.9, 0)

			if cam.is_position_behind(head_world) and cam.is_position_behind(feet_world):
				continue

			var head_raw: Vector2 = cam.unproject_position(head_world)
			var feet_raw: Vector2 = cam.unproject_position(feet_world)
			var hid: int = h.get_instance_id()
			var head_s: Vector2 = head_raw
			var feet_s: Vector2 = feet_raw
			if esp_cache.has(hid):
				var prev = esp_cache[hid]
				head_s = prev["head"].lerp(head_raw, ESP_SMOOTH)
				feet_s = prev["feet"].lerp(feet_raw, ESP_SMOOTH)
				if head_s.distance_to(head_raw) > 200.0:
					head_s = head_raw
					feet_s = feet_raw
			esp_cache[hid] = {"head": head_s, "feet": feet_s, "frame": frame_count}

			var height: float = abs(feet_s.y - head_s.y)
			if height < 6.0: continue
			var width: float = height * 0.45
			var top: float = min(head_s.y, feet_s.y)
			var left: float = head_s.x - width * 0.5
			var box: Rect2 = Rect2(left, top, width, height)

			var is_target: bool = (h == preview_target)
			var col: Color
			if is_hostage:
				col = Color(0.3, 1.0, 0.4, 1.0)
			elif is_target:
				col = Color(1, 0.8, 0.2, 1)
			elif is_friendly:
				col = colors.get("col_ally_box", Color(0.3, 1.0, 0.4, 0.9))
			else:
				col = colors.get("col_enemy_box", Color(1, 0.25, 0.25, 1))
			var line_w: float = 2.5 if is_target else 1.0
			draw_rect(Rect2(box.position + Vector2(1, 1), box.size), Color(0, 0, 0, 0.85), false, line_w + 1.0)
			draw_rect(box, col, false, line_w)

			if is_target and cfg["show_aim_preview"] and not cam.is_position_behind(head_world):
				draw_line(center, head_s, Color(1, 0.8, 0.2, 0.75), 1.5, true)
				draw_arc(head_s, 6.0, 0, TAU, 20, Color(1, 0.8, 0.2, 1), 2.0, true)

			var hp: float = 100.0
			if "blood" in h: hp = clamp(h.blood, 0.0, 100.0)

			if cfg["show_hp_bars"] and not is_friendly and not is_hostage:
				var bar_rect: Rect2 = Rect2(box.position.x - 6, box.position.y, 3, box.size.y)
				draw_rect(bar_rect, Color(0, 0, 0, 0.8), true)
				var fill_h: float = bar_rect.size.y * (hp / 100.0)
				var bar_col: Color = Color(0.1, 1.0, 0.1, 1.0).lerp(Color(1.0, 0.1, 0.1, 1.0), 1.0 - (hp / 100.0))
				draw_rect(Rect2(bar_rect.position.x, bar_rect.position.y + (bar_rect.size.y - fill_h), bar_rect.size.x, fill_h), bar_col, true)

			if cfg["show_skeleton"]:
				var skel_col: Color = col
				if not is_friendly and not is_hostage:
					skel_col = colors.get("col_skeleton", col)
				_draw_skeleton(cam, h, skel_col)

			if cfg["show_names"]:
				var name_str: String = "?"
				if "displayname" in h: name_str = str(h.displayname)
				var weapon_tag: String = ""
				if cfg["enemy_weapon_label"] and not is_friendly and not is_hostage:
					for arm_name in ["armR_manager", "armL_manager"]:
						if arm_name in h:
							var arm = h.get(arm_name)
							if arm != null and is_instance_valid(arm) and "attached_item" in arm:
								var it = arm.attached_item
								if it != null and is_instance_valid(it):
									var wn: String = str(it.id) if "id" in it else str(it.name)
									weapon_tag = " {" + wn + "}"
									break
				var label: String
				if is_hostage:
					label = "[HOSTAGE]"
				elif is_friendly:
					label = "[ALLY] " + name_str
				else:
					label = name_str + " [" + str(int(round(hp))) + "]" + weapon_tag
					if is_target: label = "[LOCK] " + label
				var text_pos: Vector2 = Vector2(box.position.x, box.position.y - 4)
				draw_string(font, text_pos + Vector2(1, 1), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(0, 0, 0, 1))
				draw_string(font, text_pos, label, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, col)

	func _px(v: Vector2) -> Vector2:
		return Vector2(round(v.x), round(v.y))

	func _rounded_rect(r: Rect2, col: Color, _radius: int = 0, border_col = null, border_w: int = 0) -> void:
		draw_rect(r, col, true)
		if border_col != null and border_w > 0:
			draw_rect(r, border_col, false, float(border_w))

	func _rounded_shadow(_r: Rect2, _radius: int = 0, _shadow: int = 0) -> void:
		pass

	func _pill(r: Rect2, col: Color, on: bool) -> void:
		var radius: float = r.size.y * 0.5
		draw_rect(Rect2(r.position + Vector2(radius, 0), Vector2(r.size.x - 2 * radius, r.size.y)), col, true)
		draw_circle(r.position + Vector2(radius, radius), radius, col)
		draw_circle(r.position + Vector2(r.size.x - radius, radius), radius, col)
		var knob_cx: float = r.position.x + (r.size.x - radius if on else radius)
		var knob_cy: float = r.position.y + radius
		draw_circle(Vector2(knob_cx, knob_cy), radius - 2, Color(1, 1, 1, 0.95))

	func _menu_item_layout() -> Array:
		# Returns an array of items: {type, key, rect, label, extra...}
		# in logical y coords (not accounting for scroll).
		var items: Array = []
		var tname: String = tabs[current_tab]
		var y: float = 0.0
		var pad_left: float = 20.0
		var width: float = win_size.x - 40.0

		if tname == "Keybinds":
			items.append({"type":"header","label":"Keybinds","y":y}); y += 26
			for kr in keybind_rows:
				var kbk: String = kr["key"]
				var current_code: int = keybinds.get(kbk, kr["default"])
				items.append({"type":"keybind","key":kbk,"label":kr["label"],"code":current_code,"y":y,"h":30})
				y += 32
			y += 10
			items.append({"type":"header","label":"ESP Colors","y":y}); y += 26
			for cr in color_rows:
				items.append({"type":"color","key":cr["key"],"label":cr["label"],"y":y,"h":30})
				y += 32
			return [items, y]

		if tname == "Host Only":
			items.append({"type":"header","label":"Host Only — Only Works When You're Hosting","y":y}); y += 26
			items.append({"type":"text","label":"These toggles do nothing if you are not the lobby host.","y":y,"dim":true}); y += 24
			for hk in host_only_toggles:
				if not cfg.has(hk): continue
				items.append({"type":"toggle","key":hk,"label":cfg_labels.get(hk, hk),"y":y,"h":28})
				y += 30
			y += 10
			items.append({"type":"header","label":"Needs PCK Patch","y":y}); y += 26
			for hf in host_only_features:
				items.append({"type":"info","label":hf["name"],"desc":hf["desc"],"y":y,"h":36})
				y += 38
			return [items, y]

		# Grouped layout for normal tabs
		var groups: Array = tab_groups.get(tname, [])
		if groups.size() == 0:
			for k in tab_toggles.get(tname, []):
				items.append({"type":"toggle","key":k,"label":cfg_labels.get(k,k),"y":y,"h":28})
				y += 30
		else:
			for g in groups:
				items.append({"type":"header","label":g["title"],"y":y}); y += 24
				for k in g["keys"]:
					if not cfg.has(k): continue
					items.append({"type":"toggle","key":k,"label":cfg_labels.get(k,k),"y":y,"h":28})
					y += 30
				y += 8
		var slider_keys: Array = tab_sliders.get(tname, [])
		if slider_keys.size() > 0:
			items.append({"type":"header","label":"Sliders","y":y}); y += 24
			for sk in slider_keys:
				items.append({"type":"slider","key":sk,"y":y,"h":42})
				y += 46
		return [items, y]

	func _menu_hit_test(mp: Vector2, motion_only: bool = false):
		var info = _menu_item_layout()
		var items: Array = info[0]
		var content_top: float = win_pos.y + 56 + 12 + 36 + 14
		var content_left: float = win_pos.x + 20
		var content_right: float = win_pos.x + win_size.x - 20
		for it in items:
			var ry: float = content_top + float(it["y"]) - scroll_y
			if it.get("type") == "toggle":
				var r: Rect2 = Rect2(content_left, ry, content_right - content_left, float(it["h"]))
				if r.has_point(mp): return {"type":"toggle","key":it["key"]}
			elif it.get("type") == "slider":
				var srect: Rect2 = Rect2(content_left + 4, ry + 28, content_right - content_left - 8, 3)
				var hit_rect: Rect2 = Rect2(content_left, ry, content_right - content_left, 42)
				if hit_rect.has_point(mp) or motion_only: return {"type":"slider","key":it["key"],"srect":srect}
			elif it.get("type") == "keybind":
				var r: Rect2 = Rect2(content_left, ry, content_right - content_left, float(it["h"]))
				if r.has_point(mp): return {"type":"keybind","key":it["key"]}
			elif it.get("type") == "color":
				var r: Rect2 = Rect2(content_left, ry, content_right - content_left, float(it["h"]))
				if r.has_point(mp): return {"type":"color","key":it["key"]}
		return null

	func _key_name(code: int) -> String:
		var s: String = OS.get_keycode_string(code)
		if s == "": s = "<unset>"
		return s

	func _draw_menu() -> void:
		var tname_pre: String = tabs[current_tab]
		var info_pre = _menu_item_layout()
		var items_pre: Array = info_pre[0]
		var content_h_pre: float = float(info_pre[1])
		last_content_height = content_h_pre
		var needed_h: float = 56.0 + 12.0 + 36.0 + 14.0 + content_h_pre + 40.0
		win_size.y = clamp(needed_h, 280.0, 720.0)
		var win_rect: Rect2 = Rect2(_px(win_pos), win_size)
		var bg_col: Color = Color(0.09, 0.10, 0.12, 0.97)
		var sep_col: Color = Color(1, 1, 1, 0.06)

		draw_rect(win_rect, bg_col, true)

		var title_h: float = 56.0
		draw_string(font, _px(win_rect.position + Vector2(24, 28)), "DOGGY", HORIZONTAL_ALIGNMENT_LEFT, -1, 18, C_TEXT)
		draw_string(font, _px(win_rect.position + Vector2(24, 44)), tabs[current_tab].to_lower(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, C_ACCENT)
		draw_rect(Rect2(win_rect.position + Vector2(0, title_h), Vector2(win_size.x, 1)), sep_col, true)

		var close_rect: Rect2 = Rect2(win_rect.position + Vector2(win_size.x - 32, 20), Vector2(16, 16))
		draw_line(close_rect.position + Vector2(3, 3), close_rect.position + Vector2(13, 13), C_TEXT_DIM, 1.3, true)
		draw_line(close_rect.position + Vector2(13, 3), close_rect.position + Vector2(3, 13), C_TEXT_DIM, 1.3, true)

		var tab_y: float = win_rect.position.y + title_h + 12
		var tab_x: float = win_rect.position.x + 24
		var tab_gap: float = 18.0
		for i in range(tabs.size()):
			var is_active: bool = (i == current_tab)
			var is_hover: bool = (i == hover_tab)
			var tlabel: String = tabs[i].to_lower()
			var lw: float = font.get_string_size(tlabel, HORIZONTAL_ALIGNMENT_LEFT, -1, 13).x
			var tcol: Color = C_TEXT if is_active or is_hover else C_TEXT_DIM
			draw_string(font, _px(Vector2(tab_x, tab_y + 14)), tlabel, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, tcol)
			if is_active:
				draw_rect(Rect2(tab_x, tab_y + 22, lw, 2), C_ACCENT, true)
			tab_x += lw + tab_gap

		var content_top: float = tab_y + 36
		var content_bottom: float = win_rect.position.y + win_size.y - 28
		draw_rect(Rect2(win_rect.position + Vector2(0, content_top - win_rect.position.y), Vector2(win_size.x, 1)), sep_col, true)

		var content_left: float = win_rect.position.x + 20
		var content_right: float = win_rect.position.x + win_size.x - 20
		var items: Array = items_pre

		for it in items:
			var ry: float = content_top + float(it["y"]) - scroll_y
			if ry > content_bottom or ry < content_top - 60: continue
			var itype: String = str(it.get("type",""))
			if itype == "header":
				draw_string(font, _px(Vector2(content_left + 2, ry + 15)), str(it["label"]).to_upper(), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, C_ACCENT)
				draw_rect(Rect2(content_left + 70, ry + 10, content_right - content_left - 74, 1), Color(1,1,1,0.07), true)
			elif itype == "toggle":
				var key: String = it["key"]
				var on: bool = cfg.get(key, false)
				var label: String = str(it["label"])
				if aim_modes.has(key):
					label += "  [" + aim_modes[key] + "]"
				var row_rect: Rect2 = Rect2(content_left, ry, content_right - content_left, 28)
				draw_rect(row_rect, Color(1,1,1, 0.03 if on else 0.015), true)
				draw_string(font, _px(Vector2(content_left + 10, ry + 18)), label, HORIZONTAL_ALIGNMENT_LEFT, -1, 13, C_TEXT if on else C_TEXT_DIM)
				var pill_w: float = 30.0
				var pill_h: float = 16.0
				var pill_x: float = content_right - 10 - pill_w
				var pill_y: float = ry + (28 - pill_h) * 0.5
				var pill_col: Color = C_ACCENT if on else Color(0.22, 0.24, 0.27, 1.0)
				_pill(Rect2(pill_x, pill_y, pill_w, pill_h), pill_col, on)
			elif itype == "slider":
				var sk: String = it["key"]
				var s = sliders[sk]
				var slabel: String = s["label"]
				var sval_text: String = str(int(round(s["value"])))
				draw_string(font, _px(Vector2(content_left + 4, ry + 14)), slabel, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, C_TEXT_DIM)
				var val_w: float = font.get_string_size(sval_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x
				draw_string(font, _px(Vector2(content_right - 4 - val_w, ry + 14)), sval_text, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, C_TEXT)
				var srect: Rect2 = Rect2(content_left + 4, ry + 28, content_right - content_left - 8, 3)
				draw_rect(srect, Color(1, 1, 1, 0.08), true)
				var t: float = clamp((s["value"] - s["min"]) / (s["max"] - s["min"]), 0.0, 1.0)
				if t > 0.001:
					draw_rect(Rect2(srect.position, Vector2(srect.size.x * t, srect.size.y)), C_ACCENT, true)
				var knob_x: float = srect.position.x + srect.size.x * t
				draw_circle(Vector2(knob_x, srect.position.y + srect.size.y * 0.5), 6.0, C_TEXT)
				draw_circle(Vector2(knob_x, srect.position.y + srect.size.y * 0.5), 5.0, C_ACCENT)
			elif itype == "keybind":
				var kbk: String = it["key"]
				var code: int = int(it["code"])
				var kname: String = _key_name(code)
				if rebinding_key == kbk: kname = "<press key...>"
				draw_rect(Rect2(content_left, ry, content_right - content_left, 28), Color(1,1,1,0.03), true)
				draw_string(font, _px(Vector2(content_left + 10, ry + 18)), str(it["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, C_TEXT)
				var tw: float = font.get_string_size(kname, HORIZONTAL_ALIGNMENT_LEFT, -1, 12).x + 20
				var kb_rect: Rect2 = Rect2(content_right - 10 - tw, ry + 5, tw, 18)
				draw_rect(kb_rect, C_ACCENT if rebinding_key == kbk else Color(0.22, 0.24, 0.27, 1.0), true)
				draw_string(font, _px(Vector2(kb_rect.position.x + 10, kb_rect.position.y + 13)), kname, HORIZONTAL_ALIGNMENT_LEFT, -1, 12, C_TEXT)
			elif itype == "color":
				var ck: String = it["key"]
				var ccol: Color = colors.get(ck, Color.WHITE)
				draw_rect(Rect2(content_left, ry, content_right - content_left, 28), Color(1,1,1,0.03), true)
				draw_string(font, _px(Vector2(content_left + 10, ry + 18)), str(it["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 13, C_TEXT)
				var sw: float = 40.0
				var sw_rect: Rect2 = Rect2(content_right - 10 - sw, ry + 5, sw, 18)
				draw_rect(sw_rect, ccol, true)
				draw_rect(sw_rect, Color(0,0,0,0.4), false, 1.0)
			elif itype == "info":
				draw_rect(Rect2(content_left, ry, content_right - content_left, 34), Color(1,1,1,0.03), true)
				draw_string(font, _px(Vector2(content_left + 10, ry + 14)), str(it["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 12, Color(1.0, 0.75, 0.25, 1.0))
				draw_string(font, _px(Vector2(content_left + 10, ry + 30)), str(it.get("desc","")), HORIZONTAL_ALIGNMENT_LEFT, -1, 10, C_TEXT_DIM)
			elif itype == "text":
				var col_t: Color = C_TEXT_DIM if it.get("dim", false) else C_TEXT
				draw_string(font, _px(Vector2(content_left + 2, ry + 15)), str(it["label"]), HORIZONTAL_ALIGNMENT_LEFT, -1, 11, col_t)

		# Scroll bar
		var view_h: float = content_bottom - content_top
		if content_h_pre > view_h:
			var sb_x: float = content_right + 6
			var sb_w: float = 4.0
			draw_rect(Rect2(sb_x, content_top + 4, sb_w, view_h - 8), Color(1,1,1,0.05), true)
			var ratio: float = view_h / content_h_pre
			var thumb_h: float = max(20.0, (view_h - 8) * ratio)
			var scroll_frac: float = scroll_y / max(1.0, content_h_pre - view_h)
			var thumb_y: float = content_top + 4 + scroll_frac * (view_h - 8 - thumb_h)
			draw_rect(Rect2(sb_x, thumb_y, sb_w, thumb_h), C_ACCENT, true)

		draw_rect(Rect2(win_rect.position + Vector2(0, win_size.y - 28), Vector2(win_size.x, 1)), sep_col, true)
		var hint_y: float = win_rect.position.y + win_size.y - 10
		var hint: String = "INS close    DEL panic    scroll wheel    R-click: aim modes/colors/rebind"
		draw_string(font, _px(Vector2(win_rect.position.x + 24, hint_y)), hint, HORIZONTAL_ALIGNMENT_LEFT, -1, 10, C_TEXT_DIM)
