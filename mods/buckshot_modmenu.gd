extends CanvasLayer
## Buckshot Roulette - Mod-Menü (inoffizielle Fan-Mod, nur Einzelspieler)
##
## Hobby-Projekt, NICHT vom Entwickler des Spiels. Buckshot Roulette ist von Mike Klubnika
## (Publisher: CRITICAL REFLEX). Diese Datei enthält keine Spieldaten - sie nutzt zur Laufzeit
## nur, was das installierte Spiel selbst mitbringt. Lizenz: MIT (siehe LICENSE).
##
## F1 öffnet das Mod-Menü. Beim ersten Öffnen pro Spielstart kommt vorher ein kurzes Intro.
##
##   MERKHILFE       Standard: an.  Zeigt, wie viele scharfe und leere Patronen noch übrig sind -
##                   nur das, was du dir auch selbst merken könntest. Leaderboard bleibt offen.
##   CHEAT-MODUS     Standard: aus. Zeigt zusätzlich dauerhaft die genaue Reihenfolge.
##   DUELL-MODUS     Standard: aus. Auch der Dealer kennt jede Patrone.
##   GROSSE ANZEIGE  Verdoppelt die Anzeige oben links.
##   SCHARFE GRAFIK  Experimentell: 3D in voller Monitor-Auflösung statt 960x540.
##
## Leaderboard: Das Spiel lädt nur im Double-or-Nothing-Modus Scores hoch. Waren Cheat- oder
## Duell-Modus in einem Lauf auch nur kurz an, blockiert die Mod den Upload für diesen Lauf.
## Lässt sich der Upload nicht sicher blockieren, bleiben Cheat und Duell im Double or Nothing
## wirkungslos. Im Multiplayer ist die Mod komplett aus.
##
## Einstellungen: user://buckshot_modmenu.cfg

const MENU_KEY := KEY_F1
const VERSION := "0.9.9"
const SETTINGS_PATH := "user://buckshot_modmenu.cfg"
const TAG := "[ModMenu] "
const FONT_PATH := "res://fonts/fake receipt.otf"   # Pixel-Schrift aus dem Spiel selbst
const FONT_SIZE := 10
const HINT_MS := 8000        # so lange steht "F1 = MOD-MENÜ" nach Spielbeginn in der Anzeige
const TOAST_MS := 3500
const CONFIRM_MS := 4000     # Zeitfenster für den Bestätigungs-Klick
const TYPE_CPS := 38.0       # Schreibmaschinen-Tempo im Intro (Zeichen pro Sekunde)

const INTRO_POEM := "DAS NEONLICHT SUMMT. DIE TÜR FÄLLT ZU.\nAM TISCH DER DEALER. GEGENÜBER: DU.\nROT IST DER TOD, UND BLAU IST DAS GLÜCK -\nWAS IM LAUF LIEGT, NIMMT KEINER ZURÜCK."
const INTRO_QUESTION := "WIE WILLST DU DEINEM SPIELERLEBNIS\nEINEN KICK GEBEN?"

const COL_LIVE := Color(1, 0.28, 0.29)
const COL_BLANK := Color(0.29, 0.5, 1)
const COL_BRASS := Color(0.82, 0.66, 0.3)
const COL_MARK := Color(1, 0.85, 0.2)
const COL_DUEL := Color(1, 0.6, 0.15)
const COL_TEXT := Color(0.75, 0.75, 0.75)
const COL_DIM := Color(0.52, 0.52, 0.52)
const COL_OK := Color(0.45, 0.85, 0.4)
const COL_BAD := Color(1, 0.38, 0.33)

# Einstellungen (werden gespeichert)
var _memory_aid := true
var _cheat := false
var _duel := false
var _size := 1
var _sharp := false

