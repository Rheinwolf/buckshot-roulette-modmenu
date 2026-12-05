extends SceneTree
# Checks the mod's text table (STRINGS) without the game: each of the 16 game languages has every
# English text, no extra and no empty ones, and the same placeholders (%s, %d, {name}) as English.
# Run by .github/check.ps1 with Godot 4.1.1, the engine of the game:
#   godot --headless --script .github/tests/mod_texts.gd -- <path of mods/buckshot_modmenu.gd>

# The language codes the game passes to TranslationServer.set_locale()
const GAME_LANGS := ["EN", "EE", "RU", "ES LATAM", "ES", "FR", "IT", "JA", "KO", "PL", "PT", "DE", "TR", "UA", "ZHS", "ZHT"]


# The placeholders of a text: %x in order, then the {name} ones sorted
func _placeholders(s: String) -> String:
	var out := ""
	var i := s.find("%")
	while i != -1 and i + 1 < s.length():
		out += s.substr(i, 2)
		i = s.find("%", i + 2)
	var names: Array = []
	var j := s.find("{")
	while j != -1:
		var e := s.find("}", j)
		names.append(s.substr(j, e - j + 1) if e != -1 else "{?")
		j = s.find("{", j + 1)
	names.sort()
	return out + "".join(PackedStringArray(names))


func _initialize() -> void:
	var args := OS.get_cmdline_user_args()
	var path: String = args[0] if args.size() > 0 else ""
	var scr = load(path) if path != "" else null
	if scr == null:
		printerr("Can't load the mod script: " + path)
		quit(1)
		return
	var consts: Dictionary = scr.get_script_constant_map()
	if not consts.has("STRINGS"):
		printerr("The mod script has no STRINGS table")
		quit(1)
		return
	var strings: Dictionary = consts["STRINGS"]
	var en: Dictionary = strings.get("EN", {})
	var problems: Array = []
	for l in GAME_LANGS:
		if not strings.has(l):
			problems.append("language %s is missing" % l)
			continue
		var t: Dictionary = strings[l]
		for k in en:
			if not t.has(k):
				problems.append("%s: text %s is missing" % [l, k])
			elif _placeholders(t[k]) != _placeholders(en[k]):
				problems.append("%s: %s has the placeholders '%s', English '%s'" % [l, k, _placeholders(t[k]), _placeholders(en[k])])
		for k in t:
			if not en.has(k):
				problems.append("%s: text %s is not in English" % [l, k])
			elif str(t[k]).strip_edges() == "":
				problems.append("%s: text %s is empty" % [l, k])
	for l in strings:
		if not l in GAME_LANGS:
			problems.append("language %s is not one of the game's" % l)
	for p in problems:
		print(p)
	print("%d languages with %d texts each, %d problems" % [GAME_LANGS.size(), en.size(), problems.size()])
	quit(1 if problems.size() > 0 or en.is_empty() else 0)
