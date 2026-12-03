extends CanvasLayer
## Buckshot Roulette - Mod Menu (unofficial fan mod, single-player only)
##
## Made by Rheinwolf: https://github.com/Rheinwolf/buckshot-roulette-modmenu
##
## Hobby project, NOT made by the game's developer. Buckshot Roulette is by Mike Klubnika
## (publisher: CRITICAL REFLEX). This file contains no game data - at runtime it only uses
## what the installed game itself provides. License: MIT (see LICENSE).
##
## F1 opens the mod menu. The first time per game launch, a short intro plays first.
##
##   MEMORY AID      Default: on.  Shows how many live and blank shells are left -
##                   only what you could keep track of yourself. Leaderboard stays open.
##   CHEAT MODE      Default: off. Also shows the exact shell order, all the time.
##   DUEL MODE       Default: off. The dealer knows every shell too.
##   LARGE DISPLAY   Doubles the size of the display in the top left.
##   SHARP GRAPHICS  Experimental: 3D at full monitor resolution instead of 960x540.
##
## Leaderboard: the game only uploads scores in Double or Nothing. If cheat or duel mode was
## on at any point during a run, the mod blocks the upload for that run. If the upload cannot
## be blocked safely, cheat and duel mode have no effect in Double or Nothing. In multiplayer
## the mod is completely off.
##
## Language: follows the game's own language setting automatically (all 16 game languages,
## also when it is changed while the game is running). Log output stays in English.
##
## Settings: user://buckshot_modmenu.cfg

const MENU_KEY := KEY_F1
const VERSION := "1.0.5"
const SETTINGS_PATH := "user://buckshot_modmenu.cfg"
const TAG := "[ModMenu] "
const FONT_PATH := "res://fonts/fake receipt.otf"   # the game's own pixel font
const FONT_SIZE := 10
const HINT_MS := 8000        # how long "F1 = MOD MENU" stays in the display after a run starts
const TOAST_MS := 3500
const CONFIRM_MS := 4000     # time window for the confirmation click
const TYPE_CPS := 38.0       # typewriter speed of the intro (characters per second)

const COL_LIVE := Color(1, 0.28, 0.29)
const COL_BLANK := Color(0.29, 0.5, 1)
const COL_BRASS := Color(0.82, 0.66, 0.3)
const COL_MARK := Color(1, 0.85, 0.2)
const COL_DUEL := Color(1, 0.6, 0.15)
const COL_TEXT := Color(0.75, 0.75, 0.75)
const COL_DIM := Color(0.52, 0.52, 0.52)
const COL_OK := Color(0.45, 0.85, 0.4)
const COL_BAD := Color(1, 0.38, 0.33)

# Settings (saved)
var _memory_aid := true
var _cheat := false
var _duel := false
var _size := 1
var _sharp := false

# Game state
var _scene: Node = null
var _in_game := false          # single-player main scene (res://scenes/main.tscn)
var _spawner = null            # the game's ShellSpawner (holds sequenceArray, front = chambered)
var _round_manager = null
var _ending = null             # EndingManager (uploads the leaderboard score)
var _ending_tries := 0
var _blocker = null
var _board_blocked := false
var _block_failed := false
var _run_tainted := false      # cheat or duel mode was on during this run
var _taint_reason := ""        # string key, translated when shown
var _search_timer := 0.0
var _late_hook: Node = null
var _last_state := ""
var _last_dealer_log := ""
var _last_seq_log := ""
var _hint_until := 0
var _prev_seq: Array = []
var _chamber_flipped := false  # inverter used, chambered shell not ejected since
var _orig_scale_mode: Window.ContentScaleMode = Window.CONTENT_SCALE_MODE_VIEWPORT

# Language
var _lang := "EN"
var _seen_locale := ""
var _i18n: Array = []          # [Label, key] pairs that get re-translated on a language change

# Menu
var _menu_open := false
var _intro_seen := false
var _intro_t := 0.0
var _intro_done := false
var _paused_inputs: Array = []
var _wanted_mouse_mode: Input.MouseMode = Input.MOUSE_MODE_VISIBLE
var _confirm_id := ""
var _confirm_until := 0
var _toast_until := 0

# UI
var _font: Font
var _hud: PanelContainer
var _hud_head: HBoxContainer
var _hud_row: HBoxContainer
var _hud_info: Label
var _hud_board: Label
var _toast: PanelContainer
var _toast_label: Label
var _menu_root: ColorRect
var _intro_box: VBoxContainer
var _intro_poem: Label
var _intro_question: Label
var _intro_prompt: Label
var _menu_panel: PanelContainer
var _menu_status: Label
var _options := {}
var _style_box_on: StyleBoxFlat
var _style_box_off: StyleBoxFlat
var _style_row: StyleBoxFlat
var _style_row_hover: StyleBoxFlat


func _ready() -> void:
	layer = 128
	process_mode = Node.PROCESS_MODE_ALWAYS
	_load_settings()
	_seen_locale = TranslationServer.get_locale()
	_lang = _resolve_lang(_seen_locale)
	_font = _load_font()
	_make_styles()
	_build_hud()
	_build_toast()
	_build_menu()
	_orig_scale_mode = get_tree().root.content_scale_mode
	if _sharp:
		_apply_sharp()
	print(TAG + "v%s loaded - F1 = mod menu (language: %s)" % [VERSION, _lang])


func _exit_tree() -> void:
	# The blocker is deliberately kept out of the scene tree (otherwise the _ready of the
	# game's leaderboard class would run) - so free it here, or it leaks on exit.
	_free_blocker()


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == MENU_KEY:
		get_viewport().set_input_as_handled()
		_on_menu_key()
		return
	# While the menu is open, the game gets no key presses. Mouse clicks are caught by the
	# menu backdrop, and the scene's mouse handlers are paused.
	if _menu_open and (event is InputEventKey or event is InputEventJoypadButton or event is InputEventJoypadMotion):
		get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	_check_language()
	var scene = get_tree().current_scene
	if scene != _scene:
		_on_scene_changed(scene)

	var now := Time.get_ticks_msec()
	_toast.visible = now < _toast_until
	if _menu_open:
		_update_menu(delta, now)

	if not _in_game:
		_hud.visible = false
		return

	if _needs_search():
		_search_timer -= delta
		if _search_timer <= 0.0:
			_search_timer = 1.0
			_find_nodes()

	_update_taint()

	var seq: Array = []
	if _spawner != null:
		seq = _spawner.sequenceArray
	_track_knowledge(seq)

	var allowed := _cheats_allowed()
	# Has to run every frame: the dealer forgets what it knows after every shot.
	if _duel and allowed and not seq.is_empty():
		_apply_dealer_knowledge(seq)
		_arm_late_apply()

	var state := "%s|%s%s%s%s|%s%s%s%s%s|%s%s" % [str(seq), _memory_aid, _cheat, _duel, _size,
		_chamber_flipped, _run_tainted, _board_blocked, _is_endless(), allowed, _colorblind(), _hint_visible()]
	if state == _last_state:
		return
	_last_state = state
	_render(seq, allowed)


# ---------------------------------------------------------------- Language

# The game stores its language as its own code (e.g. "EN", "DE", "ES LATAM", "ZHS") and passes
# it straight to TranslationServer.set_locale(). Standard locale names are mapped as a fallback.
func _resolve_lang(locale: String) -> String:
	var up := locale.to_upper().replace("-", "_")
	if STRINGS.has(up):
		return up
	if LANG_ALIASES.has(up):
		return LANG_ALIASES[up]
	var base := up.get_slice("_", 0)
	if STRINGS.has(base):
		return base
	if LANG_ALIASES.has(base):
		return LANG_ALIASES[base]
	return "EN"


func _check_language() -> void:
	var loc := TranslationServer.get_locale()
	if loc == _seen_locale:
		return
	_seen_locale = loc
	var code := _resolve_lang(loc)
	if code != _lang:
		_apply_language(code)


func _apply_language(code: String) -> void:
	_lang = code
	for pair in _i18n:
		var l: Label = pair[0]
		if is_instance_valid(l):
			l.text = _t(pair[1])
	_refresh_menu()
	_last_state = ""
	print(TAG + "language: " + code)


func _t(key: String) -> String:
	var table: Dictionary = STRINGS.get(_lang, STRINGS["EN"])
	if table.has(key):
		return table[key]
	return STRINGS["EN"].get(key, key)


# Label whose text follows the game language.
func _tl(key: String, col: Color, size := FONT_SIZE) -> Label:
	var l := _make_label(_t(key), col, size)
	_i18n.append([l, key])
	return l


# ---------------------------------------------------------------- Scene / nodes

func _is_multiplayer() -> bool:
	return _scene != null and is_instance_valid(_scene) and _scene.scene_file_path.contains("multiplayer")


func _on_scene_changed(scene: Node) -> void:
	if _menu_open:
		# Scene changed while the menu was open: close it, but leave the new scene's mouse alone.
		_menu_open = false
		_menu_root.visible = false
		_paused_inputs.clear()
	_scene = scene
	_in_game = scene != null and scene.scene_file_path.begins_with("res://scenes/main.")
	_spawner = null
	_round_manager = null
	_ending = null
	_ending_tries = 0
	_board_blocked = false
	_block_failed = false
	_run_tainted = false
	_taint_reason = ""
	_prev_seq = []
	_chamber_flipped = false
	_last_state = ""
	_last_dealer_log = ""
	_last_seq_log = ""
	_search_timer = 0.0
	_free_blocker()
	_hud.visible = false
	if _is_multiplayer():
		print(TAG + "multiplayer detected - mod stays off")


func _free_blocker() -> void:
	if _blocker != null and is_instance_valid(_blocker):
		_blocker.free()
	_blocker = null


func _needs_search() -> bool:
	if _spawner != null and not is_instance_valid(_spawner):
		_spawner = null
	if _ending != null and not is_instance_valid(_ending):
		_ending = null
	return _spawner == null or (_ending == null and _ending_tries < 10)


func _find_nodes() -> void:
	if _scene == null or not is_instance_valid(_scene):
		return
	for n in _scene.find_children("*", "", true, false):
		if _spawner == null and ("sequenceArray" in n) and n.has_method("SpawnShells"):
			_spawner = n
		elif _ending == null and ("board" in n) and n.has_method("FinalScore"):
			_ending = n
	if _spawner == null:
		return
	if _round_manager == null:
		_round_manager = _spawner.roundManager
		_show_hint()
		print(TAG + "single-player detected (EndingManager found: %s)" % str(_ending != null))
	if _ending == null:
		_ending_tries += 1


func _is_endless() -> bool:
	return _round_manager != null and is_instance_valid(_round_manager) and _round_manager.endless


# ---------------------------------------------------------------- Memory aid

# Remembers whether the chambered shell was flipped with the inverter. The inverter only
# changes sequenceArray[0]; any other change (ejected shell, new load) means: known again.
func _track_knowledge(seq: Array) -> void:
	if seq == _prev_seq:
		return
	var flipped: bool = seq.size() == _prev_seq.size() and not seq.is_empty() \
		and seq[0] != _prev_seq[0] and seq.slice(1) == _prev_seq.slice(1)
	if flipped:
		_chamber_flipped = not _chamber_flipped
		print(TAG + "inverter detected - chambered shell flipped")
	else:
		_chamber_flipped = false
	_prev_seq = seq.duplicate()


# ---------------------------------------------------------------- Leaderboard