# Spielzustand
var _scene: Node = null
var _in_game := false          # Einzelspieler-Hauptszene (res://scenes/main.tscn)
var _spawner = null            # ShellSpawner des Spiels (hält sequenceArray, vorne = im Lauf)
var _round_manager = null
var _ending = null             # EndingManager (lädt den Leaderboard-Score hoch)
var _ending_tries := 0
var _blocker = null
var _board_blocked := false
var _block_failed := false
var _run_tainted := false      # Cheat oder Duell waren in diesem Lauf an
var _taint_reason := ""
var _search_timer := 0.0
var _late_hook: Node = null
var _last_state := ""
var _last_dealer_log := ""
var _last_seq_log := ""
var _hint_until := 0
var _prev_seq: Array = []
var _chamber_flipped := false  # Inverter benutzt, Patrone im Lauf seitdem noch nicht ausgeworfen
var _orig_scale_mode: Window.ContentScaleMode = Window.CONTENT_SCALE_MODE_VIEWPORT

# Menü
var _menu_open := false
var _intro_seen := false
var _intro_t := 0.0
var _intro_done := false
var _paused_inputs: Array = []
var _wanted_mouse_mode: Input.MouseMode = Input.MOUSE_MODE_VISIBLE
var _confirm_id := ""
var _confirm_until := 0
var _toast_until := 0

# Oberfläche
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
	_font = _load_font()
	_make_styles()
	_build_hud()
	_build_toast()
	_build_menu()
	_orig_scale_mode = get_tree().root.content_scale_mode
	if _sharp:
		_apply_sharp()
	print(TAG + "v%s geladen - F1 = Mod-Menü" % VERSION)


func _exit_tree() -> void:
	# Der Blocker hängt absichtlich nicht im Szenenbaum (sonst liefe das _ready des
	# Spiel-Leaderboards) - also hier selbst freigeben, sonst leakt er beim Beenden.
	_free_blocker()


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == MENU_KEY:
		get_viewport().set_input_as_handled()
		_on_menu_key()
		return
	# Solange das Menü offen ist, bekommt das Spiel keine Tasten. Mausklicks fängt der
	# Hintergrund des Menüs ab, die Maus-Handler der Szene sind pausiert.
	if _menu_open and (event is InputEventKey or event is InputEventJoypadButton or event is InputEventJoypadMotion):
		get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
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
	# Muss jedes Bild laufen: der Dealer vergisst sein Wissen nach jedem Schuss.
	if _duel and allowed and not seq.is_empty():
		_apply_dealer_knowledge(seq)
		_arm_late_apply()

	var state := "%s|%s%s%s%s|%s%s%s%s%s|%s%s" % [str(seq), _memory_aid, _cheat, _duel, _size,
		_chamber_flipped, _run_tainted, _board_blocked, _is_endless(), allowed, _colorblind(), _hint_visible()]
	if state == _last_state:
		return
	_last_state = state
	_render(seq, allowed)


# ---------------------------------------------------------------- Szene / Knoten

func _is_multiplayer() -> bool:
	return _scene != null and is_instance_valid(_scene) and _scene.scene_file_path.contains("multiplayer")


func _on_scene_changed(scene: Node) -> void:
	if _menu_open:
		# Szenenwechsel bei offenem Menü: schließen, aber die Maus der neuen Szene nicht anfassen.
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
		print(TAG + "Multiplayer erkannt - Mod bleibt aus")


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
		print(TAG + "Einzelspieler erkannt (EndingManager gefunden: %s)" % str(_ending != null))
	if _ending == null:
		_ending_tries += 1


func _is_endless() -> bool:
	return _round_manager != null and is_instance_valid(_round_manager) and _round_manager.endless


# ---------------------------------------------------------------- Merkhilfe

# Merkt sich, ob die Patrone im Lauf per Inverter umgedreht wurde. Der Inverter ändert nur
# sequenceArray[0]; jede andere Änderung (Auswurf, neue Ladung) heißt: wieder bekannt.
func _track_knowledge(seq: Array) -> void:
	if seq == _prev_seq:
		return
	var flipped: bool = seq.size() == _prev_seq.size() and not seq.is_empty() \
		and seq[0] != _prev_seq[0] and seq.slice(1) == _prev_seq.slice(1)
	if flipped:
		_chamber_flipped = not _chamber_flipped
		print(TAG + "Inverter erkannt - Patrone im Lauf umgedreht")
	else:
		_chamber_flipped = false
	_prev_seq = seq.duplicate()


# ---------------------------------------------------------------- Leaderboard

func _update_taint() -> void:
	if not _in_game:
		return
	if not _run_tainted:
		if _cheat:
			_taint("CHEAT-MODUS WAR AN")
		elif _duel:
			_taint("DUELL-MODUS WAR AN")
	if _run_tainted and not _board_blocked and not _block_failed:
		_block_leaderboard()


func _taint(reason: String) -> void:
	_run_tainted = true
	_taint_reason = reason
	_last_state = ""
	print(TAG + "Dieser Lauf zählt nicht fürs Leaderboard (" + reason + ")")


# Im Double or Nothing wirken Cheat und Duell nur, wenn der Upload sicher blockiert ist.
func _cheats_allowed() -> bool:
	return not _is_endless() or _board_blocked


# Würde dieser Lauf (im Double or Nothing) hochgeladen?
func _board_open() -> bool:
	return not _run_tainted or (_is_endless() and not _board_blocked)


func _block_leaderboard() -> void:
	if _board_blocked or _block_failed:
		return
	if _ending == null or not is_instance_valid(_ending):
		return   # wird erneut versucht, sobald der EndingManager gefunden ist
	# Ersetzt das Leaderboard-Objekt des EndingManagers durch eine Unterklasse, deren
	# UploadScore() nichts hochlädt. Der EndingManager nutzt "board" nur für diesen Aufruf.
	var gd := GDScript.new()
	gd.source_code = "extends Board\n\nfunc UploadScore(_a, _b, _c):\n\tprint(\"" + TAG + "Leaderboard-Upload blockiert (Cheat oder Duell waren in diesem Lauf an)\")\n"
	if gd.reload() != OK:
		_block_failed = true
		push_warning(TAG + "Leaderboard-Schutz konnte nicht aktiviert werden")
		return
	_blocker = gd.new()
	_ending.board = _blocker
	_board_blocked = _ending.board == _blocker
	_block_failed = not _board_blocked
	_last_state = ""
	print(TAG + ("Leaderboard-Upload für diesen Lauf gesperrt" if _board_blocked else "Leaderboard-Schutz fehlgeschlagen"))


# ---------------------------------------------------------------- Duell-Modus

func _get_dealer():
	if _spawner == null or not is_instance_valid(_spawner):
		return null
	var ai = _spawner.ai
	if ai == null or not is_instance_valid(ai):
		return null
	return ai


func _apply_dealer_knowledge(seq: Array) -> void:
	# Setzt dieselben Variablen, die der Dealer sonst nur per Lupe, Wegwerfhandy
	# oder bei der letzten Patrone bekommt (DealerIntelligence.gd).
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
	var msg := "Dealer kennt Patrone im Lauf: %s (%d übrig)" % ["SCHARF" if shell == "live" else "LEER", seq.size()]
	if msg != _last_dealer_log:
		_last_dealer_log = msg
		print(TAG + msg)


# Der Dealer entscheidet in Timer-Callbacks. Godot 4.1 arbeitet pro Bild so ab (getestet):
#   Knoten-_process -> verzögerte Aufrufe -> Lösch-Warteschlange -> Timer
# Wirft eine Animation eine Patrone erst NACH unserem _process aus, wäre das Wissen in
# genau diesem Bild veraltet. Ein Wegwerf-Knoten, der in der Lösch-Warteschlange stirbt,
# lässt uns direkt vor den Timern noch einmal nachziehen.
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