func _update_taint() -> void:
	if not _in_game:
		return
	if not _run_tainted:
		if _cheat:
			_taint("was_cheat")
		elif _duel:
			_taint("was_duel")
	if _run_tainted and not _board_blocked and not _block_failed:
		_block_leaderboard()


func _taint(reason_key: String) -> void:
	_run_tainted = true
	_taint_reason = reason_key
	_last_state = ""
	print(TAG + "this run does not count for the leaderboard (" + STRINGS["EN"][reason_key].to_lower() + ")")


# In Double or Nothing, cheat and duel mode only work if the upload is safely blocked.
func _cheats_allowed() -> bool:
	return not _is_endless() or _board_blocked


# Would this run be uploaded (in Double or Nothing)?
func _board_open() -> bool:
	return not _run_tainted or (_is_endless() and not _board_blocked)


func _block_leaderboard() -> void:
	if _board_blocked or _block_failed:
		return
	if _ending == null or not is_instance_valid(_ending):
		return   # tried again as soon as the EndingManager is found
	# Replaces the EndingManager's leaderboard object with a subclass whose UploadScore()
	# uploads nothing. The EndingManager only uses "board" for that one call.
	var gd := GDScript.new()
	gd.source_code = "extends Board\n\nfunc UploadScore(_a, _b, _c):\n\tprint(\"" + TAG + "leaderboard upload blocked (cheat or duel mode was on during this run)\")\n"
	if gd.reload() != OK:
		_block_failed = true
		push_warning(TAG + "could not enable the leaderboard protection")
		return
	_blocker = gd.new()
	_ending.board = _blocker
	_board_blocked = _ending.board == _blocker
	_block_failed = not _board_blocked
	_last_state = ""
	print(TAG + ("leaderboard upload blocked for this run" if _board_blocked else "leaderboard protection failed"))


# ---------------------------------------------------------------- Duel mode

func _get_dealer():
	if _spawner == null or not is_instance_valid(_spawner):
		return null
	var ai = _spawner.ai
	if ai == null or not is_instance_valid(ai):
		return null
	return ai


func _apply_dealer_knowledge(seq: Array) -> void:
	# Sets the same variables the dealer otherwise only gets from the magnifying glass, the
	# burner phone or the last shell (DealerIntelligence.gd).
	var ai = _get_dealer()
	if ai == null:
		return
	var known = ai.sequenceArray_knownShell
	for i in known.size():
		known[i] = true
	var shell: String = seq[0]
	ai.dealerKnowsShell = true
	ai.knownShell = shell
	ai.dealerTarget = "player" if shell == "live" else "self"
	var msg := "dealer knows the chambered shell: %s (%d left)" % [shell, seq.size()]
	if msg != _last_dealer_log:
		_last_dealer_log = msg
		print(TAG + msg)


# The dealer makes its decisions in timer callbacks. Godot 4.1 processes a frame like this
# (tested):  node _process -> deferred calls -> delete queue -> timers
# If an animation ejects a shell AFTER our _process, the knowledge would be stale for exactly
# that frame. A throwaway node that dies in the delete queue lets us catch up once more right
# before the timers run.
func _arm_late_apply() -> void:
	if _late_hook != null and is_instance_valid(_late_hook):
		return
	_late_hook = Node.new()
	_late_hook.tree_exiting.connect(_on_late_hook)
	add_child(_late_hook)
	_late_hook.queue_free()


func _on_late_hook() -> void:
	_late_hook = null
	if not _duel or not _cheats_allowed() or _spawner == null or not is_instance_valid(_spawner):
		return
	var seq: Array = _spawner.sequenceArray
	if not seq.is_empty():
		_apply_dealer_knowledge(seq)


func _forget_dealer_knowledge() -> void:
	_last_dealer_log = ""
	var ai = _get_dealer()
	if ai == null:
		return
	var known = ai.sequenceArray_knownShell
	for i in known.size():
		known[i] = false
	ai.dealerKnowsShell = false
	ai.knownShell = ""
	ai.dealerTarget = ""


# ---------------------------------------------------------------- Display in the top left

func _show_hint() -> void:
	_hint_until = Time.get_ticks_msec() + HINT_MS
	_last_state = ""


func _hint_visible() -> bool:
	return Time.get_ticks_msec() < _hint_until


func _render(seq: Array, allowed: bool) -> void:
	_clear(_hud_head)
	_clear(_hud_row)
	var hint := _hint_visible()
	var lines := PackedStringArray()
	var show_order := _cheat and allowed

	if not seq.is_empty() and (_memory_aid or show_order):
		var live: int = seq.count("live")
		var blank: int = seq.size() - live
		if _chamber_flipped and not show_order:
			# After the inverter you don't know what is chambered now. So the memory aid shows
			# the counts from before the flip - otherwise it would give it away.
			if seq[0] == "live":
				live -= 1
				blank += 1
			else:
				live += 1
				blank -= 1
		_hud_head.add_child(_make_label(_t("live") % live, _text_col(true)))
		_hud_head.add_child(_make_label(_t("blank") % blank, _text_col(false)))
		if show_order:
			for i in seq.size():
				_hud_row.add_child(_make_shell(seq[i] == "live", i == 0))
			if hint:
				lines.append(_t("hud_yellow"))
			var s := str(seq)
			if s != _last_seq_log:
				_last_seq_log = s
				print(TAG + "order: " + s)
		elif _chamber_flipped:
			lines.append(_t("hud_flipped"))

	if _duel and allowed:
		_hud_head.add_child(_make_label(_t("hud_duel"), COL_DUEL))
	if (_cheat or _duel) and not allowed:
		lines.append(_t("hud_no_protect"))
	if hint:
		lines.append(_t("hud_hint"))

	_hud_head.visible = _hud_head.get_child_count() > 0
	_hud_row.visible = _hud_row.get_child_count() > 0
	_hud_info.text = "\n".join(lines)
	_hud_info.visible = not lines.is_empty()
	var open := _board_open()
	_hud_board.text = _t("board_yes") if open else _t("board_no")
	_hud_board.add_theme_color_override("font_color", COL_OK if open else COL_BAD)
	_hud.visible = true
	_hud.reset_size()


func _colorblind() -> bool:
	var gv = get_node_or_null("/root/GlobalVariables")
	return gv != null and gv.colorblind


func _shell_col(is_live: bool) -> Color:
	if _colorblind():
		return Color(1, 1, 1) if is_live else Color(0.34, 0.34, 0.34)
	return COL_LIVE if is_live else COL_BLANK


func _text_col(is_live: bool) -> Color:
	var c := _shell_col(is_live)
	return c if c.get_luminance() > 0.3 else c.lightened(0.45)


# Small pixel-style shell: hull, brass base, and below it the "chambered" marker.
func _make_shell(is_live: bool, in_chamber: bool) -> Control:
	var box := _vbox(0)
	box.add_child(_make_rect(Vector2(7, 10), _shell_col(is_live)))
	box.add_child(_make_rect(Vector2(7, 3), COL_BRASS))
	box.add_child(_make_rect(Vector2(7, 1), Color(0, 0, 0, 0)))
	box.add_child(_make_rect(Vector2(7, 2), COL_MARK if in_chamber else Color(0, 0, 0, 0)))
	return box


func _show_toast(text: String) -> void:
	_toast_label.text = text
	_toast.reset_size()
	var vp := get_viewport().get_visible_rect().size
	_toast.position = Vector2(floorf((vp.x - _toast.size.x) / 2.0), 6)
	_toast_until = Time.get_ticks_msec() + TOAST_MS
	_toast.visible = true


# ---------------------------------------------------------------- Mod menu

func _on_menu_key() -> void:
	if _is_multiplayer():
		_show_toast(_t("mp_off"))
		return
	if _menu_open:
		_close_menu()
	else:
		_open_menu()


func _open_menu() -> void:
	_menu_open = true
	_confirm_id = ""
	_menu_root.visible = true
	_pause_scene_input(true)
	_wanted_mouse_mode = Input.mouse_mode
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if _intro_seen:
		_show_menu_page()
	else:
		_show_intro()


func _close_menu() -> void:
	_menu_open = false
	_confirm_id = ""
	_menu_root.visible = false
	_pause_scene_input(false)
	Input.mouse_mode = _wanted_mouse_mode
	_last_state = ""


# Pauses the _input handlers of the current scene (e.g. the InteractionManager, which handles
# clicks on the table and items) while the menu is open. The game itself keeps running.
func _pause_scene_input(pause: bool) -> void:
	if not pause:
		for n in _paused_inputs:
			if is_instance_valid(n):
				n.set_process_input(true)
		_paused_inputs.clear()
		return
	_paused_inputs.clear()
	var scene := get_tree().current_scene
	if scene == null:
		return
	var nodes: Array = scene.find_children("*", "", true, false)
	nodes.append(scene)
	for n in nodes:
		if n.is_processing_input():
			n.set_process_input(false)
			_paused_inputs.append(n)


func _update_menu(delta: float, now: int) -> void:
	if Input.mouse_mode != Input.MOUSE_MODE_VISIBLE:
		_wanted_mouse_mode = Input.mouse_mode   # the game switched it: remember it for closing
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	if _intro_box.visible:
		_intro_t += delta
		_update_intro()
	elif _confirm_id != "" and now > _confirm_until:
		_confirm_id = ""
		_refresh_menu()


func _show_intro() -> void:
	_intro_box.visible = true
	_menu_panel.visible = false
	_intro_t = 0.0
	_update_intro()


func _update_intro() -> void:
	var n := int(_intro_t * TYPE_CPS)
	var poem_total := _intro_poem.get_total_character_count()
	var question_total := _intro_question.get_total_character_count()
	_intro_poem.visible_characters = mini(n, poem_total)
	var q := n - poem_total - 14   # short pause before the question
	_intro_question.visible_characters = clampi(q, 0, question_total)
	_intro_done = q >= question_total
	_intro_prompt.modulate.a = 1.0 if _intro_done and int(_intro_t * 2.0) % 2 == 0 else 0.0


func _on_backdrop_input(event: InputEvent) -> void:
	if not (event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT):
		return
	if not _intro_box.visible:
		return
	if _intro_done:
		_intro_seen = true
		_show_menu_page()
	else:
		_intro_t = 999.0   # first click: show the whole text at once
		_update_intro()


func _show_menu_page() -> void:
	_intro_box.visible = false
	_menu_panel.visible = true
	_refresh_menu()


func _on_option_input(event: InputEvent, id: String) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		_toggle_option(id)


func _on_option_hover(id: String, hovered: bool) -> void:
	var row: PanelContainer = _options[id]["row"]
	row.add_theme_stylebox_override("panel", _style_row_hover if hovered else _style_row)


func _option_value(id: String) -> bool:
	match id:
		"memory_aid": return _memory_aid
		"cheat": return _cheat
		"duel": return _duel
		"size": return _size == 2
		"sharp": return _sharp
	return false


func _toggle_option(id: String) -> void:
	match id:
		"close":
			_close_menu()
			return
		"memory_aid":
			_memory_aid = not _memory_aid
		"cheat", "duel":
			var turning_on := not _option_value(id)
			# In the middle of a clean run: only switch on after a second click.
			if turning_on and _in_game and not _run_tainted and _confirm_id != id:
				_confirm_id = id
				_confirm_until = Time.get_ticks_msec() + CONFIRM_MS
				_refresh_menu()
				return
			if id == "cheat":
				_cheat = not _cheat
			else:
				_duel = not _duel
				if not _duel:
					_forget_dealer_knowledge()
			_update_taint()
		"size":
			_size = 2 if _size == 1 else 1
			_hud.scale = Vector2(_size, _size)
		"sharp":
			_sharp = not _sharp
			_apply_sharp()
	_confirm_id = ""
	_save_settings()
	_refresh_menu()
	_last_state = ""
	print(TAG + "%s: %s" % [id, "on" if _option_value(id) else "off"])


func _refresh_menu() -> void:
	if _options.is_empty():
		return
	_set_option("memory_aid", _memory_aid, _t("eff_open"), COL_OK)
	for id in ["cheat", "duel"]:
		if _confirm_id == id:
			_set_option(id, false, _t("eff_confirm"), COL_MARK)
		else:
			_set_option(id, _option_value(id), _t("eff_block"), COL_BAD)
	_set_option("size", _size == 2, "", COL_DIM)
	_set_option("sharp", _sharp, _t("eff_exp"), COL_DIM)
	var st := _board_status()
	_menu_status.text = st[0]
	_menu_status.add_theme_color_override("font_color", st[1])


func _set_option(id: String, on: bool, effect: String, col: Color) -> void:
	var o: Dictionary = _options[id]
	var box: Panel = o["box"]
	box.add_theme_stylebox_override("panel", _style_box_on if on else _style_box_off)
	var title: Label = o["title"]
	title.add_theme_color_override("font_color", Color.WHITE if on else COL_TEXT)
	var eff: Label = o["effect"]
	eff.text = effect
	eff.add_theme_color_override("font_color", col)


func _board_status() -> Array:
	if _in_game:
		if _run_tainted:
			if _is_endless() and not _board_blocked:
				return [_t("this_void"), COL_MARK]
			return [_t("this_no") % _t(_taint_reason), COL_BAD]
		return [_t("this_ok"), COL_OK]
	if _cheat or _duel:
		return [_t("next_no") % _t("on_cheat" if _cheat else "on_duel"), COL_BAD]
	return [_t("next_ok"), COL_OK]


# Experimental: render 3D at full window resolution instead of upscaling 960x540.
func _apply_sharp() -> void:
	get_tree().root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS if _sharp else _orig_scale_mode


# ---------------------------------------------------------------- Building the UI

func _make_styles() -> void:
	_style_box_on = _flat(COL_MARK, COL_MARK, 1)
	_style_box_off = _flat(Color(0, 0, 0, 0), COL_DIM, 1)
	_style_row = _flat(Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0, 4, 2)
	_style_row_hover = _flat(Color(1, 1, 1, 0.08), Color(0, 0, 0, 0), 0, 4, 2)


func _flat(bg: Color, border: Color, border_w: int, mx := 0, my := 0) -> StyleBoxFlat:
	var sb := StyleBoxFlat.new()
	sb.anti_aliasing = false
	sb.bg_color = bg
	sb.border_color = border
	sb.set_border_width_all(border_w)
	sb.content_margin_left = mx
	sb.content_margin_right = mx
	sb.content_margin_top = my
	sb.content_margin_bottom = my + 1 if my > 0 else 0
	return sb


func _build_hud() -> void:
	_hud = PanelContainer.new()
	_hud.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_hud.position = Vector2(6, 6)
	_hud.scale = Vector2(_size, _size)
	var sb := _flat(Color(0, 0, 0, 0.6), Color(0, 0, 0, 0), 0)
	sb.content_margin_left = 5
	sb.content_margin_right = 5
	sb.content_margin_top = 3
	sb.content_margin_bottom = 4
	_hud.add_theme_stylebox_override("panel", sb)
	_hud.visible = false
	add_child(_hud)

	var vb := _vbox(3)
	_hud.add_child(vb)
	_hud_head = _hbox(7)
	vb.add_child(_hud_head)
	_hud_row = _hbox(2)
	vb.add_child(_hud_row)
	_hud_info = _make_label("", COL_TEXT)
	vb.add_child(_hud_info)
	_hud_board = _make_label("", COL_OK)
	vb.add_child(_hud_board)


func _build_toast() -> void:
	_toast = PanelContainer.new()
	_toast.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := _flat(Color(0, 0, 0, 0.8), COL_BRASS, 1)
	sb.content_margin_left = 7
	sb.content_margin_right = 7
	sb.content_margin_top = 4
	sb.content_margin_bottom = 5
	_toast.add_theme_stylebox_override("panel", sb)
	_toast_label = _make_label("", COL_TEXT)
	_toast.add_child(_toast_label)
	_toast.visible = false
	add_child(_toast)


func _build_menu() -> void:
	_menu_root = ColorRect.new()
	_menu_root.color = Color(0, 0, 0, 0.92)
	_menu_root.mouse_filter = Control.MOUSE_FILTER_STOP
	_menu_root.set_anchors_preset(Control.PRESET_FULL_RECT)
	_menu_root.gui_input.connect(_on_backdrop_input)
	_menu_root.visible = false
	add_child(_menu_root)

	var center := CenterContainer.new()
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.set_anchors_preset(Control.PRESET_FULL_RECT)
	_menu_root.add_child(center)

	# Intro
	_intro_box = _vbox(16)
	center.add_child(_intro_box)
	_intro_poem = _tl("poem", COL_TEXT)
	_intro_poem.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_intro_poem.add_theme_constant_override("line_spacing", 5)
	# Lay out the whole text first, then reveal characters - otherwise the centered lines
	# jump around while typing.
	_intro_poem.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	_intro_box.add_child(_intro_poem)
	_intro_question = _tl("question", COL_BRASS, FONT_SIZE * 2)
	_intro_question.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	_intro_question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_intro_question.add_theme_constant_override("line_spacing", 2)
	_intro_box.add_child(_intro_question)
	_intro_prompt = _tl("click", COL_MARK)
	_intro_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_intro_box.add_child(_intro_prompt)

	# Menu
	_menu_panel = PanelContainer.new()
	_menu_panel.custom_minimum_size = Vector2(470, 0)
	var sb := _flat(Color(0.04, 0.04, 0.04, 0.96), COL_BRASS.darkened(0.4), 1)
	sb.content_margin_left = 10
	sb.content_margin_right = 10
	sb.content_margin_top = 8
	sb.content_margin_bottom = 9
	_menu_panel.add_theme_stylebox_override("panel", sb)
	_menu_panel.visible = false
	center.add_child(_menu_panel)

	var vb := _vbox(4)
	_menu_panel.add_child(vb)
	var head := _hbox(6)
	vb.add_child(head)
	head.add_child(_tl("title", COL_BRASS, FONT_SIZE * 2))
	head.add_child(_spacer())
	var ver := _make_label("V" + VERSION, COL_DIM)
	ver.size_flags_vertical = Control.SIZE_SHRINK_END
	head.add_child(ver)
	vb.add_child(_tl("unofficial", COL_DIM))
	vb.add_child(_tl("credit", COL_DIM))
	vb.add_child(_separator())

	_add_option(vb, "memory_aid")
	_add_option(vb, "cheat")
	_add_option(vb, "duel")
	_add_option(vb, "size")
	_add_option(vb, "sharp")

	vb.add_child(_separator())
	_menu_status = _make_label("", COL_OK)
	vb.add_child(_menu_status)
	vb.add_child(_tl("scores_note", COL_DIM))
	var foot := _hbox(6)
	vb.add_child(foot)
	var f1 := _tl("f1_close", COL_DIM)
	f1.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	foot.add_child(f1)
	foot.add_child(_spacer())
	var close := _clickable_row("close")
	close.add_child(_tl("close", COL_MARK))
	foot.add_child(close)
	_options["close"] = {"row": close}


# One menu row: check box, title (string key = id), effect tag on the right, description below.
func _add_option(parent: Control, id: String) -> void:
	var row := _clickable_row(id)
	parent.add_child(row)
	var hb := _hbox(7)
	row.add_child(hb)

	var box_col := _vbox(0)          # check box at the height of the title line
	var pad := Control.new()
	pad.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pad.custom_minimum_size = Vector2(0, 2)
	box_col.add_child(pad)
	var box := Panel.new()
	box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	box.custom_minimum_size = Vector2(7, 7)
	box_col.add_child(box)
	hb.add_child(box_col)

	var vb := _vbox(1)
	vb.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	hb.add_child(vb)
	var top := _hbox(6)
	vb.add_child(top)
	var t := _tl(id, COL_TEXT)
	top.add_child(t)
	top.add_child(_spacer())
	var eff := _make_label("", COL_DIM)
	top.add_child(eff)
	vb.add_child(_tl(id + "_desc", COL_DIM))
	_options[id] = {"row": row, "box": box, "title": t, "effect": eff}


func _clickable_row(id: String) -> PanelContainer:
	var row := PanelContainer.new()
	row.mouse_filter = Control.MOUSE_FILTER_STOP
	row.add_theme_stylebox_override("panel", _style_row)
	row.gui_input.connect(_on_option_input.bind(id))
	row.mouse_entered.connect(_on_option_hover.bind(id, true))
	row.mouse_exited.connect(_on_option_hover.bind(id, false))
	return row


func _vbox(sep: int) -> VBoxContainer:
	var b := VBoxContainer.new()
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_theme_constant_override("separation", sep)
	return b


func _hbox(sep: int) -> HBoxContainer:
	var b := HBoxContainer.new()
	b.mouse_filter = Control.MOUSE_FILTER_IGNORE
	b.add_theme_constant_override("separation", sep)
	return b


func _spacer() -> Control:
	var c := Control.new()
	c.mouse_filter = Control.MOUSE_FILTER_IGNORE
	c.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	return c


func _separator() -> ColorRect:
	return _make_rect(Vector2(0, 1), Color(1, 1, 1, 0.12))


func _make_rect(min_size: Vector2, col: Color) -> ColorRect:
	var r := ColorRect.new()
	r.mouse_filter = Control.MOUSE_FILTER_IGNORE
	r.custom_minimum_size = min_size
	r.color = col
	return r


func _make_label(text: String, col: Color, size := FONT_SIZE) -> Label:
	var l := Label.new()
	l.mouse_filter = Control.MOUSE_FILTER_IGNORE
	l.text = text
	l.add_theme_font_override("font", _font)
	l.add_theme_font_size_override("font_size", size)
	l.add_theme_constant_override("line_spacing", 1)
	l.add_theme_color_override("font_color", col)
	return l


func _clear(container: Node) -> void:
	for c in container.get_children():
		container.remove_child(c)
		c.queue_free()


# The game's own pixel font without antialiasing: stays crisp at 960x540. Its fallback fonts
# (Cyrillic, Japanese, Korean, Chinese) come with it, so every game language can be shown.
func _load_font() -> Font:
	var res = load(FONT_PATH) if ResourceLoader.exists(FONT_PATH) else null
	var f: Font = res if res is Font else ThemeDB.fallback_font
	f = f.duplicate()   # a copy, so the font stays unchanged in the game itself
	if f is FontFile:
		f.antialiasing = TextServer.FONT_ANTIALIASING_NONE
		f.hinting = TextServer.HINTING_NORMAL
		f.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	return f


# ---------------------------------------------------------------- Settings

func _load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_PATH) != OK:
		return   # first start: only the memory aid is on
	_memory_aid = bool(cfg.get_value("mod", "memory_aid", true))
	_cheat = bool(cfg.get_value("mod", "cheat_order", false))
	_duel = bool(cfg.get_value("mod", "duel", false))
	_size = 2 if int(cfg.get_value("mod", "hud_size", 1)) == 2 else 1
	_sharp = bool(cfg.get_value("mod", "sharp_graphics", false))