# ---------------------------------------------------------------- Anzeige oben links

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
			# Nach dem Inverter weißt du nicht, was jetzt im Lauf liegt. Die Merkhilfe zeigt
			# deshalb den Stand von vor dem Umdrehen - sonst würde sie es verraten.
			if seq[0] == "live":
				live -= 1
				blank += 1
			else:
				live += 1
				blank -= 1
		_hud_head.add_child(_make_label("%d SCHARF" % live, _text_col(true)))
		_hud_head.add_child(_make_label("%d LEER" % blank, _text_col(false)))
		if show_order:
			for i in seq.size():
				_hud_row.add_child(_make_shell(seq[i] == "live", i == 0))
			if hint:
				lines.append("GELB = LIEGT IM LAUF")
			var s := str(seq)
			if s != _last_seq_log:
				_last_seq_log = s
				print(TAG + "Reihenfolge: " + s)
		elif _chamber_flipped:
			lines.append("IM LAUF: UMGEDREHT, UNBEKANNT")

	if _duel and allowed:
		_hud_head.add_child(_make_label("DUELL", COL_DUEL))
	if (_cheat or _duel) and not allowed:
		lines.append("CHEATS AUS: LEADERBOARD-SCHUTZ FEHLT")
	if hint:
		lines.append("F1 = MOD-MENÜ")

	_hud_head.visible = _hud_head.get_child_count() > 0
	_hud_row.visible = _hud_row.get_child_count() > 0
	_hud_info.text = "\n".join(lines)
	_hud_info.visible = not lines.is_empty()
	var open := _board_open()
	_hud_board.text = "LEADERBOARD: JA" if open else "LEADERBOARD: NEIN"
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


# Kleine Patrone im Pixel-Look: Hülse, Messingboden, darunter die Markierung für "im Lauf".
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


# ---------------------------------------------------------------- Mod-Menü

func _on_menu_key() -> void:
	if _is_multiplayer():
		_show_toast("MOD-MENÜ IST IM MULTIPLAYER AUS")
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


# Pausiert die _input-Handler der aktuellen Szene (z. B. den InteractionManager, der Klicks
# auf Tisch und Gegenstände auswertet), solange das Menü offen ist. Das Spiel selbst läuft weiter.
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
		_wanted_mouse_mode = Input.mouse_mode   # das Spiel hat umgeschaltet: fürs Schließen merken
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
	var q := n - poem_total - 14   # kurze Pause vor der Frage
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
		_intro_t = 999.0   # erster Klick: Text sofort ganz zeigen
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
			# Mitten in einem sauberen Lauf: erst nach einem zweiten Klick einschalten.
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
	print(TAG + "%s: %s" % [id, "an" if _option_value(id) else "aus"])


func _refresh_menu() -> void:
	_set_option("memory_aid", _memory_aid, "LEADERBOARD BLEIBT OFFEN", COL_OK)
	for id in ["cheat", "duel"]:
		if _confirm_id == id:
			_set_option(id, false, "NOCHMAL KLICKEN = BESTÄTIGEN", COL_MARK)
		else:
			_set_option(id, _option_value(id), "SPERRT LEADERBOARD", COL_BAD)
	_set_option("size", _size == 2, "", COL_DIM)
	_set_option("sharp", _sharp, "EXPERIMENTELL", COL_DIM)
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
				return ["DIESER LAUF: CHEATS WIRKUNGSLOS (LEADERBOARD-SCHUTZ FEHLT)", COL_MARK]
			return ["DIESER LAUF: KEIN LEADERBOARD - " + _taint_reason, COL_BAD]
		return ["DIESER LAUF: LEADERBOARD MÖGLICH", COL_OK]
	if _cheat or _duel:
		return ["NÄCHSTER LAUF: KEIN LEADERBOARD - %s AN" % ("CHEAT-MODUS" if _cheat else "DUELL-MODUS"), COL_BAD]
	return ["NÄCHSTER LAUF: LEADERBOARD MÖGLICH", COL_OK]


# Experimentell: 3D in voller Fenster-Auflösung rendern statt in 960x540 hochskaliert.
func _apply_sharp() -> void:
	get_tree().root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS if _sharp else _orig_scale_mode


# ---------------------------------------------------------------- Aufbau der Oberfläche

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
	_intro_poem = _make_label(INTRO_POEM, COL_TEXT)
	_intro_poem.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_intro_poem.add_theme_constant_override("line_spacing", 5)
	# Text erst komplett layouten, dann Zeichen einblenden - sonst springen die
	# zentrierten Zeilen beim Tippen hin und her.
	_intro_poem.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	_intro_box.add_child(_intro_poem)
	_intro_question = _make_label(INTRO_QUESTION, COL_BRASS, FONT_SIZE * 2)
	_intro_question.visible_characters_behavior = TextServer.VC_CHARS_AFTER_SHAPING
	_intro_question.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_intro_question.add_theme_constant_override("line_spacing", 2)
	_intro_box.add_child(_intro_question)
	_intro_prompt = _make_label("[ KLICKEN ]", COL_MARK)
	_intro_prompt.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_intro_box.add_child(_intro_prompt)

	# Menü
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
	head.add_child(_make_label("MOD-MENÜ", COL_BRASS, FONT_SIZE * 2))
	head.add_child(_spacer())
	var ver := _make_label("V" + VERSION, COL_DIM)
	ver.size_flags_vertical = Control.SIZE_SHRINK_END
	head.add_child(ver)
	vb.add_child(_make_label("INOFFIZIELLE FAN-MOD - NICHT VOM ENTWICKLER DES SPIELS", COL_DIM))
	vb.add_child(_separator())

	_add_option(vb, "memory_aid", "MERKHILFE",
		"ZEIGT, WIE VIELE SCHARFE UND LEERE NOCH ÜBRIG SIND.\nNUR DAS, WAS DU DIR AUCH SELBST MERKEN KÖNNTEST.")
	_add_option(vb, "cheat", "CHEAT-MODUS", "ZEIGT ZUSÄTZLICH DAUERHAFT DIE GENAUE REIHENFOLGE.")
	_add_option(vb, "duel", "DUELL-MODUS", "AUCH DER DEALER KENNT JEDE PATRONE. OFFENE KARTEN.")
	_add_option(vb, "size", "GROSSE ANZEIGE", "VERDOPPELT DIE ANZEIGE OBEN LINKS.")
	_add_option(vb, "sharp", "SCHARFE GRAFIK", "3D IN VOLLER AUFLÖSUNG STATT 960X540. ÄNDERT DEN LOOK.")

	vb.add_child(_separator())
	_menu_status = _make_label("", COL_OK)
	vb.add_child(_menu_status)
	vb.add_child(_make_label("SCORES LÄDT DAS SPIEL NUR IM DOUBLE OR NOTHING HOCH.", COL_DIM))
	var foot := _hbox(6)
	vb.add_child(foot)
	var f1 := _make_label("F1 = SCHLIESSEN", COL_DIM)
	f1.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	foot.add_child(f1)
	foot.add_child(_spacer())
	var close := _clickable_row("close")
	close.add_child(_make_label("[ SCHLIESSEN ]", COL_MARK))
	foot.add_child(close)
	_options["close"] = {"row": close}


func _add_option(parent: Control, id: String, title: String, desc: String) -> void:
	var row := _clickable_row(id)
	parent.add_child(row)
	var hb := _hbox(7)
	row.add_child(hb)

	var box_col := _vbox(0)          # Kästchen auf Höhe der Titelzeile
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
	var t := _make_label(title, COL_TEXT)
	top.add_child(t)
	top.add_child(_spacer())
	var eff := _make_label("", COL_DIM)
	top.add_child(eff)
	vb.add_child(_make_label(desc, COL_DIM))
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


# Spiel-eigene Pixel-Schrift ohne Kantenglättung: bleibt in 960x540 gestochen scharf.
func _load_font() -> Font:
	var res = load(FONT_PATH) if ResourceLoader.exists(FONT_PATH) else null
	var f: Font = res if res is Font else ThemeDB.fallback_font
	f = f.duplicate()   # Kopie, damit die Schrift im Spiel selbst unverändert bleibt
	if f is FontFile:
		f.antialiasing = TextServer.FONT_ANTIALIASING_NONE
		f.hinting = TextServer.HINTING_NORMAL
		f.subpixel_positioning = TextServer.SUBPIXEL_POSITIONING_DISABLED
	return f


# ---------------------------------------------------------------- Einstellungen

func _load_settings() -> void:
	var cfg := ConfigFile.new()
	if cfg.load(SETTINGS_PATH) != OK:
		return   # erster Start: nur die Merkhilfe ist an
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