func _save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("mod", "memory_aid", _memory_aid)
	cfg.set_value("mod", "cheat_order", _cheat)
	cfg.set_value("mod", "duel", _duel)
	cfg.set_value("mod", "hud_size", _size)
	cfg.set_value("mod", "sharp_graphics", _sharp)
	cfg.save(SETTINGS_PATH)


# ---------------------------------------------------------------- Translations
#
# One table per game language, keyed by the game's own language codes. Terms for shells, the
# dealer and Double or Nothing follow the wording each game language uses. Missing keys fall
# back to English. "%d" / "%s" are filled in by the code - keep them in every translation.

const LANG_ALIASES := {
	"BR": "PT", "ET": "EE", "UK": "UA",
	"ZH": "ZHS", "ZH_CN": "ZHS", "ZH_SG": "ZHS", "ZH_HANS": "ZHS",
	"ZH_TW": "ZHT", "ZH_HK": "ZHT", "ZH_MO": "ZHT", "ZH_HANT": "ZHT",
	"ES_419": "ES LATAM",
}

const STRINGS := {
	"EN": {
		"poem": "THE NEON HUMS. THE DOOR SWINGS TO.\nAT THE TABLE: THE DEALER. ACROSS: YOU.\nRED IS DEATH, AND BLUE IS LUCK -\nWHAT'S LOADED IS LOADED. NO PASSING THE BUCK.",
		"question": "HOW DO YOU WANT TO GIVE YOUR GAME\nAN EXTRA KICK?",
		"click": "[ CLICK ]",
		"title": "MOD MENU",
		"unofficial": "UNOFFICIAL FAN MOD - NOT BY THE GAME'S DEVELOPER",
		"credit": "MOD BY RHEINWOLF - GAME BY MIKE KLUBNIKA",
		"memory_aid": "MEMORY AID",
		"memory_aid_desc": "SHOWS HOW MANY LIVE AND BLANK SHELLS ARE LEFT.\nONLY WHAT YOU COULD KEEP TRACK OF YOURSELF.",
		"cheat": "CHEAT MODE",
		"cheat_desc": "ALSO SHOWS THE EXACT ORDER, ALL THE TIME.",
		"duel": "DUEL MODE",
		"duel_desc": "THE DEALER KNOWS EVERY SHELL TOO. CARDS ON THE TABLE.",
		"size": "LARGE DISPLAY",
		"size_desc": "DOUBLES THE SIZE OF THE DISPLAY IN THE TOP LEFT.",
		"sharp": "SHARP GRAPHICS",
		"sharp_desc": "3D AT FULL RESOLUTION INSTEAD OF 960X540. CHANGES THE LOOK.",
		"eff_open": "LEADERBOARD STAYS OPEN",
		"eff_block": "BLOCKS LEADERBOARD",
		"eff_exp": "EXPERIMENTAL",
		"eff_confirm": "CLICK AGAIN TO CONFIRM",
		"this_ok": "THIS RUN: LEADERBOARD POSSIBLE",
		"this_no": "THIS RUN: NO LEADERBOARD - %s",
		"this_void": "THIS RUN: CHEATS INACTIVE (NO LEADERBOARD PROTECTION)",
		"next_ok": "NEXT RUN: LEADERBOARD POSSIBLE",
		"next_no": "NEXT RUN: NO LEADERBOARD - %s",
		"was_cheat": "CHEAT MODE WAS ON",
		"was_duel": "DUEL MODE WAS ON",
		"on_cheat": "CHEAT MODE IS ON",
		"on_duel": "DUEL MODE IS ON",
		"scores_note": "THE GAME ONLY UPLOADS SCORES IN DOUBLE OR NOTHING.",
		"f1_close": "F1 = CLOSE",
		"close": "[ CLOSE ]",
		"live": "%d LIVE",
		"blank": "%d BLANK",
		"hud_yellow": "YELLOW = IN THE CHAMBER",
		"hud_flipped": "CHAMBER: INVERTED, UNKNOWN",
		"hud_duel": "DUEL",
		"hud_no_protect": "CHEATS OFF: NO LEADERBOARD PROTECTION",
		"hud_hint": "F1 = MOD MENU",
		"board_yes": "LEADERBOARD: YES",
		"board_no": "LEADERBOARD: NO",
		"mp_off": "MOD MENU IS OFF IN MULTIPLAYER",
	},
	"EE": {
		"poem": "NEOON SUMISEB. UKS LÖÖB KINNI. EES ON LAUD.\nSEAL DIILER. VASTAS SINA - JA SU HAUD.\nPUNANE ON SURM JA SININE ON PÄÄS -\nMIS RAUAS ON, SEE ON SAATUSE KÄES.",
		"question": "KUIDAS TAHAD OMA MÄNGULE\nVEIDI VÜRTSI LISADA?",
		"click": "[ KLÕPSA ]",
		"title": "MODIMENÜÜ",
		"unofficial": "MITTEAMETLIK FÄNNIMOD - MITTE MÄNGU ARENDAJALT",
		"credit": "MODI AUTOR: RHEINWOLF - MÄNGU AUTOR: MIKE KLUBNIKA",
		"memory_aid": "MEELESPEA",
		"memory_aid_desc": "NÄITAB, MITU TERAVAT JA TÜHJA ON VEEL ALLES.\nAINULT SEDA, MIDA SAAKSID KA ISE MEELES PIDADA.",
		"cheat": "PETUREŽIIM",
		"cheat_desc": "NÄITAB LISAKS KOGU AEG TÄPSET JÄRJESTUST.",
		"duel": "DUELLIREŽIIM",
		"duel_desc": "KA DIILER TEAB IGAT PADRUNIT. KAARDID LAUAL.",
		"size": "SUUR NÄIDIK",
		"size_desc": "KAHEKORDISTAB NÄIDIKU ÜLEVAL VASAKUL.",
		"sharp": "TERAV GRAAFIKA",
		"sharp_desc": "3D TÄISRESOLUTSIOONIS 960X540 ASEMEL. MUUDAB VÄLIMUST.",
		"eff_open": "EDETABEL JÄÄB AVATUKS",
		"eff_block": "LUKUSTAB EDETABELI",
		"eff_exp": "EKSPERIMENTAALNE",
		"eff_confirm": "KINNITAMISEKS KLÕPSA UUESTI",
		"this_ok": "SEE MÄNG: EDETABEL VÕIMALIK",
		"this_no": "SEE MÄNG: EDETABELIT POLE - %s",
		"this_void": "SEE MÄNG: PETUD EI TÖÖTA (EDETABELI KAITSE PUUDUB)",
		"next_ok": "JÄRGMINE MÄNG: EDETABEL VÕIMALIK",
		"next_no": "JÄRGMINE MÄNG: EDETABELIT POLE - %s",
		"was_cheat": "PETUREŽIIM OLI SEES",
		"was_duel": "DUELLIREŽIIM OLI SEES",
		"on_cheat": "PETUREŽIIM ON SEES",
		"on_duel": "DUELLIREŽIIM ON SEES",
		"scores_note": "MÄNG LAADIB TULEMUSI ÜLES AINULT\nREŽIIMIS TOPELT VÕI MITTE MIDAGI.",
		"f1_close": "F1 = SULGE",
		"close": "[ SULGE ]",
		"live": "TERAVAID %d",
		"blank": "TÜHJE %d",
		"hud_yellow": "KOLLANE = RAUAS",
		"hud_flipped": "RAUAS: ÜMBER POORATUD, TEADMATA",
		"hud_duel": "DUELL",
		"hud_no_protect": "PETUD VÄLJAS: EDETABELI KAITSE PUUDUB",
		"hud_hint": "F1 = MODIMENÜÜ",
		"board_yes": "EDETABEL: JAH",
		"board_no": "EDETABEL: EI",
		"mp_off": "MODIMENÜÜ ON MITMIKMÄNGUS VÄLJAS",
	},
	"RU": {
		"poem": "ГУДИТ НЕОН. ДВЕРЬ ЗАХЛОПНУЛАСЬ ВДРУГ.\nЗА СТОЛОМ - ДИЛЕР. НАПРОТИВ - ТЫ, МОЙ ДРУГ.\nКРАСНЫЙ - СМЕРТЬ, А СИНИЙ - ПОВЕЗЁТ.\nЧТО ЛЕЖИТ В СТВОЛЕ - НИКТО НЕ ЗАБЕРЁТ.",
		"question": "КАК ТЫ ХОЧЕШЬ ДОБАВИТЬ\nОСТРОТЫ В СВОЮ ИГРУ?",
		"click": "[ НАЖМИ ]",
		"title": "МОД-МЕНЮ",
		"unofficial": "НЕОФИЦИАЛЬНЫЙ ФАНАТСКИЙ МОД - НЕ ОТ РАЗРАБОТЧИКА ИГРЫ",
		"credit": "АВТОР МОДА: RHEINWOLF - АВТОР ИГРЫ: MIKE KLUBNIKA",
		"memory_aid": "ПОДСКАЗКА",
		"memory_aid_desc": "ПОКАЗЫВАЕТ, СКОЛЬКО ОСТАЛОСЬ БОЕВЫХ И ХОЛОСТЫХ.\nТОЛЬКО ТО, ЧТО МОЖНО ЗАПОМНИТЬ САМОСТОЯТЕЛЬНО.",
		"cheat": "РЕЖИМ ЧИТОВ",
		"cheat_desc": "ДОПОЛНИТЕЛЬНО ВСЕГДА ПОКАЗЫВАЕТ ТОЧНЫЙ ПОРЯДОК.",
		"duel": "РЕЖИМ ДУЭЛИ",
		"duel_desc": "ДИЛЕР ТОЖЕ ЗНАЕТ КАЖДЫЙ ПАТРОН. КАРТЫ НА СТОЛ.",
		"size": "КРУПНАЯ ПАНЕЛЬ",
		"size_desc": "УВЕЛИЧИВАЕТ ПАНЕЛЬ СЛЕВА ВВЕРХУ ВДВОЕ.",
		"sharp": "ЧЁТКАЯ ГРАФИКА",
		"sharp_desc": "3D В ПОЛНОМ РАЗРЕШЕНИИ ВМЕСТО 960X540. МЕНЯЕТ ВИД.",
		"eff_open": "ТАБЛИЦА ЛИДЕРОВ ОТКРЫТА",
		"eff_block": "БЛОКИРУЕТ ТАБЛИЦУ ЛИДЕРОВ",
		"eff_exp": "ЭКСПЕРИМЕНТАЛЬНО",
		"eff_confirm": "НАЖМИ ЕЩЁ РАЗ ДЛЯ ПОДТВЕРЖДЕНИЯ",
		"this_ok": "ЭТОТ ЗАБЕГ: ТАБЛИЦА ЛИДЕРОВ ДОСТУПНА",
		"this_no": "ЭТОТ ЗАБЕГ: БЕЗ ТАБЛИЦЫ ЛИДЕРОВ - %s",
		"this_void": "ЭТОТ ЗАБЕГ: ЧИТЫ НЕ РАБОТАЮТ (НЕТ ЗАЩИТЫ ТАБЛИЦЫ)",
		"next_ok": "СЛЕДУЮЩИЙ ЗАБЕГ: ТАБЛИЦА ЛИДЕРОВ ДОСТУПНА",
		"next_no": "СЛЕДУЮЩИЙ ЗАБЕГ: БЕЗ ТАБЛИЦЫ ЛИДЕРОВ - %s",
		"was_cheat": "БЫЛ ВКЛЮЧЁН РЕЖИМ ЧИТОВ",
		"was_duel": "БЫЛ ВКЛЮЧЁН РЕЖИМ ДУЭЛИ",
		"on_cheat": "ВКЛЮЧЁН РЕЖИМ ЧИТОВ",
		"on_duel": "ВКЛЮЧЁН РЕЖИМ ДУЭЛИ",
		"scores_note": "ИГРА ЗАГРУЖАЕТ СЧЁТ ТОЛЬКО В РЕЖИМЕ «ВСЕ ИЛИ НИЧЕГО».",
		"f1_close": "F1 = ЗАКРЫТЬ",
		"close": "[ ЗАКРЫТЬ ]",
		"live": "БОЕВЫХ %d",
		"blank": "ХОЛОСТЫХ %d",
		"hud_yellow": "ЖЁЛТЫЙ = В СТВОЛЕ",
		"hud_flipped": "В СТВОЛЕ: ИНВЕРТИРОВАН, НЕИЗВЕСТНО",
		"hud_duel": "ДУЭЛЬ",
		"hud_no_protect": "ЧИТЫ ВЫКЛ.: НЕТ ЗАЩИТЫ ТАБЛИЦЫ",
		"hud_hint": "F1 = МОД-МЕНЮ",
		"board_yes": "ТАБЛИЦА ЛИДЕРОВ: ДА",
		"board_no": "ТАБЛИЦА ЛИДЕРОВ: НЕТ",
		"mp_off": "МОД-МЕНЮ ОТКЛЮЧЕНО В МУЛЬТИПЛЕЕРЕ",
	},
	"ES LATAM": {
		"poem": "ZUMBA EL NEÓN. PARPADEA LA LUZ.\nEN LA MESA, EL DEALER. ENFRENTE: TÚ.\nROJO ES LA MUERTE, Y AZUL ES LA SUERTE -\nLO QUE HAY EN EL CAÑÓN, NADIE LO REVIERTE.",
		"question": "¿CÓMO QUIERES DARLE A TU PARTIDA\nUN TOQUE EXTRA?",
		"click": "[ HAZ CLIC ]",
		"title": "MENÚ DE MODS",
		"unofficial": "MOD NO OFICIAL DE FANS - NO ES DEL DESARROLLADOR DEL JUEGO",
		"credit": "MOD DE RHEINWOLF - JUEGO DE MIKE KLUBNIKA",
		"memory_aid": "AYUDA DE MEMORIA",
		"memory_aid_desc": "MUESTRA CUÁNTAS BALAS CARGADAS Y DE FOGUEO QUEDAN.\nSOLO LO QUE TAMBIÉN PODRÍAS RECORDAR TÚ.",
		"cheat": "MODO TRAMPA",
		"cheat_desc": "ADEMÁS MUESTRA SIEMPRE EL ORDEN EXACTO.",
		"duel": "MODO DUELO",
		"duel_desc": "EL DEALER TAMBIÉN CONOCE CADA BALA. CARTAS SOBRE LA MESA.",
		"size": "PANEL GRANDE",
		"size_desc": "DUPLICA EL PANEL DE ARRIBA A LA IZQUIERDA.",
		"sharp": "GRÁFICOS NÍTIDOS",
		"sharp_desc": "3D A RESOLUCIÓN COMPLETA EN VEZ DE 960X540. CAMBIA EL ASPECTO.",
		"eff_open": "CLASIFICACIÓN ABIERTA",
		"eff_block": "BLOQUEA LA CLASIFICACIÓN",
		"eff_exp": "EXPERIMENTAL",
		"eff_confirm": "HAZ CLIC OTRA VEZ PARA CONFIRMAR",
		"this_ok": "ESTA PARTIDA: CLASIFICACIÓN POSIBLE",
		"this_no": "ESTA PARTIDA: SIN CLASIFICACIÓN - %s",
		"this_void": "ESTA PARTIDA: TRAMPAS SIN EFECTO (FALTA LA PROTECCIÓN)",
		"next_ok": "PRÓXIMA PARTIDA: CLASIFICACIÓN POSIBLE",
		"next_no": "PRÓXIMA PARTIDA: SIN CLASIFICACIÓN - %s",
		"was_cheat": "EL MODO TRAMPA ESTUVO ACTIVO",
		"was_duel": "EL MODO DUELO ESTUVO ACTIVO",
		"on_cheat": "MODO TRAMPA ACTIVO",
		"on_duel": "MODO DUELO ACTIVO",
		"scores_note": "EL JUEGO SOLO SUBE PUNTUACIONES EN DOBLE O NADA.",
		"f1_close": "F1 = CERRAR",
		"close": "[ CERRAR ]",
		"live": "CARGADAS %d",
		"blank": "DE FOGUEO %d",
		"hud_yellow": "AMARILLO = EN LA RECÁMARA",
		"hud_flipped": "EN LA RECÁMARA: INVERTIDA, DESCONOCIDA",
		"hud_duel": "DUELO",
		"hud_no_protect": "TRAMPAS DESACTIVADAS: FALTA LA PROTECCIÓN",
		"hud_hint": "F1 = MENÚ DE MODS",
		"board_yes": "CLASIFICACIÓN: SÍ",
		"board_no": "CLASIFICACIÓN: NO",
		"mp_off": "EL MENÚ DE MODS ESTÁ DESACTIVADO EN MULTIJUGADOR",
	},
	"ES": {
		"poem": "ZUMBA EL NEÓN. PARPADEA LA LUZ.\nEN LA MESA, EL REPARTIDOR. ENFRENTE: TÚ.\nROJO ES LA MUERTE, Y AZUL ES LA SUERTE -\nLO QUE HAY EN EL CAÑÓN, NADIE LO REVIERTE.",
		"question": "¿CÓMO QUIERES DARLE A TU PARTIDA\nUN TOQUE EXTRA?",
		"click": "[ HAZ CLIC ]",
		"title": "MENÚ DE MODS",
		"unofficial": "MOD NO OFICIAL DE FANS - NO ES DEL DESARROLLADOR DEL JUEGO",
		"credit": "MOD DE RHEINWOLF - JUEGO DE MIKE KLUBNIKA",
		"memory_aid": "AYUDA DE MEMORIA",
		"memory_aid_desc": "MUESTRA CUÁNTAS BALAS CARGADAS Y DE FOGUEO QUEDAN.\nSOLO LO QUE TAMBIÉN PODRÍAS RECORDAR TÚ.",
		"cheat": "MODO TRAMPA",
		"cheat_desc": "ADEMÁS MUESTRA SIEMPRE EL ORDEN EXACTO.",
		"duel": "MODO DUELO",
		"duel_desc": "EL REPARTIDOR TAMBIÉN CONOCE CADA BALA. CARTAS SOBRE LA MESA.",
		"size": "PANEL GRANDE",
		"size_desc": "DUPLICA EL PANEL DE ARRIBA A LA IZQUIERDA.",
		"sharp": "GRÁFICOS NÍTIDOS",
		"sharp_desc": "3D A RESOLUCIÓN COMPLETA EN VEZ DE 960X540. CAMBIA EL ASPECTO.",
		"eff_open": "CLASIFICACIÓN ABIERTA",
		"eff_block": "BLOQUEA LA CLASIFICACIÓN",
		"eff_exp": "EXPERIMENTAL",
		"eff_confirm": "HAZ CLIC OTRA VEZ PARA CONFIRMAR",
		"this_ok": "ESTA PARTIDA: CLASIFICACIÓN POSIBLE",
		"this_no": "ESTA PARTIDA: SIN CLASIFICACIÓN - %s",
		"this_void": "ESTA PARTIDA: TRAMPAS SIN EFECTO (FALTA LA PROTECCIÓN)",
		"next_ok": "PRÓXIMA PARTIDA: CLASIFICACIÓN POSIBLE",
		"next_no": "PRÓXIMA PARTIDA: SIN CLASIFICACIÓN - %s",
		"was_cheat": "EL MODO TRAMPA ESTUVO ACTIVO",
		"was_duel": "EL MODO DUELO ESTUVO ACTIVO",
		"on_cheat": "MODO TRAMPA ACTIVO",
		"on_duel": "MODO DUELO ACTIVO",
		"scores_note": "EL JUEGO SOLO SUBE PUNTUACIONES EN DOBLE O NADA.",
		"f1_close": "F1 = CERRAR",
		"close": "[ CERRAR ]",
		"live": "CARGADAS %d",
		"blank": "DE FOGUEO %d",
		"hud_yellow": "AMARILLO = EN LA RECÁMARA",
		"hud_flipped": "EN LA RECÁMARA: INVERTIDA, DESCONOCIDA",
		"hud_duel": "DUELO",
		"hud_no_protect": "TRAMPAS DESACTIVADAS: FALTA LA PROTECCIÓN",
		"hud_hint": "F1 = MENÚ DE MODS",
		"board_yes": "CLASIFICACIÓN: SÍ",
		"board_no": "CLASIFICACIÓN: NO",
		"mp_off": "EL MENÚ DE MODS ESTÁ DESACTIVADO EN MULTIJUGADOR",
	},
	"FR": {
		"poem": "LE NÉON BOURDONNE. LA PORTE EST CLOSE.\nÀ LA TABLE, LE DONNEUR. EN FACE : TOI. ON OSE ?\nLE ROUGE, C'EST LA MORT, ET LE BLEU, LA CHANCE -\nCE QUI EST DANS LE CANON, NUL N'EN CHANGE LA SENTENCE.",
		"question": "COMMENT VEUX-TU PIMENTER\nTA PARTIE ?",
		"click": "[ CLIQUER ]",
		"title": "MENU MOD",
		"unofficial": "MOD DE FAN NON OFFICIEL - PAS DU DÉVELOPPEUR DU JEU",
		"credit": "MOD DE RHEINWOLF - JEU DE MIKE KLUBNIKA",
		"memory_aid": "AIDE-MÉMOIRE",
		"memory_aid_desc": "MONTRE COMBIEN DE CARTOUCHES RÉELLES ET INERTES IL RESTE.\nSEULEMENT CE QUE TU POURRAIS RETENIR TOI-MÊME.",
		"cheat": "MODE TRICHE",
		"cheat_desc": "AFFICHE EN PLUS L'ORDRE EXACT, EN PERMANENCE.",
		"duel": "MODE DUEL",
		"duel_desc": "LE DONNEUR CONNAÎT AUSSI CHAQUE CARTOUCHE. CARTES SUR TABLE.",
		"size": "GRAND AFFICHAGE",
		"size_desc": "DOUBLE LA TAILLE DE L'AFFICHAGE EN HAUT À GAUCHE.",
		"sharp": "GRAPHISMES NETS",
		"sharp_desc": "3D EN PLEINE RÉSOLUTION AU LIEU DE 960X540. CHANGE LE RENDU.",
		"eff_open": "CLASSEMENT OUVERT",
		"eff_block": "BLOQUE LE CLASSEMENT",
		"eff_exp": "EXPÉRIMENTAL",
		"eff_confirm": "CLIQUE ENCORE POUR CONFIRMER",
		"this_ok": "CETTE PARTIE : CLASSEMENT POSSIBLE",
		"this_no": "CETTE PARTIE : PAS DE CLASSEMENT - %s",
		"this_void": "CETTE PARTIE : TRICHES INACTIVES (PAS DE PROTECTION)",
		"next_ok": "PROCHAINE PARTIE : CLASSEMENT POSSIBLE",
		"next_no": "PROCHAINE PARTIE : PAS DE CLASSEMENT - %s",
		"was_cheat": "LE MODE TRICHE ÉTAIT ACTIF",
		"was_duel": "LE MODE DUEL ÉTAIT ACTIF",
		"on_cheat": "MODE TRICHE ACTIF",
		"on_duel": "MODE DUEL ACTIF",
		"scores_note": "LE JEU N'ENVOIE LES SCORES QU'EN QUITTE OU DOUBLE.",
		"f1_close": "F1 = FERMER",
		"close": "[ FERMER ]",
		"live": "RÉELLES %d",
		"blank": "INERTES %d",
		"hud_yellow": "JAUNE = DANS LA CHAMBRE",
		"hud_flipped": "CHAMBRE : INVERSÉE, INCONNUE",
		"hud_duel": "DUEL",
		"hud_no_protect": "TRICHES OFF : PAS DE PROTECTION DU CLASSEMENT",
		"hud_hint": "F1 = MENU MOD",
		"board_yes": "CLASSEMENT : OUI",
		"board_no": "CLASSEMENT : NON",
		"mp_off": "LE MENU MOD EST DÉSACTIVÉ EN MULTIJOUEUR",
	},
	"IT": {
		"poem": "RONZA IL NEON. LA PORTA NON SI APRE PIÙ.\nAL TAVOLO, IL BANCO. DI FRONTE: TU.\nIL ROSSO È LA MORTE, IL BLU LA SORTE -\nQUEL CHE È IN CANNA, NESSUNO LO RIPORTA.",
		"question": "COME VUOI DARE AL TUO GIOCO\nUNA SCOSSA IN PIÙ?",
		"click": "[ CLICCA ]",
		"title": "MENU MOD",
		"unofficial": "MOD NON UFFICIALE DI UN FAN - NON DELLO SVILUPPATORE DEL GIOCO",
		"credit": "MOD DI RHEINWOLF - GIOCO DI MIKE KLUBNIKA",
		"memory_aid": "PROMEMORIA",
		"memory_aid_desc": "MOSTRA QUANTI COLPI VERI E A SALVE RESTANO.\nSOLO CIÒ CHE POTRESTI RICORDARE ANCHE TU.",
		"cheat": "MODALITÀ TRUCCHI",
		"cheat_desc": "MOSTRA ANCHE L'ORDINE ESATTO, SEMPRE.",
		"duel": "MODALITÀ DUELLO",
		"duel_desc": "ANCHE IL BANCO CONOSCE OGNI COLPO. CARTE IN TAVOLA.",
		"size": "INDICATORE GRANDE",
		"size_desc": "RADDOPPIA L'INDICATORE IN ALTO A SINISTRA.",
		"sharp": "GRAFICA NITIDA",
		"sharp_desc": "3D A PIENA RISOLUZIONE INVECE DI 960X540. CAMBIA L'ASPETTO.",
		"eff_open": "CLASSIFICA APERTA",
		"eff_block": "BLOCCA LA CLASSIFICA",
		"eff_exp": "SPERIMENTALE",
		"eff_confirm": "CLICCA ANCORA PER CONFERMARE",
		"this_ok": "QUESTA PARTITA: CLASSIFICA POSSIBILE",
		"this_no": "QUESTA PARTITA: NIENTE CLASSIFICA - %s",
		"this_void": "QUESTA PARTITA: TRUCCHI INATTIVI (MANCA LA PROTEZIONE)",
		"next_ok": "PROSSIMA PARTITA: CLASSIFICA POSSIBILE",
		"next_no": "PROSSIMA PARTITA: NIENTE CLASSIFICA - %s",
		"was_cheat": "LA MODALITÀ TRUCCHI ERA ATTIVA",
		"was_duel": "LA MODALITÀ DUELLO ERA ATTIVA",
		"on_cheat": "MODALITÀ TRUCCHI ATTIVA",
		"on_duel": "MODALITÀ DUELLO ATTIVA",
		"scores_note": "IL GIOCO CARICA I PUNTEGGI SOLO IN LASCIA O RADDOPPIA.",
		"f1_close": "F1 = CHIUDI",
		"close": "[ CHIUDI ]",
		"live": "VERI %d",
		"blank": "A SALVE %d",
		"hud_yellow": "GIALLO = IN CANNA",
		"hud_flipped": "IN CANNA: INVERTITO, SCONOSCIUTO",
		"hud_duel": "DUELLO",
		"hud_no_protect": "TRUCCHI OFF: MANCA LA PROTEZIONE CLASSIFICA",
		"hud_hint": "F1 = MENU MOD",
		"board_yes": "CLASSIFICA: SÌ",
		"board_no": "CLASSIFICA: NO",
		"mp_off": "IL MENU MOD È DISATTIVATO IN MULTIGIOCATORE",
	},
	"JA": {
		"poem": "ネオンが唸る。扉が閉まる。\nテーブルにディーラー。向かいに、あなた。\n赤は死。青は幸運。\n装填されたものは、もう戻らない。",
		"question": "このゲームに、どんな\nスパイスを加える？",
		"click": "[ クリック ]",
		"title": "MODメニュー",
		"unofficial": "非公式ファンMOD - ゲーム開発者によるものではありません",
		"credit": "MOD制作：RHEINWOLF - ゲーム制作：MIKE KLUBNIKA",
		"memory_aid": "記憶サポート",
		"memory_aid_desc": "残りの実弾と空包の数を表示。\n自分でも覚えておける情報だけ。",
		"cheat": "チートモード",
		"cheat_desc": "さらに正確な順番を常に表示。",
		"duel": "デュエルモード",
		"duel_desc": "ディーラーも全ての弾を知っている。手の内は公開。",
		"size": "大きい表示",
		"size_desc": "左上の表示を2倍にする。",
		"sharp": "高精細グラフィック",
		"sharp_desc": "3Dを960X540ではなくフル解像度で描画。見た目が変わる。",
		"eff_open": "リーダーボード有効のまま",
		"eff_block": "リーダーボード無効",
		"eff_exp": "実験的",
		"eff_confirm": "もう一度クリックで確定",
		"this_ok": "このラン：リーダーボード対象",
		"this_no": "このラン：リーダーボード対象外 - %s",
		"this_void": "このラン：チート無効（リーダーボード保護なし）",
		"next_ok": "次のラン：リーダーボード対象",
		"next_no": "次のラン：リーダーボード対象外 - %s",
		"was_cheat": "チートモードがオンだった",
		"was_duel": "デュエルモードがオンだった",
		"on_cheat": "チートモードがオン",
		"on_duel": "デュエルモードがオン",
		"scores_note": "スコアが送信されるのはダブル・オア・ナッシングのみ。",
		"f1_close": "F1 = 閉じる",
		"close": "[ 閉じる ]",
		"live": "実弾 %d",
		"blank": "空包 %d",
		"hud_yellow": "黄色 = 装填中",
		"hud_flipped": "装填中：反転済み、不明",
		"hud_duel": "デュエル",
		"hud_no_protect": "チート停止：リーダーボード保護なし",
		"hud_hint": "F1 = MODメニュー",
		"board_yes": "リーダーボード：対象",
		"board_no": "リーダーボード：対象外",
		"mp_off": "MODメニューはマルチプレイでは無効",
	},
	"KO": {
		"poem": "네온이 웅웅댄다. 문이 닫힌다.\n테이블엔 딜러. 맞은편엔 당신.\n빨강은 죽음, 파랑은 행운.\n장전된 것은 되돌릴 수 없다.",
		"question": "어떻게 게임에\n짜릿함을 더해 볼래?",
		"click": "[ 클릭 ]",
		"title": "모드 메뉴",
		"unofficial": "비공식 팬 모드 - 게임 개발자가 만든 것이 아님",
		"credit": "모드 제작: RHEINWOLF - 게임 제작: MIKE KLUBNIKA",
		"memory_aid": "기억 보조",
		"memory_aid_desc": "남은 실탄과 공포탄 수를 보여 줌.\n스스로도 기억할 수 있는 정보만.",
		"cheat": "치트 모드",
		"cheat_desc": "정확한 순서를 항상 추가로 보여 줌.",
		"duel": "결투 모드",
		"duel_desc": "딜러도 모든 탄을 안다. 패를 모두 공개.",
		"size": "큰 표시",
		"size_desc": "왼쪽 위 표시를 2배로 키움.",
		"sharp": "선명한 그래픽",
		"sharp_desc": "3D를 960X540 대신 전체 해상도로. 분위기가 달라짐.",
		"eff_open": "리더보드 유지",
		"eff_block": "리더보드 차단",
		"eff_exp": "실험적",
		"eff_confirm": "확인하려면 다시 클릭",
		"this_ok": "이번 판: 리더보드 가능",
		"this_no": "이번 판: 리더보드 불가 - %s",
		"this_void": "이번 판: 치트 무효 (리더보드 보호 없음)",
		"next_ok": "다음 판: 리더보드 가능",
		"next_no": "다음 판: 리더보드 불가 - %s",
		"was_cheat": "치트 모드가 켜져 있었음",
		"was_duel": "결투 모드가 켜져 있었음",
		"on_cheat": "치트 모드 켜짐",
		"on_duel": "결투 모드 켜짐",
		"scores_note": "점수는 더블 아니면 꽝 모드에서만 업로드됨.",
		"f1_close": "F1 = 닫기",
		"close": "[ 닫기 ]",
		"live": "실탄 %d",
		"blank": "공포탄 %d",
		"hud_yellow": "노란색 = 약실 안",
		"hud_flipped": "약실: 뒤집힘, 알 수 없음",
		"hud_duel": "결투",
		"hud_no_protect": "치트 꺼짐: 리더보드 보호 없음",
		"hud_hint": "F1 = 모드 메뉴",
		"board_yes": "리더보드: 가능",
		"board_no": "리더보드: 불가",
		"mp_off": "멀티플레이에서는 모드 메뉴가 꺼져 있음",
	},
	"PL": {
		"poem": "BRZĘCZY NEON. ZA TOBĄ ZAMKNĘŁY SIĘ DRZWI.\nPRZY STOLE KRUPIER, A NAPRZECIW - TY.\nCZERWONY TO ŚMIERĆ, A NIEBIESKI SZCZĘŚCIE -\nCO W LUFIE, NIE WRÓCI NA SWOJE MIEJSCE.",
		"question": "JAK CHCESZ DODAĆ SWOJEJ GRZE\nODROBINĘ DRESZCZYKU?",
		"click": "[ KLIKNIJ ]",
		"title": "MENU MODA",
		"unofficial": "NIEOFICJALNY MOD FANA - NIE OD TWÓRCY GRY",
		"credit": "AUTOR MODA: RHEINWOLF - AUTOR GRY: MIKE KLUBNIKA",
		"memory_aid": "PODPOWIEDŹ",
		"memory_aid_desc": "POKAZUJE, ILE OSTRYCH I ŚLEPYCH NABOJÓW ZOSTAŁO.\nTYLKO TO, CO MOŻNA ZAPAMIĘTAĆ SAMODZIELNIE.",
		"cheat": "TRYB OSZUSTWA",
		"cheat_desc": "DODATKOWO ZAWSZE POKAZUJE DOKŁADNĄ KOLEJNOŚĆ.",
		"duel": "TRYB POJEDYNKU",
		"duel_desc": "KRUPIER TEŻ ZNA KAŻDY NABÓJ. KARTY NA STÓŁ.",
		"size": "DUŻY WSKAŹNIK",
		"size_desc": "PODWAJA WSKAŹNIK W LEWYM GÓRNYM ROGU.",
		"sharp": "OSTRA GRAFIKA",
		"sharp_desc": "3D W PEŁNEJ ROZDZIELCZOŚCI ZAMIAST 960X540. ZMIENIA WYGLĄD.",
		"eff_open": "RANKING POZOSTAJE OTWARTY",
		"eff_block": "BLOKUJE RANKING",
		"eff_exp": "EKSPERYMENTALNE",
		"eff_confirm": "KLIKNIJ PONOWNIE, BY POTWIERDZIĆ",
		"this_ok": "TA ROZGRYWKA: RANKING MOŻLIWY",
		"this_no": "TA ROZGRYWKA: BEZ RANKINGU - %s",
		"this_void": "TA ROZGRYWKA: OSZUSTWA NIEAKTYWNE (BRAK OCHRONY RANKINGU)",
		"next_ok": "NASTĘPNA ROZGRYWKA: RANKING MOŻLIWY",
		"next_no": "NASTĘPNA ROZGRYWKA: BEZ RANKINGU - %s",
		"was_cheat": "TRYB OSZUSTWA BYŁ WŁĄCZONY",
		"was_duel": "TRYB POJEDYNKU BYŁ WŁĄCZONY",
		"on_cheat": "TRYB OSZUSTWA WŁĄCZONY",
		"on_duel": "TRYB POJEDYNKU WŁĄCZONY",
		"scores_note": "GRA WYSYŁA WYNIKI TYLKO W TRYBIE PODWÓJNA STAWKA ALBO NIC.",
		"f1_close": "F1 = ZAMKNIJ",
		"close": "[ ZAMKNIJ ]",
		"live": "OSTRE %d",
		"blank": "ŚLEPE %d",
		"hud_yellow": "ŻÓŁTY = W KOMORZE",
		"hud_flipped": "W KOMORZE: ODWRÓCONY, NIEZNANY",
		"hud_duel": "POJEDYNEK",
		"hud_no_protect": "OSZUSTWA WYŁ.: BRAK OCHRONY RANKINGU",
		"hud_hint": "F1 = MENU MODA",
		"board_yes": "RANKING: TAK",
		"board_no": "RANKING: NIE",
		"mp_off": "MENU MODA JEST WYŁĄCZONE W TRYBIE WIELOOSOBOWYM",
	},
	"PT": {
		"poem": "O NÉON ZUMBE. A PORTA FECHA-SE ATRÁS.\nÀ MESA, O DEALER. EM FRENTE, TU ESTÁS.\nVERMELHO É A MORTE, AZUL É A SORTE -\nO QUE ESTÁ NO CANO NÃO VOLTA, POR MAIS FORTE.",
		"question": "COMO QUERES DAR AO TEU JOGO\nUM POUCO MAIS DE EMOÇÃO?",
		"click": "[ CLICA ]",
		"title": "MENU DE MODS",
		"unofficial": "MOD NÃO OFICIAL DE FÃ - NÃO É DO PROGRAMADOR DO JOGO",
		"credit": "MOD DE RHEINWOLF - JOGO DE MIKE KLUBNIKA",
		"memory_aid": "AJUDA DE MEMÓRIA",
		"memory_aid_desc": "MOSTRA QUANTAS MUNIÇÕES REAIS E SEM BALA RESTAM.\nSÓ O QUE TAMBÉM CONSEGUIRIAS MEMORIZAR.",
		"cheat": "MODO TRAPAÇA",
		"cheat_desc": "MOSTRA TAMBÉM A ORDEM EXATA, O TEMPO TODO.",
		"duel": "MODO DUELO",
		"duel_desc": "O DEALER TAMBÉM CONHECE CADA MUNIÇÃO. CARTAS NA MESA.",
		"size": "PAINEL GRANDE",
		"size_desc": "DUPLICA O PAINEL NO CANTO SUPERIOR ESQUERDO.",
		"sharp": "GRÁFICOS NÍTIDOS",
		"sharp_desc": "3D EM RESOLUÇÃO TOTAL EM VEZ DE 960X540. MUDA O VISUAL.",
		"eff_open": "CLASSIFICAÇÃO ABERTA",
		"eff_block": "BLOQUEIA A CLASSIFICAÇÃO",
		"eff_exp": "EXPERIMENTAL",
		"eff_confirm": "CLICA OUTRA VEZ PARA CONFIRMAR",
		"this_ok": "ESTA PARTIDA: CLASSIFICAÇÃO POSSÍVEL",
		"this_no": "ESTA PARTIDA: SEM CLASSIFICAÇÃO - %s",
		"this_void": "ESTA PARTIDA: TRAPAÇAS SEM EFEITO (FALTA A PROTEÇÃO)",
		"next_ok": "PRÓXIMA PARTIDA: CLASSIFICAÇÃO POSSÍVEL",
		"next_no": "PRÓXIMA PARTIDA: SEM CLASSIFICAÇÃO - %s",
		"was_cheat": "O MODO TRAPAÇA ESTEVE ATIVO",
		"was_duel": "O MODO DUELO ESTEVE ATIVO",
		"on_cheat": "MODO TRAPAÇA ATIVO",
		"on_duel": "MODO DUELO ATIVO",
		"scores_note": "O JOGO SÓ ENVIA PONTUAÇÕES NO MODO O DOBRO OU NADA.",
		"f1_close": "F1 = FECHAR",
		"close": "[ FECHAR ]",
		"live": "REAIS %d",
		"blank": "SEM BALA %d",
		"hud_yellow": "AMARELO = NA CÂMARA",
		"hud_flipped": "NA CÂMARA: INVERTIDA, DESCONHECIDA",
		"hud_duel": "DUELO",
		"hud_no_protect": "TRAPAÇAS DESLIGADAS: FALTA A PROTEÇÃO",
		"hud_hint": "F1 = MENU DE MODS",
		"board_yes": "CLASSIFICAÇÃO: SIM",
		"board_no": "CLASSIFICAÇÃO: NÃO",
		"mp_off": "O MENU DE MODS ESTÁ DESLIGADO NO MULTIJOGADOR",
	},
	"DE": {
		"poem": "DAS NEONLICHT SUMMT. DIE TÜR FÄLLT ZU.\nAM TISCH DER DEALER. GEGENÜBER: DU.\nROT IST DER TOD, UND BLAU IST DAS GLÜCK -\nWAS IM LAUF LIEGT, NIMMT KEINER ZURÜCK.",
		"question": "WIE WILLST DU DEINEM SPIELERLEBNIS\nEINEN KICK GEBEN?",
		"click": "[ KLICKEN ]",
		"title": "MOD-MENÜ",
		"unofficial": "INOFFIZIELLE FAN-MOD - NICHT VOM ENTWICKLER DES SPIELS",
		"credit": "MOD VON RHEINWOLF - SPIEL VON MIKE KLUBNIKA",
		"memory_aid": "MERKHILFE",
		"memory_aid_desc": "ZEIGT, WIE VIELE SCHARFE UND LEERE NOCH ÜBRIG SIND.\nNUR DAS, WAS DU DIR AUCH SELBST MERKEN KÖNNTEST.",
		"cheat": "CHEAT-MODUS",
		"cheat_desc": "ZEIGT ZUSÄTZLICH DAUERHAFT DIE GENAUE REIHENFOLGE.",
		"duel": "DUELL-MODUS",
		"duel_desc": "AUCH DER DEALER KENNT JEDE PATRONE. OFFENE KARTEN.",
		"size": "GROSSE ANZEIGE",
		"size_desc": "VERDOPPELT DIE ANZEIGE OBEN LINKS.",
		"sharp": "SCHARFE GRAFIK",
		"sharp_desc": "3D IN VOLLER AUFLÖSUNG STATT 960X540. ÄNDERT DEN LOOK.",
		"eff_open": "LEADERBOARD BLEIBT OFFEN",
		"eff_block": "SPERRT LEADERBOARD",
		"eff_exp": "EXPERIMENTELL",
		"eff_confirm": "NOCHMAL KLICKEN = BESTÄTIGEN",
		"this_ok": "DIESER LAUF: LEADERBOARD MÖGLICH",
		"this_no": "DIESER LAUF: KEIN LEADERBOARD - %s",
		"this_void": "DIESER LAUF: CHEATS WIRKUNGSLOS (LEADERBOARD-SCHUTZ FEHLT)",
		"next_ok": "NÄCHSTER LAUF: LEADERBOARD MÖGLICH",
		"next_no": "NÄCHSTER LAUF: KEIN LEADERBOARD - %s",
		"was_cheat": "CHEAT-MODUS WAR AN",
		"was_duel": "DUELL-MODUS WAR AN",
		"on_cheat": "CHEAT-MODUS AN",
		"on_duel": "DUELL-MODUS AN",
		"scores_note": "DAS SPIEL LÄDT SCORES NUR BEI DOPPELT ODER NICHTS HOCH.",
		"f1_close": "F1 = SCHLIESSEN",
		"close": "[ SCHLIESSEN ]",
		"live": "%d SCHARF",
		"blank": "%d LEER",
		"hud_yellow": "GELB = LIEGT IM LAUF",
		"hud_flipped": "IM LAUF: UMGEDREHT, UNBEKANNT",
		"hud_duel": "DUELL",
		"hud_no_protect": "CHEATS AUS: LEADERBOARD-SCHUTZ FEHLT",
		"hud_hint": "F1 = MOD-MENÜ",
		"board_yes": "LEADERBOARD: JA",
		"board_no": "LEADERBOARD: NEIN",
		"mp_off": "MOD-MENÜ IST IM MULTIPLAYER AUS",
	},
	"TR": {
		"poem": "NEON VIZILDIYOR. KAPI ARKANDAN KAPANDI.\nMASADA KRUPİYE. KARŞISINDA SEN, OYUN BAŞLADI.\nKIRMIZI ÖLÜMDÜR, MAVİ İSE ŞANS -\nNAMLUDAKİ GERİ DÖNMEZ. BU, ÖLÜMLE DANS.",
		"question": "OYUNUNA NASIL BİRAZ\nHEYECAN KATMAK İSTERSİN?",
		"click": "[ TIKLA ]",
		"title": "MOD MENÜSÜ",
		"unofficial": "RESMİ OLMAYAN HAYRAN MODU - OYUNUN GELİŞTİRİCİSİNDEN DEĞİL",
		"credit": "MODU YAPAN: RHEINWOLF - OYUNU YAPAN: MIKE KLUBNIKA",
		"memory_aid": "HAFIZA YARDIMI",
		"memory_aid_desc": "KAÇ GERÇEK FİŞEK VE KURUSIKI KALDIĞINI GÖSTERİR.\nSADECE KENDİN DE AKLINDA TUTABİLECEĞİN BİLGİ.",
		"cheat": "HİLE MODU",
		"cheat_desc": "EK OLARAK TAM SIRAYI SÜREKLİ GÖSTERİR.",
		"duel": "DÜELLO MODU",
		"duel_desc": "KRUPİYE DE HER FİŞEĞİ BİLİR. KARTLAR AÇIK.",
		"size": "BÜYÜK GÖSTERGE",
		"size_desc": "SOL ÜSTTEKİ GÖSTERGEYİ İKİ KATINA ÇIKARIR.",
		"sharp": "NET GRAFİK",
		"sharp_desc": "3D, 960X540 YERİNE TAM ÇÖZÜNÜRLÜKTE. GÖRÜNÜMÜ DEĞİŞTİRİR.",
		"eff_open": "SKOR TABLOSU AÇIK KALIR",
		"eff_block": "SKOR TABLOSUNU KAPATIR",
		"eff_exp": "DENEYSEL",
		"eff_confirm": "ONAYLAMAK İÇİN TEKRAR TIKLA",
		"this_ok": "BU OYUN: SKOR TABLOSU MÜMKÜN",
		"this_no": "BU OYUN: SKOR TABLOSU YOK - %s",
		"this_void": "BU OYUN: HİLELER ETKİSİZ (SKOR KORUMASI YOK)",
		"next_ok": "SONRAKİ OYUN: SKOR TABLOSU MÜMKÜN",
		"next_no": "SONRAKİ OYUN: SKOR TABLOSU YOK - %s",
		"was_cheat": "HİLE MODU AÇIKTI",
		"was_duel": "DÜELLO MODU AÇIKTI",
		"on_cheat": "HİLE MODU AÇIK",
		"on_duel": "DÜELLO MODU AÇIK",
		"scores_note": "OYUN SKORLARI SADECE YA HEP YA HİÇ MODUNDA YÜKLER.",
		"f1_close": "F1 = KAPAT",
		"close": "[ KAPAT ]",
		"live": "GERÇEK %d",
		"blank": "KURUSIKI %d",
		"hud_yellow": "SARI = NAMLUDA",
		"hud_flipped": "NAMLUDA: TERS ÇEVRİLDİ, BİLİNMİYOR",
		"hud_duel": "DÜELLO",
		"hud_no_protect": "HİLELER KAPALI: SKOR KORUMASI YOK",
		"hud_hint": "F1 = MOD MENÜSÜ",
		"board_yes": "SKOR TABLOSU: EVET",
		"board_no": "SKOR TABLOSU: HAYIR",
		"mp_off": "MOD MENÜSÜ ÇOK OYUNCULUDA KAPALI",
	},
	"UA": {
		"poem": "ГУДЕ НЕОН. ГРЮКНУЛИ ДВЕРІ НАРАЗ.\nЗА СТОЛОМ - КРУП'Є. НАВПРОТИ - ТИ. ЦЕ ТВІЙ ЧАС.\nЧЕРВОНИЙ - СМЕРТЬ, А СИНІЙ - ЦЕ ФАРТ.\nЩО В СТВОЛІ - ТОГО НЕ ВЕРНЕШ. ТАКИЙ АЗАРТ.",
		"question": "ЯК ТИ ХОЧЕШ ДОДАТИ\nГОСТРОТИ СВОЇЙ ГРІ?",
		"click": "[ НАТИСНИ ]",
		"title": "МОД-МЕНЮ",
		"unofficial": "НЕОФІЦІЙНИЙ ФАНАТСЬКИЙ МОД - НЕ ВІД РОЗРОБНИКА ГРИ",
		"credit": "АВТОР МОДУ: RHEINWOLF - АВТОР ГРИ: MIKE KLUBNIKA",
		"memory_aid": "ПІДКАЗКА",
		"memory_aid_desc": "ПОКАЗУЄ, СКІЛЬКИ ЛИШИЛОСЯ БОЙОВИХ І ХОЛОСТИХ.\nЛИШЕ ТЕ, ЩО МОЖНА ЗАПАМ'ЯТАТИ САМОСТІЙНО.",
		"cheat": "РЕЖИМ ЧИТІВ",
		"cheat_desc": "ДОДАТКОВО ЗАВЖДИ ПОКАЗУЄ ТОЧНИЙ ПОРЯДОК.",
		"duel": "РЕЖИМ ДУЕЛІ",
		"duel_desc": "КРУП'Є ТЕЖ ЗНАЄ КОЖЕН ПАТРОН. КАРТИ НА СТІЛ.",
		"size": "ВЕЛИКА ПАНЕЛЬ",
		"size_desc": "ЗБІЛЬШУЄ ПАНЕЛЬ ЗЛІВА ВГОРІ ВДВІЧІ.",
		"sharp": "ЧІТКА ГРАФІКА",
		"sharp_desc": "3D У ПОВНІЙ РОЗДІЛЬНОСТІ ЗАМІСТЬ 960X540. ЗМІНЮЄ ВИГЛЯД.",
		"eff_open": "ТАБЛИЦЯ ЛІДЕРІВ ВІДКРИТА",
		"eff_block": "БЛОКУЄ ТАБЛИЦЮ ЛІДЕРІВ",
		"eff_exp": "ЕКСПЕРИМЕНТАЛЬНО",
		"eff_confirm": "НАТИСНИ ЩЕ РАЗ, ЩОБ ПІДТВЕРДИТИ",
		"this_ok": "ЦЕЙ ЗАБІГ: ТАБЛИЦЯ ЛІДЕРІВ ДОСТУПНА",
		"this_no": "ЦЕЙ ЗАБІГ: БЕЗ ТАБЛИЦІ ЛІДЕРІВ - %s",
		"this_void": "ЦЕЙ ЗАБІГ: ЧИТИ НЕ ПРАЦЮЮТЬ (НЕМАЄ ЗАХИСТУ ТАБЛИЦІ)",
		"next_ok": "НАСТУПНИЙ ЗАБІГ: ТАБЛИЦЯ ЛІДЕРІВ ДОСТУПНА",
		"next_no": "НАСТУПНИЙ ЗАБІГ: БЕЗ ТАБЛИЦІ ЛІДЕРІВ - %s",
		"was_cheat": "БУВ УВІМКНЕНИЙ РЕЖИМ ЧИТІВ",
		"was_duel": "БУВ УВІМКНЕНИЙ РЕЖИМ ДУЕЛІ",
		"on_cheat": "УВІМКНЕНО РЕЖИМ ЧИТІВ",
		"on_duel": "УВІМКНЕНО РЕЖИМ ДУЕЛІ",
		"scores_note": "ГРА ЗАВАНТАЖУЄ РАХУНОК ЛИШЕ В РЕЖИМІ\n«УДВІЧІ БІЛЬШЕ АБО НІЧОГО».",
		"f1_close": "F1 = ЗАКРИТИ",
		"close": "[ ЗАКРИТИ ]",
		"live": "БОЙОВИХ %d",
		"blank": "ХОЛОСТИХ %d",
		"hud_yellow": "ЖОВТИЙ = У СТВОЛІ",
		"hud_flipped": "У СТВОЛІ: ІНВЕРТОВАНО, НЕВІДОМО",
		"hud_duel": "ДУЕЛЬ",
		"hud_no_protect": "ЧИТИ ВИМК.: НЕМАЄ ЗАХИСТУ ТАБЛИЦІ",
		"hud_hint": "F1 = МОД-МЕНЮ",
		"board_yes": "ТАБЛИЦЯ ЛІДЕРІВ: ТАК",
		"board_no": "ТАБЛИЦЯ ЛІДЕРІВ: НІ",
		"mp_off": "МОД-МЕНЮ ВИМКНЕНО В МУЛЬТИПЛЕЄРІ",
	},
	"ZHS": {
		"poem": "霓虹嗡嗡作响，铁门紧闭。\n桌边是庄家，对面是你。\n红色是死亡，蓝色是运气——\n上了膛的那一发，谁也收不回去。",
		"question": "你想怎样给你的游戏\n来点刺激？",
		"click": "[ 点击 ]",
		"title": "模组菜单",
		"unofficial": "非官方粉丝模组 - 并非游戏开发者制作",
		"credit": "模组作者：RHEINWOLF - 游戏作者：MIKE KLUBNIKA",
		"memory_aid": "记忆辅助",
		"memory_aid_desc": "显示剩余的实弹和空包弹数量。\n只显示你自己也能记住的信息。",
		"cheat": "作弊模式",
		"cheat_desc": "额外始终显示确切的顺序。",
		"duel": "决斗模式",
		"duel_desc": "庄家也知道每一发子弹。明牌对决。",
		"size": "放大显示",
		"size_desc": "将左上角的显示放大一倍。",
		"sharp": "清晰画面",
		"sharp_desc": "3D以全分辨率渲染，而非960X540。会改变画面风格。",
		"eff_open": "排行榜保持开放",
		"eff_block": "禁用排行榜",
		"eff_exp": "实验性",
		"eff_confirm": "再次点击以确认",
		"this_ok": "本局：可上排行榜",
		"this_no": "本局：不计入排行榜 - %s",
		"this_void": "本局：作弊无效（缺少排行榜保护）",
		"next_ok": "下一局：可上排行榜",
		"next_no": "下一局：不计入排行榜 - %s",
		"was_cheat": "曾开启作弊模式",
		"was_duel": "曾开启决斗模式",
		"on_cheat": "已开启作弊模式",
		"on_duel": "已开启决斗模式",
		"scores_note": "游戏仅在“加倍还是放弃”模式中上传分数。",
		"f1_close": "F1 = 关闭",
		"close": "[ 关闭 ]",
		"live": "实弹 %d",
		"blank": "空包弹 %d",
		"hud_yellow": "黄色 = 在膛内",
		"hud_flipped": "膛内：已反转，未知",
		"hud_duel": "决斗",
		"hud_no_protect": "作弊已关闭：缺少排行榜保护",
		"hud_hint": "F1 = 模组菜单",
		"board_yes": "排行榜：是",
		"board_no": "排行榜：否",
		"mp_off": "多人模式下模组菜单已关闭",
	},
	"ZHT": {
		"poem": "霓虹嗡嗡作響，鐵門緊閉。\n桌邊是莊家，對面是你。\n紅色是死亡，藍色是運氣——\n上了膛的那一發，誰也收不回去。",
		"question": "你想怎樣給你的遊戲\n來點刺激？",
		"click": "[ 點擊 ]",
		"title": "模組選單",
		"unofficial": "非官方粉絲模組 - 並非遊戲開發者製作",
		"credit": "模組作者：RHEINWOLF - 遊戲作者：MIKE KLUBNIKA",
		"memory_aid": "記憶輔助",
		"memory_aid_desc": "顯示剩餘的實彈和空包彈數量。\n只顯示你自己也能記住的資訊。",
		"cheat": "作弊模式",
		"cheat_desc": "額外始終顯示確切的次序。",
		"duel": "決鬥模式",
		"duel_desc": "莊家也知道每一發子彈。明牌對決。",
		"size": "放大顯示",
		"size_desc": "將左上角的顯示放大一倍。",
		"sharp": "清晰畫面",
		"sharp_desc": "3D以全解析度渲染，而非960X540。會改變畫面風格。",
		"eff_open": "排行榜保持開放",
		"eff_block": "停用排行榜",
		"eff_exp": "實驗性",
		"eff_confirm": "再次點擊以確認",
		"this_ok": "本局：可上排行榜",
		"this_no": "本局：不計入排行榜 - %s",
		"this_void": "本局：作弊無效（缺少排行榜保護）",
		"next_ok": "下一局：可上排行榜",
		"next_no": "下一局：不計入排行榜 - %s",
		"was_cheat": "曾開啟作弊模式",
		"was_duel": "曾開啟決鬥模式",
		"on_cheat": "已開啟作弊模式",
		"on_duel": "已開啟決鬥模式",
		"scores_note": "遊戲僅在「加倍還是放棄」模式中上傳分數。",
		"f1_close": "F1 = 關閉",
		"close": "[ 關閉 ]",
		"live": "實彈 %d",
		"blank": "空包彈 %d",
		"hud_yellow": "黃色 = 在膛內",
		"hud_flipped": "膛內：已反轉，未知",
		"hud_duel": "決鬥",
		"hud_no_protect": "作弊已關閉：缺少排行榜保護",
		"hud_hint": "F1 = 模組選單",
		"board_yes": "排行榜：是",
		"board_no": "排行榜：否",
		"mp_off": "多人模式下模組選單已關閉",
	},
}
