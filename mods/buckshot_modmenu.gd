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
## The main menu shows that the mod is loaded, right after the game's own version:
## "V2.2.0 (STEAM) - V1.6.0 MOD MENU LOADED (BY RHEINWOLF)".
##
##   MEMORY AID      Default: on.  Shows how many live and blank shells are left -
##                   only what you could keep track of yourself. Leaderboard stays open.
##   LARGE DISPLAY   Doubles the size of the shell display.
##   DEBUG LOG       Default: off. Writes what the mod does, FPS and errors, line by line as it
##                   happens, into mods/buckshot_modmenu.log next to this script (at most 128 MB).
##   CHEATS          Own page with four tabs, everything off by default. KNOWLEDGE: shell order
##                   (the exact order of all shells, all the time; you no longer draw the
##                   magnifier or the burner phone, so your other items come more often, while
##                   the dealer still gets them). LIVES: invulnerable, refill your lives, dealer
##                   to 1 life. ITEMS: choose the item you draw, your items per load. SHOTGUN:
##                   flip the chambered shell, double damage, endless handcuffs.
##   MODS            Own page with two tabs, everything like the original by default. RULES: dealer
##                   knows all (the dealer knows every shell and no longer draws the magnifier or
##                   the burner phone; alone a hardcore game, with the shell order a duel on
##                   equal terms), lives, shells and items per load. ITEM POOL: each of the 9
##                   items original, always in or always out (ON keeps magnifier and burner phone
##                   for both sides).
##   GRAPHICS        Own page with three tabs. QUALITY: 3D resolution (up to 8K, plus up to 200%
##                   supersampling), a beta render limit of 4x, 8x or 16x instead of the engine's
##                   2x (at most 16384 pixels per side), FSR 1.0 upscaling, MSAA, FXAA, TAA.
##                   DETAILS: texture filter (up to 16x anisotropic), shadow resolution and
##                   filter, bloom. SCREEN: brightness, sharpening, the game's retro color filter,
##                   debanding, VSync, FPS limit, and where the FPS display and the shell display
##                   sit. Default: everything like the original.
##
## Leaderboard and achievements: the game only uploads scores in Double or Nothing. If a cheat or
## a mod was on at any point during a run, the mod blocks the upload for that run and swaps the
## game's achievement manager for a stand-in that unlocks nothing until the run ends. If the
## upload or the achievements cannot be blocked safely, cheats and mods have no effect in that
## run. The memory aid and the graphics settings never affect the leaderboard or achievements.
## In multiplayer the menu and all gameplay features are off; only the graphics settings stay
## active (they only change your own screen).
##
## Language: follows the game's own language setting automatically (all 16 game languages,
## also when it is changed while the game is running). Log output stays in English.
##
## Settings: user://buckshot_modmenu.cfg

const MENU_KEY := KEY_F1
const ITEM_KEY := KEY_F2       # uses the custom item SHELL TO THE BACK (mods page), when it is on
# In the open menu, Esc and the game's own back keys (also rebound ones, also on a controller) go one
# page back, and on the main page close the menu.
const BACK_ACTIONS := ["exit game", "ui_cancel"]
const VERSION := "1.8.0"
const SETTINGS_PATH := "user://buckshot_modmenu.cfg"
const TAG := "[ModMenu] "
const VERSION_LINE := " - V%s MOD MENU LOADED (BY RHEINWOLF)"   # added to the game's version label
const VERSION_TRIES := 600     # frames to wait for the main menu to write its version (about 10 s)
# Debug log: two parts of up to 64 MB (the current one and the one before), so at most 128 MB.
const LOG_NAME := "buckshot_modmenu.log"
const LOG_OLD_NAME := "buckshot_modmenu.old.log"
const LOG_PART_BYTES := 64 * 1024 * 1024
const LOG_PERF_MS := 10000      # how often the debug log notes FPS and memory
const LOG_STUTTER_MS := 250     # a frame slower than this counts as a stutter
const LOG_ENGINE_LINES := 200   # at most this many different errors taken from the game's own log
# How the game's log of a run shows what kind of run it was (the mod's start line, see _ready()).
const LOG_MARK_GAME := " loaded - F1 = mod menu"
const LOG_MARK_TEST := " loaded in a test run"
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
const COL_UNKNOWN := Color(0.5, 0.5, 0.5)       # outline of a shell you haven't seen
const COL_UNKNOWN_BASE := Color(0.36, 0.36, 0.36)
const COL_DUEL := Color(1, 0.6, 0.15)
const COL_TEXT := Color(0.75, 0.75, 0.75)
const COL_DIM := Color(0.52, 0.52, 0.52)
const COL_OK := Color(0.45, 0.85, 0.4)
const COL_BAD := Color(1, 0.38, 0.33)

# Graphics page: each setting cycles through its values. The first value is the game's own
# setting, unless GFX_DEFAULTS names another one (lists that go from low to high).
# Supersampling multiplies the 3D resolution, but Godot 4.1 caps the 3D render scale at 2x the
# picture per axis (MAX_3D_SCALE); SMAA only exists in later Godot versions.
# Render limits above 2x are a beta: the 3D scene is drawn through a SubViewport 2, 4 or 8
# times the size of the picture that itself renders at up to 2x, then scaled down into the
# window.
# Not offered, because they change nothing visible in this game (tested on its scenes): SSAO,
# SSIL and SSR. The field of view cannot be changed: the game sets it every frame.
const GFX_CHOICES := {
	"gfx_res": ["original", "720p", "1080p", "1440p", "2160p", "2880p", "3240p", "4320p", "native"],
	"gfx_ss": ["off", "125", "150", "200"],
	"gfx_limit": ["2x", "4x", "8x", "16x"],
	"gfx_upscale": ["bilinear", "fsr"],
	"gfx_msaa": ["off", "2", "4", "8"],
	"gfx_fxaa": ["off", "on"],
	"gfx_taa": ["off", "on"],
	"gfx_filter": ["original", "bilinear", "trilinear", "aniso2", "aniso4", "aniso8", "aniso16"],
	# Every power of two, from absurdly blocky to sizes no graphics card allows yet: above the card's
	# largest texture (_gpu_max_tex, 32768 on every current card) the mod uses that limit and shows
	# "(MAX)", so a future card with a higher limit gets the bigger maps without a mod update.
	# 32 is the floor (tested): the game splits the atlas into up to 8 x 8 slots per quarter, and
	# below 32 a slot gets less than 2 pixels - the engine then fails on every frame and the
	# picture goes black.
	"gfx_shadow_res": ["32", "64", "128", "256", "512", "1024", "2048", "4096", "8192", "16384", "32768",
		"65536", "131072", "262144"],
	"gfx_shadow_filter": ["hard", "very_low", "low", "medium", "high", "ultra"],
	"gfx_bloom": ["off", "low", "high"],
	"gfx_retro": ["on", "off"],
	"gfx_bright": ["50", "70", "85", "100", "115", "130", "150", "175", "200"],
	"gfx_sharpen": ["off", "25", "50", "75", "100"],
	"gfx_deband": ["off", "on"],
	"gfx_vsync": ["on", "off", "adaptive", "fast"],
	"gfx_fpslimit": ["off", "30", "60", "90", "120", "144", "165", "240"],
	# Where the FPS display and the shell display sit (clockwise, so clicking walks around the
	# screen). "off" for the FPS display was "on" (top right) up to v1.4.0.
	"gfx_fps": ["off", "top_right", "bottom_right", "bottom_center", "bottom_left", "top_left", "top_center"],
	"gfx_hud_pos": ["top_left", "top_center", "top_right", "bottom_right", "bottom_center", "bottom_left"],
}
# The game's own value where it is not the first of the list. The shadow values are the game's
# project settings (positional shadow atlas 4096, soft shadow filter "low").
const GFX_DEFAULTS := {"gfx_shadow_res": "4096", "gfx_shadow_filter": "low", "gfx_bright": "100"}
# The three tabs of the graphics page: string key of the tab, its settings.
const GFX_TABS := [
	["tab_quality", ["gfx_res", "gfx_ss", "gfx_limit", "gfx_upscale", "gfx_msaa", "gfx_fxaa", "gfx_taa"]],
	["tab_details", ["gfx_filter", "gfx_shadow_res", "gfx_shadow_filter", "gfx_bloom"]],
	# The retro filter sits right above debanding, which works best with it off.
	["tab_screen", ["gfx_bright", "gfx_sharpen", "gfx_retro", "gfx_deband", "gfx_vsync", "gfx_fpslimit", "gfx_fps",
		"gfx_hud_pos"]],
]
# Cheats and mods: like the graphics page, every row cycles through its values; the first value
# is the game's own behavior. Anything else counts for the whole run: no leaderboard upload, no
# Steam achievements. CM_ACTIONS are one-click rows without a value. Only single-player.
# The game's item names (its ItemResource / AmountResource names) and their pool setting ids.
const ITEMS := ["handsaw", "magnifying glass", "beer", "cigarettes", "handcuffs", "expired medicine",
	"burner phone", "adrenaline", "inverter"]
const POOL_IDS := {"handsaw": "pool_handsaw", "magnifying glass": "pool_magnifier", "beer": "pool_beer",
	"cigarettes": "pool_cigarettes", "handcuffs": "pool_handcuffs", "expired medicine": "pool_medicine",
	"burner phone": "pool_phone", "adrenaline": "pool_adrenaline", "inverter": "pool_inverter"}
# Items that only show shells: useless to a side that knows every shell. SHELL ORDER leaves them
# out of your draws, DEALER KNOWS ALL out of the dealer's; the other side still gets them. ON in
# the item pool keeps them for both.
const KNOW_ITEMS := ["magnifying glass", "burner phone"]
# The game's own translation keys for the item names (from each item's PickupIndicator), so the
# names appear exactly as the game writes them, in every game language.
const ITEM_KEYS := {"handsaw": "HANDSAW", "magnifying glass": "MAGNIFIER", "beer": "BEER", "cigarettes": "CIGARETTE",
	"handcuffs": "HANDCUFFS", "expired medicine": "MEDICINE", "burner phone": "PHONE", "adrenaline": "ADRENALINE",
	"inverter": "INVERTER"}
# The custom item SHELL TO THE BACK as an item in the briefcase (mods page, IN THE BRIEFCASE). Its
# name in the game's item lists; the game item whose scene (pickup, hover, collider) and places in
# the briefcase, the hand and on the table it borrows; and how it looks: the game's own shotgun
# shell, lying, about as big as the beer can, in yellow. In the game's light and retro filter
# yellow stays apart from the pink of a live shell and the dark blue gray of a blank one (orange
# came out pink, green next to the blank), also with most kinds of color blindness.
const BOX_ITEM := "shell to the back"
const BOX_BASE := "inverter"
const BOX_COLOR := Color(1.0, 0.86, 0.05)
const BOX_SCALE := 2.6
const BOX_LIFT := 0.22       # the base item lies 0.28 below its center, the shell 0.5: lifted onto the table
const BOX_USE_TIME := 1.2    # seconds from the item leaving your hand until you can go on
const CM_CHOICES := {
	"cheat": ["off", "on"],                 # shell order (CHEAT MODE up to v1.5.1)
	"ch_god": ["off", "on"],
	"ch_item": ["random", "handsaw", "magnifying glass", "beer", "cigarettes", "handcuffs", "expired medicine",
		"burner phone", "adrenaline", "inverter", BOX_ITEM],
	"ch_items_n": ["original", "1", "2", "3", "4", "5", "6", "7", "8"],
	"ch_double": ["off", "on"],
	"ch_cuffed": ["off", "on"],
	"duel": ["off", "on"],
	"md_health": ["original", "1", "2", "3", "4", "5", "6"],      # the health counter shows up to 6
	"md_shells": ["original", "2", "3", "4", "5", "6", "7", "8"], # 8 places on the table for shells
	"md_items": ["original", "0", "1", "2", "3", "4", "5", "6", "7", "8"],
	"pool_handsaw": ["original", "on", "off"],
	"pool_magnifier": ["original", "on", "off"],
	"pool_beer": ["original", "on", "off"],
	"pool_cigarettes": ["original", "on", "off"],
	"pool_handcuffs": ["original", "on", "off"],
	"pool_medicine": ["original", "on", "off"],
	"pool_phone": ["original", "on", "off"],
	"pool_adrenaline": ["original", "on", "off"],
	"pool_inverter": ["original", "on", "off"],
	"md_back": ["off", "1", "2", "3"],      # custom item SHELL TO THE BACK: uses per load
	"md_back_box": ["off", "1", "2", "3"],  # ... and in the briefcase: at most this many on your table
}
const CM_ACTIONS := ["ch_refill", "ch_dealer1", "ch_flip", "md_back_use"]
# Settings that count as mods (the mods page); everything else in CM_CHOICES / CM_ACTIONS is a cheat.
const MOD_IDS := ["duel", "md_health", "md_shells", "md_items", "pool_handsaw", "pool_magnifier", "pool_beer",
	"pool_cigarettes", "pool_handcuffs", "pool_medicine", "pool_phone", "pool_adrenaline", "pool_inverter",
	"md_back", "md_back_use", "md_back_box"]
const CHEAT_TABS := [
	["tab_know", ["cheat"]],
	["tab_health", ["ch_god", "ch_refill", "ch_dealer1"]],
	["tab_items", ["ch_item", "ch_items_n"]],
	["tab_gun", ["ch_flip", "ch_double", "ch_cuffed"]],
]
const MOD_TABS := [
	["tab_rules", ["duel", "md_health", "md_shells", "md_items"]],
	["tab_pool", ["pool_desc", "pool_handsaw", "pool_magnifier", "pool_beer", "pool_cigarettes", "pool_handcuffs",
		"pool_medicine", "pool_phone", "pool_adrenaline", "pool_inverter"]],
	["tab_custom", ["md_back", "md_back_use", "md_back_box"]],
]
# The game draws a random item from all items a side does not hold the pool's maximum of. A side
# holds at most 8 items, so a pool of at least 9 (the handsaw not counted: the game leaves it out
# in the first load of a round with 2 lives) can never run dry - an empty draw would hang the game.
const POOL_MIN := 9
# Shotgun animations: who gets shot (damage of the cheats is set when they start).
const SHOT_ANIMS := {"player shoot self": "player", "enemy shoot player": "player",
	"player shoot dealer": "dealer_by_player", "enemy shoot self": "dealer"}
const EDGE := 6.0   # distance of the shell display and the FPS display from the screen edge
const RES_HEIGHTS := {"720p": 720.0, "1080p": 1080.0, "1440p": 1440.0, "2160p": 2160.0,
	"2880p": 2880.0, "3240p": 3240.0, "4320p": 4320.0}
const RES_NAMES := {"2160p": "4K", "2880p": "5K", "3240p": "6K", "4320p": "8K"}
const SS_FACTORS := {"125": 1.25, "150": 1.5, "200": 2.0}
const MAX_3D_SCALE := 2.0   # the engine clamps scaling_3d_scale to this (tested)
const LIMIT_SCALES := {"2x": 2.0, "4x": 4.0, "8x": 8.0, "16x": 16.0}
# The engine clamps every 3D picture to 16384 pixels per side, on every graphics card
# (Godot 4.1, renderer_viewport.cpp). That is the absolute maximum of the beta: 6.4x on a 1440p
# screen, 8.5x on 1080p, 4.3x on 4K; 16x only for a picture up to 1024 pixels wide.
const MAX_RENDER_SIZE := 16384.0
const MSAA_LEVELS := {"off": Viewport.MSAA_DISABLED, "2": Viewport.MSAA_2X, "4": Viewport.MSAA_4X, "8": Viewport.MSAA_8X}
const ANISO_KEY := "rendering/textures/default_filters/anisotropic_filtering_level"
const ANISO_LEVELS := {"aniso2": 1, "aniso4": 2, "aniso8": 3, "aniso16": 4}
const SHADOW_FILTERS := {"hard": RenderingServer.SHADOW_QUALITY_HARD,
	"very_low": RenderingServer.SHADOW_QUALITY_SOFT_VERY_LOW, "low": RenderingServer.SHADOW_QUALITY_SOFT_LOW,
	"medium": RenderingServer.SHADOW_QUALITY_SOFT_MEDIUM, "high": RenderingServer.SHADOW_QUALITY_SOFT_HIGH,
	"ultra": RenderingServer.SHADOW_QUALITY_SOFT_ULTRA}
# Bloom: glow intensity and bloom amount of the scene's environment (its glow is off in the
# original; below the HDR threshold only the bloom amount makes the glow visible).
const BLOOM_LEVELS := {"low": [0.6, 0.1], "high": [1.0, 0.3]}
const VSYNC_MODES := {"off": DisplayServer.VSYNC_DISABLED, "adaptive": DisplayServer.VSYNC_ADAPTIVE,
	"fast": DisplayServer.VSYNC_MAILBOX}
const META_ENV := "bmm_environment"         # original values of a changed environment
# The game's color reduction screen shaders. Only "posterization test" is switched on by the
# game itself; the other two are in its scenes but hidden.
const RETRO_SHADERS := [
	"res://main player/posterization test.gdshader",
	"res://GodotRetro/Screen Shaders/Aditional Shaders/ColorPrecission.gdshader",
	"res://GodotRetro/Screen Shaders/Aditional Shaders/Dithering.gdshader",
]
const META_FILTER := "bmm_texture_filter"   # original texture filter of a changed material
const META_VISIBLE := "bmm_visible"         # original visibility of a hidden retro filter
const BACKDROP_MENU := 0.92
const BACKDROP_GFX := 0.45                  # lighter, so graphics changes can be seen behind it

# Settings (saved)
var _memory_aid := true
var _size := 1
var _debug_log := false
var _gfx := {}                 # graphics: id -> value from GFX_CHOICES
var _cm := {}                  # cheats and mods: id -> value from CM_CHOICES
var _settings_path := SETTINGS_PATH   # test scripts use a file of their own
var _cheat := false            # shell order on (follows _cm["cheat"])
var _duel := false             # DEALER KNOWS ALL on (follows _cm["duel"]; was "duel mode")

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
var _run_tainted := false      # a cheat or a mod was on during this run
var _taint_reason := ""        # string key, translated when shown
var _search_timer := 0.0
var _version_tries := 0        # > 0 while the main menu's version label still needs the mod line
var _version_label: Label = null
var _late_hook: Node = null
var _last_state := ""
var _last_dealer_log := ""
var _last_seq_log := ""
var _hint_until := 0
var _prev_seq: Array = []
var _chamber_flipped := false  # inverter used, chambered shell not ejected since
var _back_used := 0            # SHELL TO THE BACK: how often it was used in this load
var _seq_ref = null            # the spawner's array: the game makes a new one for every load
var _known: Array = []         # per shell: true = the game showed it to you (phone, magnifier)
var _dialogue = null           # the game's Dialogue: the burner phone speaks there
var _items = null              # the game's ItemInteraction: its hand animations show item use
var _last_dia_text := ""
var _last_hands_anim := ""

# Cheats and mods state
var _ach_state := ""           # achievements: "" = not found yet, "blocked", "failed", "none"
var _ach_carry := false        # the scene after a run with cheats or mods (heaven) gets the block too
var _ach_script: GDScript = null
var _ach_search := 0.0
var _carry_tries := 0
var _shotgun_anim: AnimationPlayer = null   # the game's shotgun animator (shots set the damage)
var _last_gun_anim := ""
var _dmg_touched := false      # the shotgun damage holds a value set by a cheat
var _med_h0 := -1              # invulnerable: your lives when you took expired medicine, else -1
var _med_seen := false         # the game's medicine display routine has started
var _med_until := 0
var _grab_count := 0           # items you drew from the briefcase since the last load
var _grab_item := 0            # instance id of the item drawn last (the game's ItemManager.activeItem)
var _fake_amounts = null       # the game's item counts (Amounts) while the mod fakes some of them
var _fake_player := {}         # item name -> true: your count is faked (CHOOSE ITEM, SHELL ORDER)
var _fake_dealer := {}         # item name -> true: the dealer's count is faked (DEALER KNOWS ALL)
var _out_logged := ""          # which side's draw leaves which items out, as last logged
var _flash_id := ""            # a one-click row shows a short result in place of its value
var _flash_text := ""
var _flash_col := COL_OK
var _flash_until := 0
var _round_orig := {}          # RoundClass -> the game's values, while the rules mods change them
var _round_set := {}           # RoundClass -> the values the mod set
var _pool_orig := {}           # AmountResource -> the game's amount_active, while the pool mod changes it
var _pool_set := {}            # AmountResource -> the amount_active the mod set
var _pool_small := false       # the item pool setting would let the briefcase run dry: not used
var _box_im = null             # IN THE BRIEFCASE: the game's ItemManager the item was added to
var _box_res = null            # its ItemResource (a copy of BOX_BASE's) in the manager's instanceArray
var _box_amount = null         # its AmountResource in the game's item counts (Amounts)
var _box_failed = null         # an ItemManager without BOX_BASE or shell: not tried again
var _box_shell: Node3D = null  # the game's table shell, body in BOX_COLOR: copied into every briefcase item
var _box_items: Array = []     # the briefcase items drawn so far that are still in the game
var _loader = null             # the game's ShellLoader (its "load shell" sound)

# Graphics state
var _orig_scale_mode: Window.ContentScaleMode = Window.CONTENT_SCALE_MODE_VIEWPORT
var _orig_3d_scale := 1.0
var _orig_bias := 0.0
var _orig_aniso := 2
var _orig_shadow_size := 4096
var _gpu_max_tex := 16384   # largest texture side the graphics card allows (limits the shadow maps)
var _orig_dir_shadow_size := 4096
var _orig_dir_shadow_16 := true
var _orig_soft_pos := 2
var _orig_soft_dir := 2
var _orig_deband := false
var _orig_vsync := DisplayServer.VSYNC_ENABLED
var _orig_max_fps := 0
var _shadows_done := ""        # shadow settings last given to the renderer
var _env_done: Environment = null    # the scene environment the settings were applied to
var _sharpen_layer: CanvasLayer = null
var _sharpen_mat: ShaderMaterial = null
var _base_size := Vector2(960, 540)
var _filters_used := false     # texture filters were changed at some point in this session
var _retro_used := false       # retro filter was switched off at some point in this session
var _fps_next := 0
var _beta_vp: SubViewport = null     # beta render limit: renders the 3D scene above 2x
var _beta_cam: Camera3D = null
var _beta_layer: CanvasLayer = null
var _beta_rect: TextureRect = null
var _beta_running := false     # saved: the beta was active and the game has not ended cleanly yet
var _beta_crashed := false     # the last game ended while the beta was active

# Debug log
var _log_dir := ""             # empty = the folder of this script (the game's mods folder)
var _log_file: FileAccess = null
var _log_path := ""
var _log_next_perf := 0
var _log_stutters := 0         # frames slower than LOG_STUTTER_MS since the last FPS line
var _log_worst_ms := 0
var _log_steam_id: RegEx = null
var _log_user_re: RegEx = null # the Windows user name as a path segment, kept out of the log
var _log_engine_done := false  # the game's log of the previous session was read
var _log_engine_dir := ""      # empty = the game's log folder (test scripts use a folder of their own)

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
var _exit_held: Array = []      # the game's "hold to exit" managers paused while the menu is open: [node, exitAllowed]
var _exit_release_wait := false # menu closed, but the back key is still down: give them back on release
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
var _pages := {}               # "graphics", "cheats", "mods" -> {panel, tabs, pages, tab, status}
var _tab_of := {}              # tab id -> page name
var _gfx_panel: PanelContainer
var _gfx_status: Label
var _i18n_game: Array = []     # [Label, game translation key]: item names in the game's own words
var _style_tab_on: StyleBoxFlat
var _fps_box: PanelContainer
var _fps_label: Label
var _options := {}
var _style_box_on: StyleBoxFlat
var _style_box_off: StyleBoxFlat
var _style_row: StyleBoxFlat
var _style_row_hover: StyleBoxFlat
var _style_unknown: StyleBoxFlat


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
	_build_fps()
	_init_graphics()
	# Test and tool runs (a script started with --script) never write into the player's log.
	var args := OS.get_cmdline_args()
	var test_run := args.has("--script") or args.has("-s")
	if _debug_log and not test_run:
		_open_log("game launched", true)
	# The start line goes out with printerr: the game's log saves it at once, so even the log of a
	# run that crashed early shows whether it was a game or a test run (see _log_engine_errors()).
	var loaded := "v%s%s (language: %s)" % [VERSION, LOG_MARK_GAME, _lang]
	if test_run:
		loaded = "v%s%s (--script), the debug log stays off" % [VERSION, LOG_MARK_TEST]
	printerr(TAG + loaded)
	_dbg("mod", loaded)
	if _beta_crashed:
		_log("graphics: render limit back to 2x - the last game ended while the beta was on")
		_show_toast(_t("beta_crash"))
	if not _gfx_is_default():
		_log("graphics: " + _gfx_summary())


func _exit_tree() -> void:
	# The blocker is deliberately kept out of the scene tree (otherwise the _ready of the
	# game's leaderboard class would run) - so free it here, or it leaks on exit.
	_free_blocker()
	_box_free_shell()
	# A clean exit: the beta did not crash the game. Also gives the window its 3D back.
	_beta_stop()
	_close_log("game closed")


func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == MENU_KEY:
		get_viewport().set_input_as_handled()
		_on_menu_key()
		return
	# F2 only belongs to the mod while SHELL TO THE BACK is on, in a game, with the menu closed.
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == ITEM_KEY \
			and not _menu_open and _in_game and _cm_on("md_back"):
		get_viewport().set_input_as_handled()
		_use_back(false)
		return
	if _menu_open and _is_back_event(event):
		get_viewport().set_input_as_handled()
		_on_back_key()
		return
	# While the menu is open, the game gets no key presses. Mouse clicks are caught by the
	# menu backdrop, and the scene's mouse handlers are paused.
	if _menu_open and (event is InputEventKey or event is InputEventJoypadButton or event is InputEventJoypadMotion):
		get_viewport().set_input_as_handled()


func _process(delta: float) -> void:
	if _exit_release_wait and not _menu_open and not _back_key_down():
		_hold_game_exit(false)
	_check_language()
	var scene = get_tree().current_scene
	if scene != _scene:
		_on_scene_changed(scene)
	# A new scene (or the game itself) can bring another environment: give it the settings too.
	if _world_env() != _env_done:
		_apply_env()

	var now := Time.get_ticks_msec()
	_toast.visible = now < _toast_until
	if _menu_open:
		_update_menu(delta, now)
	if now >= _fps_next and (_fps_box.visible or _gfx_panel.is_visible_in_tree()):
		_fps_next = now + 500
		_update_perf()
	if _log_file != null:
		_log_frame(delta, now)
	if _version_tries > 0:
		_tag_version()

	if not _in_game:
		_hud.visible = false
		if _ach_carry:
			_carry_achievement_block(delta)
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
	_watch_reveals(seq)

	var allowed := _cheats_allowed()
	# Has to run every frame: the dealer forgets what it knows after every shot.
	if _duel and allowed and not seq.is_empty():
		_apply_dealer_knowledge(seq)
		_arm_late_apply()
	_apply_cheats(allowed)

	var state := "%s|%s|%s%s%s%s|%s%s%s%s%s|%s%s%s|%s|%d" % [str(seq), str(_known), _memory_aid, _cheat, _duel,
		_size, _chamber_flipped, _run_tainted, _board_blocked, _is_endless(), allowed, _colorblind(),
		_hint_visible(), _spawner != null, _cm_active_count(), _back_left()]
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
	for pair in _i18n_game:
		var l: Label = pair[0]
		if is_instance_valid(l):
			l.text = _item_name(pair[1])
	_refresh_menu()
	_last_state = ""
	_log("language: " + code)


func _t(key: String) -> String:
	var table: Dictionary = STRINGS.get(_lang, STRINGS["EN"])
	var s: String = table[key] if table.has(key) else STRINGS["EN"].get(key, key)
	# Item names in the game's own words, e.g. "{magnifier}".
	if s.contains("{"):
		s = s.format({"magnifier": _item_name("magnifying glass"), "phone": _item_name("burner phone")})
	return s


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
	_exit_held.clear()   # those nodes belonged to the old scene
	_exit_release_wait = false
	# The game keeps the rounds and item pool of its main scene as shared resources: they outlive
	# the scene and would carry the mods into the next game. So they get their values back here.
	_restore_round_mods()
	_restore_pool_mods()
	_box_remove()
	_box_items.clear()
	_box_failed = null
	_loader = null
	# The scene after a run with cheats or mods (heaven, after the true death) can unlock an
	# achievement of its own: it gets the block too. A new game or the main menu ends that.
	var was_tainted := _in_game and _run_tainted
	_scene = scene
	_in_game = scene != null and scene.scene_file_path.begins_with("res://scenes/main.")
	var to_menu := scene != null and scene.scene_file_path.contains("menu")
	_ach_carry = was_tainted and not _in_game and not to_menu and scene != null
	_ach_state = ""
	_ach_search = 0.0
	_carry_tries = 0
	_shotgun_anim = null
	_last_gun_anim = ""
	_dmg_touched = false
	_med_h0 = -1
	_grab_count = 0
	_grab_item = 0
	_restore_item_counts(null)
	_out_logged = ""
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
	_back_used = 0
	_seq_ref = null
	_known = []
	_dialogue = null
	_items = null
	_last_dia_text = ""
	_last_hands_anim = ""
	_last_state = ""
	_last_dealer_log = ""
	_last_seq_log = ""
	_search_timer = 0.0
	_version_label = null
	_version_tries = VERSION_TRIES if scene != null and not _in_game and not _is_multiplayer() else 0
	_free_blocker()
	_hud.visible = false
	_dbg("game", "scene: " + (scene.scene_file_path if scene != null else "none"))
	if _is_multiplayer():
		_log("multiplayer detected - menu and gameplay features stay off (graphics settings stay)")


# Main menu: writes the mod line right after the game's own version, in the game's own label
# (same font, size and place): "V2.2.0 (STEAM) - V1.5.0 MOD MENU LOADED (BY RHEINWOLF)".
# Only this label's text changes. The multiplayer version check never reads it (it compares
# GlobalVariables.version_to_check), and multiplayer scenes are left alone.
func _tag_version() -> void:
	_version_tries -= 1
	if _scene == null or not is_instance_valid(_scene):
		_version_tries = 0
		return
	if _version_label == null or not is_instance_valid(_version_label):
		_version_label = null
		# The game's MenuManager keeps its version label in "version". Searched once every 60 frames.
		if (VERSION_TRIES - 1 - _version_tries) % 60 != 0:
			return
		for n in _scene.find_children("*", "", true, false):
			if ("version" in n) and n.has_method("SkipIntro") and n.get("version") is Label:
				_version_label = n.get("version")
				break
		if _version_label == null:
			return
	var text := _version_label.text
	# MenuManager._ready() writes the version; before that the label holds a placeholder.
	if text.strip_edges() == "" or text.begins_with("insert"):
		return
	_version_tries = 0
	if not text.contains("MOD MENU LOADED"):
		_version_label.text = text + VERSION_LINE % VERSION
		_dbg("ui", "main menu version line: " + _version_label.text)


func _free_blocker() -> void:
	if _blocker != null and is_instance_valid(_blocker):
		_blocker.free()
	_blocker = null


func _needs_search() -> bool:
	if _spawner != null and not is_instance_valid(_spawner):
		_spawner = null
	if _ending != null and not is_instance_valid(_ending):
		_ending = null
	if _dialogue != null and not is_instance_valid(_dialogue):
		_dialogue = null
	if _items != null and not is_instance_valid(_items):
		_items = null
	var missing: bool = _ending == null or _dialogue == null or _items == null
	return _spawner == null or (missing and _ending_tries < 10)


func _find_nodes() -> void:
	if _scene == null or not is_instance_valid(_scene):
		return
	for n in _scene.find_children("*", "", true, false):
		if _spawner == null and ("sequenceArray" in n) and n.has_method("SpawnShells"):
			_spawner = n
		elif _ending == null and ("board" in n) and n.has_method("FinalScore"):
			_ending = n
		elif _dialogue == null and ("dialogueUI" in n) and n.has_method("ShowText_Forever"):
			_dialogue = n
		elif _items == null and ("animator_playerHands" in n) and n.has_method("InteractWith"):
			_items = n
		elif _loader == null and ("speaker_loadShell" in n) and ("speaker_rackShotgun" in n):
			_loader = n
	if _spawner == null:
		return
	if _round_manager == null:
		_round_manager = _spawner.roundManager
		_show_hint()
		_log("single-player detected (EndingManager found: %s, phone/magnifier tracking: %s)"
			% [str(_ending != null), str(_dialogue != null and _items != null)])
	if _ending == null or _dialogue == null or _items == null:
		_ending_tries += 1


func _is_endless() -> bool:
	return _round_manager != null and is_instance_valid(_round_manager) and _round_manager.endless


# ---------------------------------------------------------------- Memory aid

# Keeps what you know about the current load in step with it:
# - a new load (the game creates a new array for it) or a reshuffle: nothing known yet,
# - a fired or ejected shell (front removed): what you knew moves up with the shells,
# - the inverter (only sequenceArray[0] changes): the chambered shell is unknown again,
#   unless you have seen it with the magnifier.
func _track_knowledge(seq: Array) -> void:
	var same_load := is_same(seq, _seq_ref)
	if same_load and seq == _prev_seq:
		return
	if not same_load:
		_seq_ref = seq
		_known = []
		_chamber_flipped = false
		_back_used = 0
		_grab_count = 0   # the items of the next load are drawn after this one
		# Only what the game shows everyone: the shells laid out on the table before loading.
		if not seq.is_empty():
			_dbg("game", "new load: %d shells, %d live, %d blank" % [seq.size(), seq.count("live"), seq.count("blank")])
	elif seq.size() == _prev_seq.size() and not seq.is_empty() \
			and seq[0] != _prev_seq[0] and seq.slice(1) == _prev_seq.slice(1):
		_chamber_flipped = not _chamber_flipped
		_log("inverter detected - chambered shell flipped")
	elif not _prev_seq.is_empty() and seq == _prev_seq.slice(1):
		_known = _known.slice(1)
		_chamber_flipped = false
		# Fired or ejected: everyone at the table sees what it was.
		_dbg("game", "shell out: %s, %d left" % [_prev_seq[0], seq.size()])
	else:
		_known = []
		_chamber_flipped = false
		if _prev_seq.is_empty():   # a load that filled an empty array
			_back_used = 0
			_dbg("game", "new load: %d shells, %d live, %d blank" % [seq.size(), seq.count("live"), seq.count("blank")])
	_known.resize(seq.size())   # new entries are null = not seen
	_prev_seq = seq.duplicate()


func _is_known(i: int) -> bool:
	return i < _known.size() and _known[i] == true


# What the game shows you about the shells, remembered like a player would:
# - the magnifier ("player use magnifier" on your hand animator) shows the chambered shell,
# - the burner phone names one shell in the dialogue box (see _phone_index).
# The dealer uses its items with its own animations and no dialogue, so that reveals nothing.
func _watch_reveals(seq: Array) -> void:
	if _items != null and is_instance_valid(_items):
		var hands = _items.animator_playerHands
		var anim := ""
		if hands != null and is_instance_valid(hands):
			anim = str(hands.current_animation)
		if anim != _last_hands_anim:
			_last_hands_anim = anim
			if anim == "player use magnifier" and not seq.is_empty():
				_set_known(0, "magnifier")
			elif anim == "player use expired pills":
				_on_medicine()
	if _dialogue != null and is_instance_valid(_dialogue):
		var ui = _dialogue.dialogueUI
		var text := ""
		if ui != null and is_instance_valid(ui) and ui.visible:
			text = ui.text
		if text != _last_dia_text:
			_last_dia_text = text
			var i := _phone_index(text, seq)
			if i > 0:
				_set_known(i, "burner phone")


func _set_known(i: int, source: String) -> void:
	if i >= _known.size() or _known[i] == true:
		return
	_known[i] = true
	_log("%s showed shell %d" % [source, i + 1])


# The burner phone's message is built like this in the game (BurnerPhone.SendDialogue):
# tr("SEQUENCE2".."SEQUENCE7") for shell 2..7, a line break, "... " and the live or blank
# word. The same text built here in the current language tells which shell it named. It
# only counts if live/blank also matches the shell, so a wrong match can't reveal anything.
func _phone_index(text: String, seq: Array) -> int:
	if not text.contains("\n"):
		return -1
	for i in range(1, mini(seq.size(), 7)):
		var first := tr(tr("SEQUENCE%d" % (i + 1)))
		if not text.begins_with(first + "\n"):
			continue
		for is_live in [true, false]:
			var second := tr("LIVEROUND" if is_live else "BLANKROUND")
			if second.contains("%s"):
				second = second % ""
			if text == first + "\n" + "... " + tr(second):
				return i if (seq[i] == "live") == is_live else -1
	return -1


# ---------------------------------------------------------------- Leaderboard

func _update_taint() -> void:
	if not _in_game:
		return
	if not _run_tainted:
		if _cm_count(false) > 0:
			_taint("was_cheat")
		elif _cm_count(true) > 0:
			_taint("was_mod")
	if not _run_tainted:
		return
	if not _board_blocked and not _block_failed:
		_block_leaderboard()
	if _ach_state == "" and _scene != null and is_instance_valid(_scene):
		var n := _block_achievements(_scene)
		_ach_state = "failed" if n < 0 else ("blocked" if n > 0 else "none")
		_last_state = ""
		if n < 0:
			push_warning(TAG + "could not block the Steam achievements")
		_log("Steam achievements: " + {"failed": "block failed - cheats and mods stay off",
			"blocked": "blocked for this run", "none": "no achievement manager in this scene"}[_ach_state])


func _taint(reason_key: String) -> void:
	_run_tainted = true
	_taint_reason = reason_key
	_last_state = ""
	_log("this run does not count for the leaderboard and achievements (" + STRINGS["EN"][reason_key].to_lower() + ")")


# Cheats and mods only work while their run is safely kept out of the leaderboard (in Double or
# Nothing, the only mode that uploads) and away from the Steam achievements.
func _cheats_allowed() -> bool:
	return (not _is_endless() or _board_blocked) and _ach_state != "failed"


# Steam achievements: the game unlocks them through one achievement manager per scene (script
# AchievementManager.gd: UnlockAchievement() and ClearAchievement(), nothing else). Each one gets
# a script with the same two functions that only write a line into the game's log. The game calls
# them by name, so they are found on the new script. It does not extend the game's script: that
# would compile the game's one again (it fails outside the game, where GlobalVariables is unknown).
# Returns how many were blocked, -1 if it failed.
func _block_achievements(root: Node) -> int:
	var count := 0
	for n in root.find_children("*", "", true, false):
		var s = n.get_script()
		if s == null or not str(s.resource_path).ends_with("AchievementManager.gd"):
			continue
		if _ach_script == null:
			var gd := GDScript.new()
			gd.source_code = ("extends Node\n\nfunc UnlockAchievement(apiname : String):\n\tprint(\"" + TAG
				+ "achievement \" + apiname + \" blocked (cheats or mods were on during this run)\")\n\n"
				+ "func ClearAchievement(_apiname : String):\n\tpass\n")
			if gd.reload() != OK:
				return -1
			_ach_script = gd
		n.set_script(_ach_script)
		if n.get_script() != _ach_script:
			return -1
		count += 1
	return count


# The scene after a run with cheats or mods (e.g. heaven after the true death) has its own
# achievement manager. Looked for once a second, for a few seconds.
func _carry_achievement_block(delta: float) -> void:
	_ach_search -= delta
	if _ach_search > 0.0 or _ach_state != "":
		return
	_ach_search = 1.0
	if _scene == null or not is_instance_valid(_scene):
		return
	var n := _block_achievements(_scene)
	_carry_tries += 1
	if n != 0:
		_ach_state = "failed" if n < 0 else "blocked"
		_log("Steam achievements of the scene after the run: " + ("block failed" if n < 0 else "blocked"))
	elif _carry_tries >= 5:
		_ach_state = "none"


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
	gd.source_code = "extends Board\n\nfunc UploadScore(_a, _b, _c):\n\tprint(\"" + TAG + "leaderboard upload blocked (a cheat or a mod was on during this run)\")\n"
	if gd.reload() != OK:
		_block_failed = true
		push_warning(TAG + "could not enable the leaderboard protection")
		return
	_blocker = gd.new()
	_ending.board = _blocker
	_board_blocked = _ending.board == _blocker
	_block_failed = not _board_blocked
	_last_state = ""
	_log("leaderboard upload blocked for this run" if _board_blocked else "leaderboard protection failed")


# ---------------------------------------------------------------- Dealer knows all (was: duel mode)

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
		_log(msg)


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


# ---------------------------------------------------------------- Cheats and mods
#
# Everything works through the game's own variables, at moments the game itself reads them:
# - damage: set when a shotgun animation starts; the game takes the lives 2 seconds later,
# - items: the counts its random draw looks at, and how many items you have drawn,
# - rounds and item pool: shared resources of the main scene, so their values are kept and
#   given back (on a scene change, or when a setting goes back to ORIGINAL).

func _cm_default(id: String) -> String:
	return CM_CHOICES[id][0]


func _cm_on(id: String) -> bool:
	return _cm.get(id, _cm_default(id)) != _cm_default(id)


func _cm_defaults() -> void:
	for id in CM_CHOICES:
		_cm[id] = _cm_default(id)
	_sync_cm()


func _sync_cm() -> void:
	_cheat = _cm["cheat"] == "on"
	_duel = _cm["duel"] == "on"


# How many cheats (mods = false) or mods (mods = true) are not at the game's own setting.
func _cm_count(mods: bool) -> int:
	var n := 0
	for id in CM_CHOICES:
		if (id in MOD_IDS) == mods and _cm_on(id):
			n += 1
	return n


func _cm_active_count() -> int:
	return _cm_count(false) * 100 + _cm_count(true)


func _cm_summary() -> String:
	var parts := PackedStringArray()
	for id in CM_CHOICES:
		if _cm_on(id):
			parts.append("%s=%s" % [id, _cm[id]])
	return "none" if parts.is_empty() else " ".join(parts)


func _item_name(item: String) -> String:
	if item == BOX_ITEM:
		return _t("md_back")
	return tr(ITEM_KEYS[item]) if ITEM_KEYS.has(item) else item.to_upper()


func _pool_item(id: String) -> String:
	for item in POOL_IDS:
		if POOL_IDS[item] == id:
			return item
	return ""


func _rm_ok() -> bool:
	return _in_game and _round_manager != null and is_instance_valid(_round_manager)


func _apply_cheats(allowed: bool) -> void:
	if not _rm_ok():
		return
	var rm = _round_manager
	_apply_round_mods(rm, allowed)
	_apply_pool_mods(rm, allowed)
	_watch_shots(rm)
	_watch_medicine(rm)
	_apply_box(rm, allowed)
	_apply_items(rm, allowed)
	# ENDLESS HANDCUFFS: the dealer only breaks free at his second turn in cuffs
	# (DealerIntelligence.dealerAboutToBreakFree). Until the next load takes them off, he never gets there.
	if allowed and _cm["ch_cuffed"] == "on" and rm.dealerCuffed:
		var ai = _get_dealer()
		if ai != null and ai.dealerAboutToBreakFree:
			ai.dealerAboutToBreakFree = false
			_dbg("cheat", "endless handcuffs: the dealer stays cuffed")


# --- Damage (INVULNERABLE, DOUBLE DAMAGE)

func _watch_shots(rm) -> void:
	if _shotgun_anim == null or not is_instance_valid(_shotgun_anim):
		_shotgun_anim = null
		var ai = _get_dealer()
		if ai != null and ("animator_shotgun" in ai) and ai.animator_shotgun is AnimationPlayer:
			_shotgun_anim = ai.animator_shotgun
		if _shotgun_anim == null:
			return
	var a := str(_shotgun_anim.current_animation)
	if a == _last_gun_anim:
		return
	_last_gun_anim = a
	if SHOT_ANIMS.has(a):
		_on_shot(rm, a)


# A shot starts. The game subtracts currentShotgunDamage about 2 seconds later. Its own value is
# 2 with a sawed-off barrel, else 1; the cheats set theirs for this one shot.
func _on_shot(rm, anim: String) -> void:
	var target: String = SHOT_ANIMS[anim]
	var base := 2 if rm.barrelSawedOff else 1
	var dmg := base
	if _cheats_allowed():
		if target == "player" and _cm["ch_god"] == "on":
			dmg = 0
		elif target == "dealer_by_player" and _cm["ch_double"] == "on":
			dmg = base * 2
	if dmg != base:
		rm.currentShotgunDamage = dmg
		_dmg_touched = true
		_log("%s: this shot does %d damage instead of %d" % ["invulnerable" if dmg == 0 else "double damage", dmg, base])
	elif _dmg_touched:
		rm.currentShotgunDamage = base
		_dmg_touched = false


# INVULNERABLE and the expired medicine: it takes a life right away and ends the game at 0 in the
# same step. At 1 life you get a second one for that moment; afterwards the result is set to what
# the pills would have given (a life lost comes back).
func _on_medicine() -> void:
	if not _rm_ok() or not _cheats_allowed() or _cm["ch_god"] != "on":
		return
	var rm = _round_manager
	_med_h0 = rm.health_player
	_med_seen = false
	_med_until = Time.get_ticks_msec() + 20000
	if _med_h0 == 1:
		rm.health_player = 2
	_log("invulnerable: expired medicine taken at %d lives" % _med_h0)


func _watch_medicine(rm) -> void:
	if _med_h0 < 0:
		return
	var raised := _med_h0 == 1
	var maxh: int = rm.roundArray[0].startingHealth if not rm.roundArray.is_empty() else 6
	var hp: int = rm.health_player
	if hp < _med_h0:
		rm.health_player = _med_h0
	elif raised and hp > 2:
		rm.health_player = mini(_med_h0 + 2, maxh)
	var hc = rm.healthCounter
	if hc != null and is_instance_valid(hc):
		if hc.overriding_medicine:
			_med_seen = true
		elif _med_seen:
			# Done. With the wire cut (the final round) the pills give nothing: back to the one life.
			if raised and rm.wireIsCut_player and rm.health_player == 2:
				rm.health_player = 1
				hc.UpdateDisplay()
			_med_h0 = -1
	if Time.get_ticks_msec() > _med_until:
		_med_h0 = -1


# --- Items (CHOOSE ITEM, YOUR ITEMS PER LOAD)

func _apply_items(rm, allowed: bool) -> void:
	var im = rm.itemManager
	if im == null or not is_instance_valid(im):
		return
	# Every draw from the briefcase makes a new item: count them (reset with every new load).
	var a = im.activeItem
	if a != null and is_instance_valid(a) and a.get_instance_id() != _grab_item:
		_grab_item = a.get_instance_id()
		_grab_count += 1
	var r = rm.roundArray[rm.currentRound] if rm.currentRound < rm.roundArray.size() else null
	# YOUR ITEMS PER LOAD: the game ends your drawing when numberOfItemsGrabbed reaches the
	# number of the round (checked when you put an item down). The dealer draws that number too.
	if allowed and _cm_on("ch_items_n") and r != null and r.usingItems and _grab_count > 0:
		var to_grab: int = r.numberOfItemsToGrab
		var want := to_grab if _grab_count >= int(_cm["ch_items_n"]) else to_grab - 1
		if to_grab > 0 and im.numberOfItemsGrabbed != want:
			im.numberOfItemsGrabbed = want
	# The game draws evenly from the items a side holds fewer of than the pool allows (its own
	# count per side). An item that looks full in that count can't come out for that side, and
	# each of its other items comes more often, all in the same proportion.
	# CHOOSE ITEM: everything but the chosen item looks full to your draw.
	# SHELL ORDER / DEALER KNOWS ALL: magnifier and phone look full to your / the dealer's draw.
	var chosen: String = _cm["ch_item"]
	var amounts = im.amounts
	var fake_p := {}   # item name -> the count your draw sees
	var fake_d := {}   # item name -> the count the dealer's draw sees
	var out_p: Array = []
	var out_d: Array = []
	if allowed and amounts != null:
		if chosen != "random" and _item_choosable(rm, amounts, chosen):
			var held := _held_items(im)
			for res in amounts.array_amounts:
				if res.itemName == chosen:
					var n: int = held.get(chosen, 0)
					fake_p[chosen] = n + 1 if n == res.amount_active else n
				elif res.amount_active > 0:
					fake_p[res.itemName] = res.amount_active
		else:
			out_p = _side_out(amounts, _cheat)
			for item in out_p:
				fake_p[item] = _amount_of(amounts, item).amount_active
		out_d = _side_out(amounts, _duel)
		for item in out_d:
			fake_d[item] = _amount_of(amounts, item).amount_active
	var out := ""
	if not (out_p.is_empty() and out_d.is_empty()):
		out = "yours without [%s], the dealer's without [%s]" % [", ".join(PackedStringArray(out_p)),
			", ".join(PackedStringArray(out_d))]
	if out != _out_logged:
		_out_logged = out
		_log("draws: " + (out if out != "" else "all items again"))
	_set_fakes(im, amounts, fake_p, fake_d)


# The items of KNOW_ITEMS one side's draw leaves out while it knows every shell (on): those the
# pool has, unless the item pool sets them to ON. If the rest could ever run dry (POOL_MIN, the
# handsaw not counted, nor the briefcase item: the dealer never draws it), that side keeps them.
func _side_out(amounts, on: bool) -> Array:
	var out: Array = []
	if not on:
		return out
	var left := 0
	for res in amounts.array_amounts:
		if res.amount_active <= 0:
			continue
		if res.itemName in KNOW_ITEMS and _pool_mode(res.itemName) == "original":
			out.append(res.itemName)
		elif res.itemName != "handsaw" and res.itemName != BOX_ITEM:
			left += res.amount_active
	return out if left >= POOL_MIN else []


# Sets the faked counts (item name -> count) for your draw and the dealer's. Counts the mod no
# longer fakes get their real number back.
func _set_fakes(im, amounts, fake_p: Dictionary, fake_d: Dictionary) -> void:
	if _fake_amounts != null and _fake_amounts != amounts:
		_restore_item_counts(im)
	_restore_item_counts(im, fake_p, fake_d)
	if fake_p.is_empty() and fake_d.is_empty():
		return
	_fake_amounts = amounts
	for res in amounts.array_amounts:
		if fake_p.has(res.itemName):
			_fake_player[res.itemName] = true
			if res.amount_player != fake_p[res.itemName]:
				res.amount_player = fake_p[res.itemName]
		if fake_d.has(res.itemName):
			_fake_dealer[res.itemName] = true
			if res.amount_dealer != fake_d[res.itemName]:
				res.amount_dealer = fake_d[res.itemName]


func _item_choosable(rm, amounts, chosen: String) -> bool:
	var res = _amount_of(amounts, chosen)
	if res == null or res.amount_active <= 0:
		return false   # not in the pool of this game mode (MODS > ITEM POOL can add it)
	# In the first load of a round with 2 lives the game leaves the handsaw out of the draw.
	if chosen == "handsaw" and rm.currentRound == 0 and not rm.roundArray.is_empty() \
			and rm.roundArray[0].startingHealth == 2:
		return false
	return true


func _amount_of(amounts, item: String):
	for res in amounts.array_amounts:
		if res.itemName == item:
			return res
	return null


# Your items (or the dealer's), counted on the table (yours including one in your hand):
# item name -> count.
func _held_items(im, dealer := false) -> Dictionary:
	var held := {}
	if im == null or not is_instance_valid(im):
		return held
	var parent = im.itemSpawnParent
	if parent == null or not is_instance_valid(parent):
		return held
	for c in parent.get_children():
		if c.is_queued_for_deletion() or c.get_child_count() < 2:
			continue
		var ind = c.get_child(0)
		var branch = c.get_child(1)
		if not ("isDealerItem" in ind) or not ("itemName" in branch) or ind.isDealerItem != dealer:
			continue
		held[branch.itemName] = held.get(branch.itemName, 0) + 1
	return held


# The real counts back for the faked ones: the items each side has on the table (none without
# an item manager, e.g. after a scene change). Items in keep_p / keep_d stay faked.
func _restore_item_counts(im, keep_p := {}, keep_d := {}) -> void:
	if _fake_amounts == null:
		return
	var back_p: Array = _fake_player.keys().filter(func(item): return not keep_p.has(item))
	var back_d: Array = _fake_dealer.keys().filter(func(item): return not keep_d.has(item))
	if back_p.is_empty() and back_d.is_empty():
		return   # every frame while faking: nothing to give back
	var held_p := _held_items(im)
	var held_d := _held_items(im, true)
	for res in _fake_amounts.array_amounts:
		if res.itemName in back_p:
			res.amount_player = held_p.get(res.itemName, 0)
		if res.itemName in back_d:
			res.amount_dealer = held_d.get(res.itemName, 0)
	for item in back_p:
		_fake_player.erase(item)
	for item in back_d:
		_fake_dealer.erase(item)
	if _fake_player.is_empty() and _fake_dealer.is_empty():
		_fake_amounts = null


# --- Rounds (LIVES, SHELLS PER LOAD, ITEMS PER LOAD)

const ROUND_KEYS := ["startingHealth", "amountLive", "amountBlank", "numberOfItemsToGrab", "usingItems"]


func _apply_round_mods(rm, allowed: bool) -> void:
	var on := allowed and (_cm_on("md_health") or _cm_on("md_shells") or _cm_on("md_items"))
	if not on:
		if not _round_orig.is_empty():
			_restore_round_mods()
		return
	for b in rm.batchArray:
		if b == null or not is_instance_valid(b) or not ("roundArray" in b):
			continue
		for r in b.roundArray:
			if r != null:
				_apply_round(r)


func _apply_round(r) -> void:
	var cur := {}
	for k in ROUND_KEYS:
		cur[k] = r.get(k)
	# Values the mod did not set are the game's: at the start, or new ones it rolled (Double or
	# Nothing). Checked one by one, so the game's new value never mixes with one of the mod's.
	if not _round_orig.has(r):
		_round_orig[r] = cur.duplicate()
	else:
		var was: Dictionary = _round_set.get(r, {})
		for k in ROUND_KEYS:
			if cur[k] != was.get(k):
				_round_orig[r][k] = cur[k]
	var o: Dictionary = _round_orig[r]
	var want := o.duplicate()
	# Only the first round of a batch has lives (the game sets them at its start).
	if _cm_on("md_health") and int(o["startingHealth"]) > 0:
		want["startingHealth"] = int(_cm["md_health"])
	if _cm_on("md_shells"):
		var n := int(_cm["md_shells"])
		var total: int = int(o["amountLive"]) + int(o["amountBlank"])
		var live: int = n / 2 if total <= 0 else roundi(float(n) * int(o["amountLive"]) / total)
		live = clampi(live, 1, n - 1)
		want["amountLive"] = live
		want["amountBlank"] = n - live
	if _cm_on("md_items"):
		var n := int(_cm["md_items"])
		want["numberOfItemsToGrab"] = n
		want["usingItems"] = n > 0
	if want != cur:
		for k in ROUND_KEYS:
			r.set(k, want[k])
	_round_set[r] = want


func _restore_round_mods() -> void:
	for r in _round_orig:
		if r == null or not is_instance_valid(r):
			continue
		var was: Dictionary = _round_set.get(r, {})
		for k in ROUND_KEYS:
			if r.get(k) == was.get(k):   # else the game has changed it since: its value stays
				r.set(k, _round_orig[r][k])
	if not _round_orig.is_empty():
		_log("rules mods: the game's rounds restored")
	_round_orig.clear()
	_round_set.clear()


# --- Item pool

# The item pool setting of an item: original, on or off.
func _pool_mode(item: String) -> String:
	return _cm.get(POOL_IDS.get(item, ""), "original")


# A pool row of magnifier or phone while SHELL ORDER or DEALER KNOWS ALL takes them from a side's draws.
func _knowledge_row(id: String) -> bool:
	return _pool_item(id) in KNOW_ITEMS and (_cheat or _duel)


func _pool_custom() -> bool:
	for item in POOL_IDS:
		if _pool_mode(item) != "original":
			return true
	return false


func _apply_pool_mods(rm, allowed: bool) -> void:
	var im = rm.itemManager
	if not (allowed and _pool_custom()) or im == null or not is_instance_valid(im) or im.amounts == null:
		if not _pool_orig.is_empty():
			_restore_pool_mods()
		_pool_small = false
		return
	var want := {}
	var sum := 0
	for res in im.amounts.array_amounts:
		if res.itemName == BOX_ITEM:
			continue   # IN THE BRIEFCASE sets its own count
		var cur: int = res.amount_active
		if not _pool_orig.has(res) or _pool_set.get(res, -1) != cur:
			_pool_orig[res] = cur   # set by the game (at the start of every round of the main game)
		var game: int = _pool_orig[res]
		var w := game
		match _pool_mode(res.itemName):
			"on":
				# Items the main game leaves out get the number Double or Nothing uses.
				w = game if game > 0 else maxi(int(res.amount_don), 1)
			"off":
				w = 0
		want[res] = w
		if res.itemName != "handsaw":
			sum += w
	# Before the game has filled its pool (all 0), nothing is changed.
	var small := sum < POOL_MIN
	if small != _pool_small:
		_pool_small = small
		_log("item pool: too few items left (%d, at least %d) - the game's pool is used" % [sum, POOL_MIN] if small
			else "item pool: " + _cm_summary())
	for res in want:
		var w: int = _pool_orig[res] if small else want[res]
		if res.amount_active != w:
			res.amount_active = w
		_pool_set[res] = w


func _restore_pool_mods() -> void:
	for res in _pool_orig:
		if res != null and is_instance_valid(res) and res.amount_active == _pool_set.get(res, -1):
			res.amount_active = _pool_orig[res]
	if not _pool_orig.is_empty():
		_log("item pool: the game's pool restored")
	_pool_orig.clear()
	_pool_set.clear()


# --- One-click cheats

# Your turn: the game lets you pick up the shotgun (and nothing else is going on).
func _players_turn() -> bool:
	if not _rm_ok():
		return false
	var perm = _round_manager.perm
	if perm == null or not is_instance_valid(perm):
		return false
	for b in perm.interactionBranchArray:
		if b != null and is_instance_valid(b) and b.interactionAlias == "shotgun":
			return b.interactionAllowed
	return false


# "" if the cheat can be used now, else the string key of the reason.
func _action_check(id: String) -> String:
	if not _rm_ok() or _spawner == null or not is_instance_valid(_spawner):
		return "v_in_game"
	if not _players_turn():
		return "v_your_turn"
	var rm = _round_manager
	if rm.roundArray.is_empty():
		return "v_not_now"
	match id:
		"ch_refill":
			if rm.wireIsCut_player or rm.health_player >= rm.roundArray[0].startingHealth:
				return "v_not_now"
		"ch_dealer1":
			if rm.health_opponent <= 1:
				return "v_not_now"
		"ch_flip":
			if _spawner.sequenceArray.is_empty():
				return "v_not_now"
	return ""


func _use_action(id: String) -> void:
	if id == "md_back_use":
		_use_back(true)
		return
	var why := _action_check(id)
	if why != "":
		_flash(id, _t(why), COL_MARK)
		return
	# In the middle of a clean run: only after a second click.
	if _in_game and not _run_tainted and _confirm_id != id:
		_confirm_id = id
		_confirm_until = Time.get_ticks_msec() + CONFIRM_MS
		_refresh_menu()
		return
	_confirm_id = ""
	if not _run_tainted:
		_taint("was_cheat")
	_update_taint()
	if not _cheats_allowed():
		_flash(id, _t("v_no_protect"), COL_BAD)
		return
	var rm = _round_manager
	match id:
		"ch_refill":
			rm.health_player = rm.roundArray[0].startingHealth
			rm.healthCounter.UpdateDisplay()
			_log("cheat: lives refilled to %d" % rm.health_player)
		"ch_dealer1":
			rm.health_opponent = 1
			rm.healthCounter.UpdateDisplay()
			_log("cheat: dealer down to 1 life")
		"ch_flip":
			var seq: Array = _spawner.sequenceArray
			seq[0] = "blank" if seq[0] == "live" else "live"
			_log("cheat: chambered shell flipped")
	_flash(id, _t("v_done"), COL_OK)
	_last_state = ""


# --- Custom item: SHELL TO THE BACK (a mod, idea by u/StinkySlinky1218 on Reddit)
#
# Used with F2 in the game or with its row on the mods page, on your turn, as often per load as
# set. The chambered shell goes to the back of the shotgun and the next one comes up. The game
# only reads sequenceArray[0] when a shell is fired, ejected or looked at, so turning the array
# in place is all it takes. What you and the dealer know moves along with the shells.

func _back_left() -> int:
	if not _cm_on("md_back"):
		return 0
	return maxi(0, int(_cm["md_back"]) - _back_used)


# "" if the item can be used now, else the string key of the reason.
func _back_check() -> String:
	if not _cm_on("md_back"):
		return "v_off"
	var why := _action_check("md_back_use")
	if why != "":
		return why
	if not _cheats_allowed():
		return "v_no_protect"
	if _back_left() <= 0:
		return "v_none_left"
	# With one shell nothing would change. Right after the inverter you don't know the chambered
	# shell, and the shell display can only keep that for the chamber. (Shells of one kind only
	# are not refused: that would tell you something you may not have counted.)
	var seq: Array = _spawner.sequenceArray
	if seq.size() < 2 or (_chamber_flipped and not _is_known(0)):
		return "v_not_now"
	return ""


func _use_back(from_menu: bool) -> void:
	var why := _back_check()
	if why == "":
		_send_back()
	var text := _t(why) if why != "" else (_t("v_done") if from_menu else _t("back_done"))
	if from_menu:
		_flash("md_back_use", text, COL_OK if why == "" else COL_MARK)
	else:
		_show_toast(text)


func _send_back() -> void:
	_back_used += 1
	_turn_shells()
	_log("mod: shell sent to the back (%d of %s in this load), %d shells" % [_back_used, _cm["md_back"],
		_spawner.sequenceArray.size()])


# The chambered shell to the back (F2, the menu row and the briefcase item).
func _turn_shells() -> void:
	if not _run_tainted:
		_taint("was_mod")
	_update_taint()
	var seq: Array = _spawner.sequenceArray
	seq.append(seq.pop_front())   # in place: the game keeps the same array
	_known.resize(seq.size())
	_known.append(_known.pop_front())
	_chamber_flipped = false      # only allowed when the flipped chamber was known: it moved back
	_prev_seq = seq.duplicate()   # so _track_knowledge sees no change of its own
	var ai = _get_dealer()
	if ai != null:
		var dk = ai.sequenceArray_knownShell
		if dk.size() == seq.size() and not dk.is_empty():
			dk.append(dk.pop_front())
		# It only knows the chambered shell from the magnifier or the last shell: that one moved
		# back. With DEALER KNOWS ALL it learns the new one in the next frame.
		ai.dealerKnowsShell = false
		ai.knownShell = ""
		ai.dealerTarget = ""
		_last_dealer_log = ""
	_last_state = ""


# --- The same item in the briefcase (IN THE BRIEFCASE)
#
# The game draws an item from the names in its item counts (Amounts) and makes it from the matching
# ItemResource of the ItemManager. The mod adds one of each, copied from BOX_BASE, and dresses every
# drawn copy as the shell. Only your draws can bring it: its dealer count always looks full. The
# game's InteractWith() knows no such item, does nothing for it and leaves you without control, so
# the mod does the rest when the item leaves your hand: the shell to the back, the game's "load
# shell" sound, then the game's own EnablePermissions(). Item is refused (the game's own "invalid"
# cursor) when F2 would be refused for the shells: one shell left, or the inverted chamber unknown.

func _apply_box(rm, allowed: bool) -> void:
	var im = rm.itemManager
	if im == null or not is_instance_valid(im):
		return
	var n := int(_cm["md_back_box"]) if allowed and _cm_on("md_back_box") else 0
	if n > 0 and _box_im != im and not _box_add(im):
		return
	if _box_amount != null and _box_im == im:
		if n == 0:
			_box_remove()
		else:
			# The game sets amount_active from amount_main or amount_don at the start of every round.
			for k in ["amount_active", "amount_main", "amount_don", "amount_dealer"]:
				if _box_amount.get(k) != n:
					_box_amount.set(k, n)
	_update_box_items()


func _box_add(im) -> bool:
	if _box_failed == im:
		return false
	_box_remove()
	var base = null
	for r in im.instanceArray:
		if r != null and r.itemName == BOX_BASE:
			base = r
			break
	var amounts = im.amounts
	if base == null or base.instance == null or amounts == null or amounts.array_amounts.is_empty() \
			or im.itemSpawnParent == null or not _box_find_shell():
		_box_failed = im
		_log("briefcase item: the game's %s or shotgun shell not found - it stays out of the briefcase" % BOX_BASE)
		return false
	_box_res = base.duplicate()
	_box_res.itemName = BOX_ITEM
	_box_amount = amounts.array_amounts[0].duplicate()
	_box_amount.itemName = BOX_ITEM
	for k in ["amount_active", "amount_main", "amount_don", "amount_dealer"]:
		_box_amount.set(k, 0)
	_box_amount.amount_player = _held_items(im).get(BOX_ITEM, 0)
	# New arrays instead of adding to the game's: the scene's arrays stay as they are.
	var ia = im.instanceArray.duplicate()
	ia.append(_box_res)
	im.instanceArray = ia
	var aa = amounts.array_amounts.duplicate()
	aa.append(_box_amount)
	amounts.array_amounts = aa
	if not im.itemSpawnParent.child_entered_tree.is_connected(_on_item_spawned):
		im.itemSpawnParent.child_entered_tree.connect(_on_item_spawned)
	_box_im = im
	_log("briefcase item: shell to the back can come out of the briefcase (at most %s on your table)" % _cm["md_back_box"])
	return true


func _box_remove() -> void:
	var im = _box_im
	if im != null and is_instance_valid(im):
		var ia = im.instanceArray.duplicate()
		ia.erase(_box_res)
		im.instanceArray = ia
		if im.amounts != null and is_instance_valid(im.amounts):
			var aa = im.amounts.array_amounts.duplicate()
			aa.erase(_box_amount)
			im.amounts.array_amounts = aa
		var parent = im.itemSpawnParent
		if parent != null and is_instance_valid(parent) and parent.child_entered_tree.is_connected(_on_item_spawned):
			parent.child_entered_tree.disconnect(_on_item_spawned)
		_log("briefcase item: out of the briefcase again")
	_box_im = null
	_box_res = null
	_box_amount = null
	_box_free_shell()


# The game's shotgun shell as the game lays it out on the table (ShellSpawner.shellInstance: the hull
# with brass and body, and its cap), kept outside the tree as a template. Only its meshes; the body
# in BOX_COLOR (a copy: the game's material stays as it is).
func _box_find_shell() -> bool:
	if _box_shell != null and is_instance_valid(_box_shell):
		return true
	if _spawner == null or not is_instance_valid(_spawner) or not (_spawner.get("shellInstance") is PackedScene):
		return false
	var s = _spawner.shellInstance.instantiate()
	if not (s is MeshInstance3D) or s.mesh == null or s.mesh.get_surface_count() < 2:
		if s != null:
			s.free()
		return false
	s.set_script(null)
	for c in s.get_children():
		if c is MeshInstance3D:
			c.set_script(null)
		else:
			s.remove_child(c)
			c.free()
	var body = s.get_active_material(1)
	body = body.duplicate() if body is BaseMaterial3D else StandardMaterial3D.new()
	body.albedo_color = BOX_COLOR
	s.set_surface_override_material(1, body)
	s.name = "bmm shell"
	# No longer an instance of the game's scene: a copy would be made from that scene again,
	# with the script node removed above.
	s.scene_file_path = ""
	_box_shell = s
	return true


func _box_free_shell() -> void:
	if _box_shell != null and is_instance_valid(_box_shell):
		_box_shell.free()
	_box_shell = null


# The game adds every drawn item to its spawn parent right after making it: yours is its activeItem,
# and its name in your draw list at randindex says which item it is.
func _on_item_spawned(node: Node) -> void:
	var im = _box_im
	if im == null or not is_instance_valid(im) or node != im.activeItem or node.get_child_count() < 4:
		return
	var avail = im.availableItemsToGrabArray_player
	var i = im.randindex
	if not (avail is Array) or not (i is int) or i < 0 or i >= avail.size() or avail[i] != BOX_ITEM:
		return
	_dress_box_item(node, im.interaction)


func _dress_box_item(node: Node, inter) -> void:
	node.get_child(1).itemName = BOX_ITEM
	node.get_child(0).itemName = _t("md_back")
	node.get_child(0).itemDescription = _t("box_desc")
	_box_look(node, _box_shell)
	node.tree_exiting.connect(_on_box_item_exit.bind(node, inter))
	_box_items.append(node)
	_log("briefcase item: you drew shell to the back")


# Hides the base item's meshes and lays a copy of the shell in their place. Children 0-3 stay
# where the game looks for them (pickup indicator, interaction branch, collider).
static func _box_look(node: Node, shell: Node3D) -> void:
	if node is MeshInstance3D:
		node.mesh = null
	for c in node.get_children():
		if c is MeshInstance3D:
			c.visible = false
	var s: Node3D = shell.duplicate(0)   # nodes and their properties only (no scripts, no signals)
	s.rotation_degrees = Vector3(0, 0, 90)
	s.scale = Vector3.ONE * BOX_SCALE
	s.position = Vector3(0, BOX_LIFT, 0)
	node.add_child(s)


# "" if the briefcase item can be used now, else the string key of the reason.
func _box_check() -> String:
	if not _cheats_allowed():
		return "v_no_protect"
	if _spawner == null or not is_instance_valid(_spawner):
		return "v_in_game"
	var seq: Array = _spawner.sequenceArray
	if seq.size() < 2 or (_chamber_flipped and not _is_known(0)):
		return "v_not_now"
	return ""


# Every frame: the game's "invalid" cursor on your briefcase items while they can't be used, and
# their hover text in the current language.
func _update_box_items() -> void:
	if _box_items.is_empty():
		return
	var bad := _box_check() != ""
	var title := _t("md_back")
	var desc := _t("box_desc")
	for i in range(_box_items.size() - 1, -1, -1):
		var n = _box_items[i]
		if n == null or not is_instance_valid(n) or n.is_queued_for_deletion():
			_box_items.remove_at(i)
			continue
		var ind = n.get_child(0)
		var branch = n.get_child(1)
		if branch.interactionInvalid != bad or ind.interactionInvalid != bad:
			branch.interactionInvalid = bad
			ind.interactionInvalid = bad
		if ind.itemName != title or ind.itemDescription != desc:
			ind.itemName = title
			ind.itemDescription = desc


# The game frees an item you pick up once it is in your hand (ItemInteraction.PickupItemFromTable).
# Items it moves to clear the table are not freed there, and items it frees at the end of a load
# were not picked up.
func _on_box_item_exit(node: Node, inter) -> void:
	_box_items.erase(node)
	if not node.is_queued_for_deletion() or inter == null or not is_instance_valid(inter) or inter.temp_itemParent != node:
		return
	_use_box_item(inter)


func _use_box_item(inter) -> void:
	var why := _box_check()
	if why == "":
		_turn_shells()
		_log("mod: shell sent to the back with the briefcase item, %d shells" % _spawner.sequenceArray.size())
		if _loader != null and is_instance_valid(_loader):
			var sp = _loader.speaker_loadShell
			if sp != null and is_instance_valid(sp) and sp.is_inside_tree():
				sp.play()
		_show_toast(_t("back_done"))
	else:
		_log("briefcase item: used, but nothing happened (%s)" % STRINGS["EN"][why].to_lower())
		_show_toast(_t(why))
	await get_tree().create_timer(BOX_USE_TIME, false).timeout
	if is_instance_valid(inter):
		inter.EnablePermissions()


func _flash(id: String, text: String, col: Color) -> void:
	_flash_id = id
	_flash_text = text
	_flash_col = col
	_flash_until = Time.get_ticks_msec() + 2500
	_refresh_menu()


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
	# Shown for the whole game, also between loads ("0 LIVE 0 BLANK"), so it doesn't pop up
	# and vanish all the time.
	var show_counts: bool = _spawner != null and (_memory_aid or show_order)

	if show_counts:
		var live: int = seq.count("live")
		var blank: int = seq.size() - live
		var flip_unknown := _chamber_flipped and not show_order and not _is_known(0)
		if flip_unknown:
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
		# One shell per shell left. Without cheat mode only the ones the game showed you
		# (phone, magnifier) have their color, the rest is a gray outline.
		for i in seq.size():
			_hud_row.add_child(_make_shell(seq[i] == "live", i == 0, show_order or _is_known(i)))
		if hint:
			lines.append(_t("hud_yellow"))
			if not show_order:
				lines.append(_t("hud_gray"))
		if show_order:
			var s := str(seq)
			if s != _last_seq_log:
				_last_seq_log = s
				_log("order: " + s)
		elif flip_unknown:
			lines.append(_t("hud_flipped"))

	# DEALER KNOWS ALL: alone a hardcore game, with the shell order a duel on equal terms.
	if _duel and allowed:
		_hud_head.add_child(_make_label(_t("hud_duel") if show_order else _t("hud_hardcore"), COL_DUEL))
	# Other cheats and mods: one tag each (the shell order and DEALER KNOWS ALL show themselves).
	if allowed and _cm_count(false) > (1 if _cheat else 0):
		_hud_head.add_child(_make_label(_t("hud_cheat"), COL_DUEL))
	if allowed and _cm_count(true) > (1 if _duel else 0):
		_hud_head.add_child(_make_label(_t("hud_mod"), COL_DUEL))
	if _cm_count(false) + _cm_count(true) > 0 and not allowed:
		lines.append(_t("hud_no_protect"))
	# The custom item: like an item on the table, it shows how many are left in this load.
	if allowed and _cm_on("md_back") and _spawner != null:
		lines.append(_t("hud_back") % _back_left())
	if hint:
		lines.append(_t("hud_hint"))

	_hud_head.visible = _hud_head.get_child_count() > 0
	_hud_row.visible = show_counts
	_hud_info.text = "\n".join(lines)
	_hud_info.visible = not lines.is_empty()
	var open := _board_open()
	_hud_board.text = _t("board_yes") if open else _t("board_no")
	_hud_board.add_theme_color_override("font_color", COL_OK if open else COL_BAD)
	_hud.visible = true
	_hud.reset_size()
	_place_overlays()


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


# Small pixel-style shell: hull, brass base, and below it the "chambered" marker. A shell you
# haven't seen is a gray outline and doesn't use is_live at all.
func _make_shell(is_live: bool, in_chamber: bool, seen: bool) -> Control:
	var box := _vbox(0)
	if seen:
		box.add_child(_make_rect(Vector2(7, 10), _shell_col(is_live)))
		box.add_child(_make_rect(Vector2(7, 3), COL_BRASS))
	else:
		var hull := Panel.new()
		hull.mouse_filter = Control.MOUSE_FILTER_IGNORE
		hull.custom_minimum_size = Vector2(7, 10)
		hull.add_theme_stylebox_override("panel", _style_unknown)
		box.add_child(hull)
		box.add_child(_make_rect(Vector2(7, 3), COL_UNKNOWN_BASE))
	box.add_child(_make_rect(Vector2(7, 1), Color(0, 0, 0, 0)))
	box.add_child(_make_rect(Vector2(7, 2), COL_MARK if in_chamber else Color(0, 0, 0, 0)))
	return box


func _show_toast(text: String) -> void:
	_toast_label.text = text
	_toast.reset_size()
	var vp := get_viewport().get_visible_rect().size
	# Below the shell display or FPS display if one of them sits at the top center.
	var y := EDGE
	if _gfx["gfx_hud_pos"] == "top_center" and _hud.visible:
		y = maxf(y, _hud.position.y + _hud.size.y * _hud.scale.y + 4.0)
	if _gfx["gfx_fps"] == "top_center" and _fps_box.visible:
		y = maxf(y, _fps_box.position.y + _fps_box.size.y + 4.0)
	_toast.position = Vector2(floorf((vp.x - _toast.size.x) / 2.0), y)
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
	_hold_game_exit(true)
	_wanted_mouse_mode = Input.mouse_mode
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	_dbg("ui", "menu opened")
	if _intro_seen:
		_show_menu_page()
	else:
		_show_intro()


func _close_menu() -> void:
	_menu_open = false
	_confirm_id = ""
	_menu_root.visible = false
	_pause_scene_input(false)
	_hold_game_exit(false)
	Input.mouse_mode = _wanted_mouse_mode
	_last_state = ""
	_dbg("ui", "menu closed")


# Esc in the open menu: from a page (cheats, mods, graphics) back to the main page, from the main
# page or the intro out of the menu.
func _on_back_key() -> void:
	for page in _pages:
		if _pages[page]["panel"].visible:
			_dbg("ui", "back key: " + page + " -> main page")
			_show_menu_page()
			return
	_close_menu()


func _is_back_event(event: InputEvent) -> bool:
	if event is InputEventKey:
		if not event.pressed or event.echo:
			return false
		if event.keycode == KEY_ESCAPE or event.physical_keycode == KEY_ESCAPE:
			return true
	elif not (event is InputEventJoypadButton and event.pressed):
		return false
	for action in BACK_ACTIONS:
		if InputMap.has_action(action) and event.is_action_pressed(action):
			return true
	return false


func _back_key_down() -> bool:
	if Input.is_key_pressed(KEY_ESCAPE) or Input.is_physical_key_pressed(KEY_ESCAPE):
		return true
	for action in BACK_ACTIONS:
		if InputMap.has_action(action) and Input.is_action_pressed(action):
			return true
	return false


# The game asks for its "exit game" key (Esc) every frame, past the menu: a tap shows HOLD TO EXIT,
# two seconds go back to the main menu. So its exit managers are paused while the menu is open, and
# given back only once the key is up again (the press that closed the menu must not count as a hold).
func _hold_game_exit(hold: bool) -> void:
	if hold:
		_exit_release_wait = false
		if not _exit_held.is_empty():
			return   # still paused from the last time (the key was not released yet)
		var scene: Node = _scene if _scene != null and is_instance_valid(_scene) else get_tree().current_scene
		if scene == null:
			return
		var nodes: Array = scene.find_children("*", "", true, false)
		nodes.append(scene)
		for n in nodes:
			if n.has_method("ExitGame") and "exitAllowed" in n:
				_exit_held.append([n, n.exitAllowed])
				n.exitAllowed = false
				if "total" in n:
					n.total = 0
		return
	if _back_key_down():
		_exit_release_wait = true
		return
	_exit_release_wait = false
	for e in _exit_held:
		if is_instance_valid(e[0]):
			e[0].exitAllowed = e[1]
	_exit_held.clear()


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
	for e in _exit_held:
		if is_instance_valid(e[0]) and e[0].exitAllowed:
			e[1] = true   # its start timer (0.5 s after the scene loads) ran out meanwhile
			e[0].exitAllowed = false
	if _intro_box.visible:
		_intro_t += delta
		_update_intro()
		return
	if _confirm_id != "" and now > _confirm_until:
		_confirm_id = ""
		_refresh_menu()
	if _flash_id != "" and now > _flash_until:
		_flash_id = ""
		_refresh_menu()


func _hide_pages() -> void:
	for page in _pages:
		_pages[page]["panel"].visible = false


func _show_intro() -> void:
	_intro_box.visible = true
	_menu_panel.visible = false
	_hide_pages()
	_menu_root.color = Color(0, 0, 0, BACKDROP_MENU)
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
	_hide_pages()
	_menu_panel.visible = true
	_menu_root.color = Color(0, 0, 0, BACKDROP_MENU)
	_confirm_id = ""
	_reset_hover()
	_refresh_menu()


# A page with tabs: "graphics", "cheats" or "mods".
func _show_page(page: String) -> void:
	_intro_box.visible = false
	_menu_panel.visible = false
	_hide_pages()
	_pages[page]["panel"].visible = true
	# Lighter behind the graphics page, so its changes can be seen.
	_menu_root.color = Color(0, 0, 0, BACKDROP_GFX if page == "graphics" else BACKDROP_MENU)
	_confirm_id = ""
	_fit_pages(page)
	_show_tab(page)
	_refresh_menu()
	if page == "graphics":
		_update_perf()


func _show_gfx_page() -> void:
	_show_page("graphics")


func _show_tab(page: String) -> void:
	var p: Dictionary = _pages[page]
	var tabs: Array = p["tabs"]
	for i in tabs.size():
		p["pages"][i].visible = i == p["tab"]
		var title: Label = _options[tabs[i][0]]["title"]
		title.add_theme_color_override("font_color", COL_MARK if i == p["tab"] else COL_DIM)
	_reset_hover()


# All tabs of a page get the size of the biggest one, so the page does not jump when switching.
# Run on every opening: the size depends on the language.
func _fit_pages(page: String) -> void:
	var s := Vector2.ZERO
	for p in _pages[page]["pages"]:
		p.custom_minimum_size = Vector2.ZERO
		var m: Vector2 = p.get_combined_minimum_size()
		s = Vector2(maxf(s.x, m.x), maxf(s.y, m.y))
	for p in _pages[page]["pages"]:
		p.custom_minimum_size = s


func _row_style(id: String, hovered: bool) -> StyleBoxFlat:
	if _tab_of.has(id):
		var p: Dictionary = _pages[_tab_of[id]]
		if p["tabs"][p["tab"]][0] == id:
			return _style_tab_on
	return _style_row_hover if hovered else _style_row


# A row hidden under the mouse gets no mouse_exited, so clear all hover marks on a page switch.
func _reset_hover() -> void:
	for id in _options:
		var row: PanelContainer = _options[id]["row"]
		row.add_theme_stylebox_override("panel", _row_style(id, false))


func _on_option_input(event: InputEvent, id: String) -> void:
	if not (event is InputEventMouseButton and event.pressed):
		return
	var dir := 1 if event.button_index == MOUSE_BUTTON_LEFT else -1
	if GFX_CHOICES.has(id) and event.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
		_step_gfx(id, dir)
	elif CM_CHOICES.has(id) and event.button_index in [MOUSE_BUTTON_LEFT, MOUSE_BUTTON_RIGHT]:
		_step_cm(id, dir)
	elif event.button_index == MOUSE_BUTTON_LEFT:
		_toggle_option(id)


func _on_option_hover(id: String, hovered: bool) -> void:
	var row: PanelContainer = _options[id]["row"]
	row.add_theme_stylebox_override("panel", _row_style(id, hovered))


func _option_value(id: String) -> bool:
	match id:
		"memory_aid": return _memory_aid
		"size": return _size == 2
		"debug_log": return _debug_log
	return false


func _toggle_option(id: String) -> void:
	if _tab_of.has(id):
		var p: Dictionary = _pages[_tab_of[id]]
		for i in p["tabs"].size():
			if p["tabs"][i][0] == id:
				p["tab"] = i
		_confirm_id = ""
		_show_tab(_tab_of[id])
		_refresh_menu()
		return
	if id.begins_with("back_"):
		_show_menu_page()
		return
	if id in CM_ACTIONS:
		_use_action(id)
		return
	match id:
		"close":
			_close_menu()
			return
		"graphics", "cheats", "mods":
			_show_page(id)
			return
		"gfx_reset":
			_reset_graphics()
			return
		"ch_reset", "md_reset":
			_reset_cm(id == "md_reset")
			return
		"memory_aid":
			_memory_aid = not _memory_aid
		"size":
			_size = 2 if _size == 1 else 1
			_hud.scale = Vector2(_size, _size)
		"debug_log":
			_debug_log = not _debug_log
			if _debug_log:
				_open_log("turned on in the menu")
	_confirm_id = ""
	_save_settings()
	_log("%s: %s" % [id, "on" if _option_value(id) else "off"])
	if id == "debug_log" and not _debug_log:
		_close_log("turned off in the menu")
	_refresh_menu()
	_last_state = ""


func _refresh_menu() -> void:
	if _options.is_empty():
		return
	_set_option("memory_aid", _memory_aid, _t("eff_open"), COL_OK)
	_set_option("size", _size == 2, "", COL_DIM)
	_set_option("debug_log", _debug_log, _log_size_text(), COL_DIM)
	for link in ["cheats", "mods"]:
		var n := _cm_count(link == "mods")
		_set_option(link, false, (_t("n_on") % n if n > 0 else _t("v_off")) + "  >", COL_BAD if n > 0 else COL_DIM)
	var custom := not _gfx_is_default()
	_set_option("graphics", false, (_t("v_custom") if custom else _t("v_original")) + "  >", COL_MARK if custom else COL_DIM)
	var st := _board_status()
	_menu_status.text = st[0]
	_menu_status.add_theme_color_override("font_color", st[1])
	for id in GFX_CHOICES:
		var o: Dictionary = _options[id]
		var changed: bool = _gfx[id] != _gfx_default(id)
		var val: Label = o["value"]
		val.text = _gfx_label(id, _gfx[id])
		val.add_theme_color_override("font_color", COL_MARK if changed else COL_TEXT)
		var title: Label = o["title"]
		title.add_theme_color_override("font_color", Color.WHITE if changed else COL_TEXT)
	# Cheats and mods: a changed value in red (it blocks leaderboard and achievements).
	for id in CM_CHOICES:
		var o: Dictionary = _options[id]
		var changed := _cm_on(id)
		var val: Label = o["value"]
		if _confirm_id == id:
			val.text = _t("eff_confirm")
			val.add_theme_color_override("font_color", COL_MARK)
		else:
			val.text = _cm_label(id, _cm[id])
			# Yellow: set by SHELL ORDER / DEALER KNOWS ALL, not by this row.
			var auto := not changed and _knowledge_row(id)
			val.add_theme_color_override("font_color", COL_BAD if changed else (COL_MARK if auto else COL_TEXT))
		var title: Label = o["title"]
		title.add_theme_color_override("font_color", Color.WHITE if changed else COL_TEXT)
	for id in CM_ACTIONS:
		var val: Label = _options[id]["value"]
		if _confirm_id == id:
			val.text = _t("eff_confirm")
			val.add_theme_color_override("font_color", COL_MARK)
		elif _flash_id == id:
			val.text = _flash_text
			val.add_theme_color_override("font_color", _flash_col)
		elif id == "md_back_use" and not _cm_on("md_back"):
			val.text = _t("v_off")
			val.add_theme_color_override("font_color", COL_DIM)
		else:
			val.text = "[ " + _t("v_use") + " ]"
			val.add_theme_color_override("font_color", COL_MARK)
	# A star on every tab with changed settings.
	for page in _pages:
		for t in _pages[page]["tabs"]:
			var star: Label = _options[t[0]]["star"]
			star.visible = false
			for id in t[1]:
				if (GFX_CHOICES.has(id) and _gfx[id] != _gfx_default(id)) or (CM_CHOICES.has(id) and _cm_on(id)):
					star.visible = true
	_gfx_status.text = _perf_text()
	for page in ["cheats", "mods"]:
		var status: Label = _pages[page]["status"]
		status.text = st[0]
		if page == "mods" and _pool_small and _in_game:
			status.text += "\n" + _t("pool_small")
		status.add_theme_color_override("font_color", st[1])


func _set_option(id: String, on: bool, effect: String, col: Color) -> void:
	var o: Dictionary = _options[id]
	var box: Panel = o["box"]
	if box != null:
		box.add_theme_stylebox_override("panel", _style_box_on if on else _style_box_off)
	var title: Label = o["title"]
	title.add_theme_color_override("font_color", Color.WHITE if on else COL_TEXT)
	var eff: Label = o["effect"]
	eff.text = effect
	eff.add_theme_color_override("font_color", col)


func _board_status() -> Array:
	if _in_game:
		if _run_tainted:
			if not _cheats_allowed():
				return [_t("this_void"), COL_MARK]
			return [_t("this_no") % _t(_taint_reason), COL_BAD]
		return [_t("this_ok"), COL_OK]
	if _cm_count(false) > 0:
		return [_t("next_no") % _t("on_cheat"), COL_BAD]
	if _cm_count(true) > 0:
		return [_t("next_no") % _t("on_mod"), COL_BAD]
	return [_t("next_ok"), COL_OK]


func _cm_label(id: String, v: String) -> String:
	if id == "ch_item":
		if v == "random":
			return _t("v_random")
		var name := _item_name(v)
		# An item the pool settings leave out can't be drawn (unless they are not used: pool too
		# small); in a game also one the pool of this game mode leaves out. The custom item only
		# comes out of the briefcase while IN THE BRIEFCASE is on.
		var out := _pool_mode(v) == "off" and not (_pool_small and _in_game)
		if v == BOX_ITEM:
			out = not _cm_on("md_back_box")
		elif not out and _rm_ok() and _round_manager.itemManager != null and is_instance_valid(_round_manager.itemManager):
			var res = _amount_of(_round_manager.itemManager.amounts, v)
			out = res != null and res.amount_active <= 0
		if out:
			name += " (" + _t("v_not_in_pool") + ")"
		return name
	# ORIGINAL of magnifier and phone while a side knows every shell: who still draws them.
	if v == "original" and _knowledge_row(id):
		if _cheat and _duel:
			return _t("v_off")
		return _t("v_dealer_only") if _cheat else _t("v_you_only")
	match v:
		"original": return _t("v_original")
		"on": return _t("v_on")
		"off": return _t("v_off")
	return v


# Cheats and mods: left click = next value, right click = previous one.
func _step_cm(id: String, dir: int) -> void:
	var list: Array = CM_CHOICES[id]
	var next: String = list[(list.find(_cm[id]) + dir + list.size()) % list.size()]
	# In the middle of a clean run: the first cheat or mod only after a second click.
	if next != _cm_default(id) and not _cm_on(id) and _in_game and not _run_tainted and _confirm_id != id:
		_confirm_id = id
		_confirm_until = Time.get_ticks_msec() + CONFIRM_MS
		_refresh_menu()
		return
	_confirm_id = ""
	_cm[id] = next
	_sync_cm()
	if id == "duel" and not _duel:
		_forget_dealer_knowledge()
	_save_settings()
	_update_taint()
	_last_state = ""
	_refresh_menu()
	_log("%s: %s" % [id, next])


func _reset_cm(mods: bool) -> void:
	var was_duel := _duel
	for id in CM_CHOICES:
		if (id in MOD_IDS) == mods:
			_cm[id] = _cm_default(id)
	_sync_cm()
	if was_duel and not _duel:
		_forget_dealer_knowledge()
	_confirm_id = ""
	_save_settings()
	_last_state = ""
	_refresh_menu()
	_log(("mods" if mods else "cheats") + ": all back to the game's own")


# ---------------------------------------------------------------- Graphics
#
# Everything here only changes how the game is drawn on your own screen. The game renders at
# 960x540 and stretches that picture to the window. For any other 3D resolution the window
# draws 2D content scaled ("canvas items") and 3D at window size times scaling_3d_scale.

func _init_graphics() -> void:
	var root := get_tree().root
	_orig_scale_mode = root.content_scale_mode
	_orig_3d_scale = root.scaling_3d_scale
	_orig_bias = root.texture_mipmap_bias
	_orig_aniso = int(ProjectSettings.get_setting(ANISO_KEY, 2))
	_orig_shadow_size = root.positional_shadow_atlas_size
	# A shadow map above this limit cannot be created (tested: 32768 on a card with 16384 breaks
	# all shadows), so bigger values are clamped to it.
	var rd := RenderingServer.get_rendering_device()
	if rd != null:
		_gpu_max_tex = rd.limit_get(RenderingDevice.LIMIT_MAX_TEXTURE_SIZE_2D)
	_orig_dir_shadow_size = int(ProjectSettings.get_setting("rendering/lights_and_shadows/directional_shadow/size", 4096))
	_orig_dir_shadow_16 = bool(ProjectSettings.get_setting("rendering/lights_and_shadows/directional_shadow/16_bits", true))
	_orig_soft_pos = int(ProjectSettings.get_setting("rendering/lights_and_shadows/positional_shadow/soft_shadow_filter_quality", 2))
	_orig_soft_dir = int(ProjectSettings.get_setting("rendering/lights_and_shadows/directional_shadow/soft_shadow_filter_quality", 2))
	_orig_deband = root.use_debanding
	_orig_vsync = DisplayServer.window_get_vsync_mode()
	_orig_max_fps = Engine.max_fps
	_base_size = Vector2(ProjectSettings.get_setting("display/window/size/viewport_width", 960),
		ProjectSettings.get_setting("display/window/size/viewport_height", 540))
	root.size_changed.connect(_on_window_resized)
	get_tree().node_added.connect(_on_node_added)
	if not _gfx_is_default():
		_apply_graphics()


func _gfx_default(id: String) -> String:
	return GFX_DEFAULTS.get(id, GFX_CHOICES[id][0])


func _gfx_defaults() -> void:
	for id in GFX_CHOICES:
		_gfx[id] = _gfx_default(id)


func _gfx_is_default() -> bool:
	for id in GFX_CHOICES:
		if _gfx[id] != _gfx_default(id):
			return false
	return true


func _gfx_summary() -> String:
	var parts := PackedStringArray()
	for id in GFX_CHOICES:
		parts.append("%s=%s" % [id.trim_prefix("gfx_"), _gfx[id]])
	return " ".join(parts)


func _gfx_label(id: String, v: String) -> String:
	match v:
		"original": return _t("v_original")
		"native": return _t("v_native")
		"on": return _t("v_on")
		"off": return _t("v_off")
		"bilinear": return _t("v_bilinear")
		"trilinear": return _t("v_trilinear")
		"fsr": return "FSR 1.0"
		"2x": return "2X"
		"4x", "8x", "16x": return v.to_upper() + " (" + _t("v_beta") + ")"
		"hard", "very_low", "low", "medium", "high", "ultra", "adaptive", "fast", "top_left", "top_center", \
				"top_right", "bottom_left", "bottom_center", "bottom_right": return _t("v_" + v)
	match id:
		"gfx_ss", "gfx_bright", "gfx_sharpen": return v + "%"
		"gfx_msaa": return v + "X"
		"gfx_shadow_res": return v + " PX" + (" (" + _t("v_max") + ")" if int(v) > _gpu_max_tex else "")
		"gfx_fpslimit": return v + " FPS"
	if RES_HEIGHTS.has(v):
		return v.to_upper() + (" (" + RES_NAMES[v] + ")" if RES_NAMES.has(v) else "")
	if v.begins_with("aniso"):
		return _t("v_aniso") % int(v.trim_prefix("aniso"))
	return v.to_upper()


func _step_gfx(id: String, dir: int) -> void:
	var list: Array = GFX_CHOICES[id]
	_gfx[id] = list[(list.find(_gfx[id]) + dir + list.size()) % list.size()]
	_apply_graphics()
	_save_settings()
	_refresh_menu()
	_log("graphics %s: %s" % [id.trim_prefix("gfx_"), _gfx[id]])


func _reset_graphics() -> void:
	_gfx_defaults()
	_apply_graphics()
	_save_settings()
	_refresh_menu()
	_log("graphics: back to the game's original")


func _apply_graphics() -> void:
	var root := get_tree().root
	if _gfx["gfx_res"] == "original":
		root.content_scale_mode = _orig_scale_mode
	else:
		root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
	_apply_scale()
	_apply_aniso()
	if _gfx["gfx_filter"] != "original":
		_filters_used = true
	if _filters_used:
		for n in root.find_children("*", "GeometryInstance3D", true, false):
			_filter_node(n)
	if _gfx["gfx_retro"] != "on":
		_retro_used = true
	if _retro_used:
		for n in root.find_children("*", "ColorRect", true, false):
			_retro_node(n)
	_apply_shadows()
	_apply_env()
	_apply_sharpen()
	_apply_display()
	_fps_box.visible = _gfx["gfx_fps"] != "off"
	_fps_next = 0
	_apply_hud_align()
	_place_overlays()


# Size of the picture on screen without black bars, when 3D is drawn at window resolution.
func _screen_area() -> Vector2:
	var s := Vector2(get_tree().root.size)
	return _base_size * minf(s.x / _base_size.x, s.y / _base_size.y)


# 3D render scale the settings ask for, before the engine's limit: the resolution as a
# multiple of the picture, times supersampling. With "original" the picture is the game's
# 960x540 viewport, so supersampling there smooths edges and keeps the pixel look.
func _wanted_scale() -> float:
	var ss: float = SS_FACTORS.get(_gfx["gfx_ss"], 1.0)
	if _gfx["gfx_res"] == "original":
		return _orig_3d_scale * ss
	var h := _screen_area().y
	var target: float = RES_HEIGHTS.get(_gfx["gfx_res"], 0.0)
	if target > 0.0 and h > 0.0:
		return target / h * ss
	return ss


# Highest 3D scale for the current window: the engine's 2x, or with the beta more. The beta
# only works with a resolution other than "original" (there, 200% supersampling is the most).
func _max_scale() -> float:
	var lim: float = LIMIT_SCALES.get(_gfx["gfx_limit"], MAX_3D_SCALE)
	if lim <= MAX_3D_SCALE or _gfx["gfx_res"] == "original":
		return MAX_3D_SCALE
	return _beta_limit(_screen_area(), lim)


# Highest beta scale for a picture size: the chosen limit, as long as the 3D picture stays
# within the engine's 16384 pixels per side.
func _beta_limit(a: Vector2, lim: float) -> float:
	var side := maxf(a.x, a.y)
	if side <= 0.0:
		return MAX_3D_SCALE
	return clampf(MAX_RENDER_SIZE / side, MAX_3D_SCALE, lim)


# Size of the beta SubViewport as a multiple of the picture: 2, 4 or 8, the smallest that
# keeps its own 3D scale within the engine's 2x.
func _beta_factor(total: float) -> int:
	var k := 2
	while k < 8 and total / k > MAX_3D_SCALE + 0.001:
		k *= 2
	return k


func _total_scale() -> float:
	return clampf(_wanted_scale(), 0.25, _max_scale())


func _res_scale() -> float:
	return minf(_total_scale(), MAX_3D_SCALE)


func _scale_capped() -> bool:
	return _wanted_scale() > _max_scale() + 0.001


func _beta_needed() -> bool:
	return _total_scale() > MAX_3D_SCALE + 0.001


func _render_size() -> Vector2i:
	if _beta_vp != null:
		return Vector2i((Vector2(_beta_vp.size) * _beta_vp.scaling_3d_scale).round())
	var root := get_tree().root
	var area := _base_size if root.content_scale_mode == Window.CONTENT_SCALE_MODE_VIEWPORT else _screen_area()
	return Vector2i((area * root.scaling_3d_scale).round())


func _on_window_resized() -> void:
	_apply_scale()
	_place_overlays.call_deferred()
	var w := get_window()
	_dbg("ui", "window %dx%d, %s" % [w.size.x, w.size.y, _window_mode_name(w.mode)])


# MSAA, FXAA, TAA, the upscaler, debanding and the shadow atlas of a viewport that draws the 3D
# scene (the window, or the beta's SubViewport).
func _apply_3d_settings(vp: Viewport) -> void:
	vp.scaling_3d_mode = Viewport.SCALING_3D_MODE_FSR if _gfx["gfx_upscale"] == "fsr" else Viewport.SCALING_3D_MODE_BILINEAR
	vp.msaa_3d = MSAA_LEVELS[_gfx["gfx_msaa"]]
	vp.screen_space_aa = Viewport.SCREEN_SPACE_AA_FXAA if _gfx["gfx_fxaa"] == "on" else Viewport.SCREEN_SPACE_AA_DISABLED
	vp.use_taa = _gfx["gfx_taa"] == "on"
	vp.use_debanding = true if _gfx["gfx_deband"] == "on" else _orig_deband
	vp.positional_shadow_atlas_size = _shadow_size()


# Positional shadows (the game's lamps) use the shadow atlas of each viewport, so their size is
# set in _apply_3d_settings. 0 = the game's own size.
func _shadow_size() -> int:
	var v: String = _gfx["gfx_shadow_res"]
	return _orig_shadow_size if v == _gfx_default("gfx_shadow_res") else mini(int(v), _gpu_max_tex)


# Shadow filter and directional shadows (only multiplayer has a sun and moon) are global.
func _apply_shadows() -> void:
	var res: String = _gfx["gfx_shadow_res"]
	var filt: String = _gfx["gfx_shadow_filter"]
	var key := res + "|" + filt
	if key == _shadows_done:
		return
	_shadows_done = key
	var orig_res := res == _gfx_default("gfx_shadow_res")
	RenderingServer.directional_shadow_atlas_set_size(_orig_dir_shadow_size if orig_res else mini(int(res), _gpu_max_tex),
		_orig_dir_shadow_16)
	var orig_filt := filt == _gfx_default("gfx_shadow_filter")
	RenderingServer.positional_soft_shadow_filter_set_quality(_orig_soft_pos if orig_filt else SHADOW_FILTERS[filt])
	RenderingServer.directional_soft_shadow_filter_set_quality(_orig_soft_dir if orig_filt else SHADOW_FILTERS[filt])


# Brightness and bloom change the scene's own environment (exposure before the tone mapping,
# so menus and texts keep their brightness). The game animates the environment's brightness
# adjustment for its effects - that one stays untouched. The original values are kept in the
# environment itself, so "original" can restore them, also after a scene change.
func _world_env() -> Environment:
	var w := get_tree().root.find_world_3d()
	return w.environment if w != null else null


func _apply_env() -> void:
	var env := _world_env()
	_env_done = env
	if env == null:
		return
	var custom: bool = _gfx["gfx_bright"] != _gfx_default("gfx_bright") or _gfx["gfx_bloom"] != "off"
	if not env.has_meta(META_ENV):
		if not custom:
			return
		env.set_meta(META_ENV, {"tonemap_exposure": env.tonemap_exposure, "glow_enabled": env.glow_enabled,
			"glow_intensity": env.glow_intensity, "glow_bloom": env.glow_bloom})
	var o: Dictionary = env.get_meta(META_ENV)
	env.tonemap_exposure = o["tonemap_exposure"] * int(_gfx["gfx_bright"]) / 100.0
	if BLOOM_LEVELS.has(_gfx["gfx_bloom"]):
		env.glow_enabled = true
		env.glow_intensity = BLOOM_LEVELS[_gfx["gfx_bloom"]][0]
		env.glow_bloom = BLOOM_LEVELS[_gfx["gfx_bloom"]][1]
	else:
		env.glow_enabled = o["glow_enabled"]
		env.glow_intensity = o["glow_intensity"]
		env.glow_bloom = o["glow_bloom"]
	if not custom:
		env.remove_meta(META_ENV)


# Sharpening of the finished picture (contrast-adaptive, after AMD's CAS idea): each pixel is
# pushed away from its four neighbors, less where the contrast is already high. It lies just
# above the 3D picture (and the beta picture), below the game's own screen effects and texts.
const SHARPEN_SHADER := """
shader_type canvas_item;

uniform sampler2D screen_tex : hint_screen_texture, filter_nearest;
uniform float sharpness = 0.5;

void fragment() {
	vec2 px = SCREEN_PIXEL_SIZE;
	vec3 n = texture(screen_tex, SCREEN_UV + vec2(0.0, -px.y)).rgb;
	vec3 w = texture(screen_tex, SCREEN_UV + vec2(-px.x, 0.0)).rgb;
	vec3 c = texture(screen_tex, SCREEN_UV).rgb;
	vec3 e = texture(screen_tex, SCREEN_UV + vec2(px.x, 0.0)).rgb;
	vec3 s = texture(screen_tex, SCREEN_UV + vec2(0.0, px.y)).rgb;
	vec3 lo = min(min(min(n, w), min(c, e)), s);
	vec3 hi = max(max(max(n, w), max(c, e)), s);
	vec3 amp = sqrt(clamp(min(lo, 1.0 - hi) / max(hi, vec3(0.0001)), 0.0, 1.0));
	vec3 k = amp * (-1.0 / mix(8.0, 5.0, sharpness));
	COLOR = vec4(clamp((n + w + e + s) * k + c, 0.0, 1.0) / (1.0 + 4.0 * k), 1.0);
}
"""


func _apply_sharpen() -> void:
	var on: bool = _gfx["gfx_sharpen"] != "off"
	if on and _sharpen_layer == null:
		_sharpen_layer = CanvasLayer.new()
		_sharpen_layer.name = "SharpenFilter"
		_sharpen_layer.layer = -127
		var copy := BackBufferCopy.new()
		copy.copy_mode = BackBufferCopy.COPY_MODE_VIEWPORT
		_sharpen_layer.add_child(copy)
		var rect := ColorRect.new()
		rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
		rect.set_anchors_preset(Control.PRESET_FULL_RECT)
		_sharpen_mat = ShaderMaterial.new()
		_sharpen_mat.shader = Shader.new()
		_sharpen_mat.shader.code = SHARPEN_SHADER
		rect.material = _sharpen_mat
		_sharpen_layer.add_child(rect)
		add_child(_sharpen_layer)
	if _sharpen_layer != null:
		_sharpen_layer.visible = on
		if on:
			_sharpen_mat.set_shader_parameter("sharpness", int(_gfx["gfx_sharpen"]) / 100.0)


func _apply_display() -> void:
	var vs: int = VSYNC_MODES.get(_gfx["gfx_vsync"], _orig_vsync)
	if DisplayServer.window_get_vsync_mode() != vs:
		DisplayServer.window_set_vsync_mode(vs)
	Engine.max_fps = _orig_max_fps if _gfx["gfx_fpslimit"] == "off" else int(_gfx["gfx_fpslimit"])


func _apply_scale() -> void:
	if _beta_needed():
		_beta_update()
		return
	_beta_stop()
	var root := get_tree().root
	_apply_3d_settings(root)
	root.scaling_3d_scale = _res_scale()


# ---- Beta render limit
#
# Above 2x, the window stops drawing 3D itself (disable_3d). A SubViewport that shares the
# window's 3D world and is 2, 4 or 8 times the size of the picture renders it at up to 2x
# again, so up to 16x per side (the engine stops at 16384 pixels per side). A shader averages
# its pixels back down into the window. Its camera copies the window's camera right before
# every frame is drawn. The picture is shown at the very bottom of the 2D layers, so the
# game's own screen effects (retro filter, overlays) still lie on top of it. Mouse clicks are
# unaffected: the game casts its rays from its own camera into the physics world.
# MSAA and TAA work here too, but multiply the graphics memory (8x MSAA keeps eight samples of
# every pixel). Running out of graphics memory cannot be caught from a script: the game hangs
# (7680x4320 with 8x MSAA did that on an integrated GPU in a test). Hence the hint in the menu,
# and the crash guard (beta_running in the settings) for the next start.

# Shrinks the beta picture into the window: every screen pixel becomes the exact average of the
# k x k beta pixels behind it (k = 2 * half_k). A linear-filtered tap at a pixel corner already
# averages 2x2 pixels, so half_k x half_k taps cover them all.
const BETA_SHADER := """
shader_type canvas_item;

uniform int half_k = 1;

void fragment() {
	vec4 sum = vec4(0.0);
	float start = 1.0 - float(half_k);
	for (int y = 0; y < half_k; y++) {
		for (int x = 0; x < half_k; x++) {
			sum += texture(TEXTURE, UV + (vec2(float(x), float(y)) * 2.0 + start) * TEXTURE_PIXEL_SIZE);
		}
	}
	COLOR = sum / float(half_k * half_k);
}
"""


func _beta_update() -> void:
	var root := get_tree().root
	# The window draws no 3D now: shrink its own 3D buffers before the big ones are made.
	root.msaa_3d = Viewport.MSAA_DISABLED
	root.use_taa = false
	root.scaling_3d_scale = 1.0
	root.positional_shadow_atlas_size = _orig_shadow_size   # a big shadow atlas is only needed once
	if _beta_vp == null:
		_beta_start()
	_apply_3d_settings(_beta_vp)
	# Every change of size or scale makes new buffers. Change first what keeps the size in
	# between smaller, so it never goes past the limit on the way (e.g. a bigger window that
	# needs a lower scale).
	var total := _total_scale()
	var k := _beta_factor(total)
	var new_size := Vector2i((_screen_area() * k).round())
	var new_scale := total / k
	var old_px := float(_beta_vp.size.x) * _beta_vp.size.y
	var old_scale := _beta_vp.scaling_3d_scale
	if float(new_size.x) * new_size.y * old_scale * old_scale <= old_px * new_scale * new_scale:
		_beta_vp.size = new_size
		_beta_vp.scaling_3d_scale = new_scale
	else:
		_beta_vp.scaling_3d_scale = new_scale
		_beta_vp.size = new_size
	_beta_rect.size = root.get_visible_rect().size
	_beta_rect.material.set_shader_parameter("half_k", int(k * 0.5))


func _beta_start() -> void:
	var root := get_tree().root
	_beta_vp = SubViewport.new()
	_beta_vp.name = "BetaRender"
	_beta_vp.world_3d = root.find_world_3d()
	_beta_vp.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	_beta_vp.mesh_lod_threshold = root.mesh_lod_threshold
	_beta_vp.texture_mipmap_bias = root.texture_mipmap_bias
	_beta_vp.fsr_sharpness = root.fsr_sharpness
	# Same shadow atlas layout as the window (a SubViewport starts with a smaller one); its size
	# and debanding come from _apply_3d_settings.
	_beta_vp.positional_shadow_atlas_16_bits = root.positional_shadow_atlas_16_bits
	for q in 4:
		_beta_vp.set_positional_shadow_atlas_quadrant_subdiv(q, root.get_positional_shadow_atlas_quadrant_subdiv(q))
	add_child(_beta_vp)
	_beta_cam = Camera3D.new()
	_beta_vp.add_child(_beta_cam)
	_beta_sync()
	_beta_cam.current = true
	_beta_layer = CanvasLayer.new()
	_beta_layer.name = "BetaPicture"
	_beta_layer.layer = -128
	_beta_rect = TextureRect.new()
	_beta_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_beta_rect.texture = _beta_vp.get_texture()
	_beta_rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_beta_rect.stretch_mode = TextureRect.STRETCH_SCALE
	_beta_rect.texture_filter = CanvasItem.TEXTURE_FILTER_LINEAR   # needed by BETA_SHADER
	var mat := ShaderMaterial.new()
	mat.shader = Shader.new()
	mat.shader.code = BETA_SHADER
	_beta_rect.material = mat
	_beta_layer.add_child(_beta_rect)
	add_child(_beta_layer)
	RenderingServer.frame_pre_draw.connect(_beta_sync)
	root.disable_3d = true
	_beta_running = true
	_save_settings()   # if the game crashes now, the next start switches the beta off
	_log("graphics: beta render on")


func _beta_stop() -> void:
	if _beta_vp == null:
		return
	if RenderingServer.frame_pre_draw.is_connected(_beta_sync):
		RenderingServer.frame_pre_draw.disconnect(_beta_sync)
	# Free the big buffers first, then give the window its own 3D back.
	_beta_layer.free()
	_beta_vp.free()
	_beta_vp = null
	_beta_cam = null
	_beta_layer = null
	_beta_rect = null
	var root := get_tree().root
	root.disable_3d = false
	_apply_3d_settings(root)
	root.scaling_3d_scale = _res_scale()
	_beta_running = false
	_save_settings()
	_log("graphics: beta render off")


# Right before a frame is drawn, after all scripts, animations and tweens have moved the
# camera: copy the window's camera. The transform goes straight to the renderer, otherwise
# it would only arrive one frame late.
func _beta_sync() -> void:
	if _beta_cam == null:
		return
	var root := get_tree().root
	var world := root.find_world_3d()
	if _beta_vp.world_3d != world:
		_beta_vp.world_3d = world
	var cam := root.get_camera_3d()
	if cam == null or cam == _beta_cam:
		return
	_beta_cam.global_transform = cam.global_transform
	RenderingServer.camera_set_transform(_beta_cam.get_camera_rid(), cam.get_camera_transform())
	for p in ["projection", "fov", "size", "frustum_offset", "near", "far", "keep_aspect",
			"h_offset", "v_offset", "cull_mask", "environment", "attributes"]:
		var v = cam.get(p)
		if _beta_cam.get(p) != v:
			_beta_cam.set(p, v)


# The renderer reads the anisotropic level when it creates its texture samplers. A change of
# the mipmap bias makes it create them again (tested in this Godot 4.1 build), so no restart
# is needed. The bias ends up unchanged.
func _apply_aniso() -> void:
	var level: int = ANISO_LEVELS.get(_gfx["gfx_filter"], _orig_aniso)
	if int(ProjectSettings.get_setting(ANISO_KEY, _orig_aniso)) == level:
		return
	ProjectSettings.set_setting(ANISO_KEY, level)
	for vp in [get_tree().root, _beta_vp]:
		if vp != null:
			vp.texture_mipmap_bias = _orig_bias + 0.001
			vp.texture_mipmap_bias = _orig_bias


# New nodes (next scene, items, shells) get the current texture filter and retro setting.
func _on_node_added(n: Node) -> void:
	if _filters_used and n is GeometryInstance3D:
		_filter_node(n)
	elif _retro_used and n is ColorRect:
		_retro_node(n)


func _filter_node(n) -> void:
	_filter_material(n.material_override)
	if n is MeshInstance3D and n.mesh != null:
		for i in n.mesh.get_surface_count():
			_filter_material(n.get_surface_override_material(i))
			_filter_material(n.mesh.surface_get_material(i))


# The original filter is kept in the material itself, so "original" can restore it later.
func _filter_material(m) -> void:
	if not m is BaseMaterial3D:
		return
	var mode: String = _gfx["gfx_filter"]
	if mode == "original":
		if m.has_meta(META_FILTER):
			m.texture_filter = m.get_meta(META_FILTER)
			m.remove_meta(META_FILTER)
		return
	if not m.has_meta(META_FILTER):
		m.set_meta(META_FILTER, m.texture_filter)
	var want := BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS_ANISOTROPIC
	if mode == "bilinear":
		want = BaseMaterial3D.TEXTURE_FILTER_LINEAR
	elif mode == "trilinear":
		want = BaseMaterial3D.TEXTURE_FILTER_LINEAR_WITH_MIPMAPS
	if m.texture_filter != want:
		m.texture_filter = want


# The retro filter is a full-screen ColorRect with a screen shader. "Off" hides it, "on"
# brings back the visibility the game gave it.
func _retro_node(n) -> void:
	var m = n.material
	if not (m is ShaderMaterial and m.shader != null and m.shader.resource_path in RETRO_SHADERS):
		return
	if _gfx["gfx_retro"] == "on":
		if n.has_meta(META_VISIBLE):
			n.visible = n.get_meta(META_VISIBLE)
			n.remove_meta(META_VISIBLE)
	else:
		if not n.has_meta(META_VISIBLE):
			n.set_meta(META_VISIBLE, n.visible)
		n.visible = false


func _perf_text() -> String:
	var s := _render_size()
	var t := "%d FPS - %dX%d" % [Engine.get_frames_per_second(), s.x, s.y]
	if _beta_vp != null:
		t += " (" + _t("v_beta") + ")"
	if _scale_capped():
		t += " (" + _t("v_max") + ")"
	return t


func _update_perf() -> void:
	var t := _perf_text()
	_gfx_status.text = t
	if _fps_box.visible:
		_fps_label.text = t
		_fps_box.reset_size()
		_place_overlays()


# The shell display and the FPS display go to the corner or edge picked on the graphics page.
# When both share one, the FPS display sits above the shell display: at the top it keeps the
# edge and the shell display moves down, at the bottom it goes on top of the shell display.
func _place_overlays() -> void:
	if _hud == null or _fps_box == null:
		return
	var vp := get_viewport().get_visible_rect().size
	var hud_pos: String = _gfx["gfx_hud_pos"]
	var fps_pos: String = _gfx["gfx_fps"]
	var hud_size := _hud.size * _hud.scale
	var shared := _fps_box.visible and _hud.visible and fps_pos == hud_pos
	var at_top := hud_pos.begins_with("top")
	var hud_shift := _fps_box.size.y + 4.0 if shared and at_top else 0.0
	_hud.position = _overlay_pos(hud_pos, hud_size, vp, hud_shift)
	if _fps_box.visible:
		var fps_shift := hud_size.y + 4.0 if shared and not at_top else 0.0
		_fps_box.position = _overlay_pos(fps_pos, _fps_box.size, vp, fps_shift)


func _overlay_pos(where: String, size: Vector2, vp: Vector2, shift: float) -> Vector2:
	var x := EDGE
	if where.ends_with("_center"):
		x = floorf((vp.x - size.x) / 2.0)
	elif where.ends_with("_right"):
		x = floorf(vp.x - size.x - EDGE)
	var y := EDGE + shift
	if where.begins_with("bottom"):
		y = floorf(vp.y - size.y - EDGE - shift)
	return Vector2(x, y)


# The text inside the shell display lines up with its side of the screen.
func _apply_hud_align() -> void:
	var where: String = _gfx["gfx_hud_pos"]
	var box := BoxContainer.ALIGNMENT_BEGIN
	var text := HORIZONTAL_ALIGNMENT_LEFT
	if where.ends_with("_center"):
		box = BoxContainer.ALIGNMENT_CENTER
		text = HORIZONTAL_ALIGNMENT_CENTER
	elif where.ends_with("_right"):
		box = BoxContainer.ALIGNMENT_END
		text = HORIZONTAL_ALIGNMENT_RIGHT
	_hud_head.alignment = box
	_hud_row.alignment = box
	_hud_info.horizontal_alignment = text
	_hud_board.horizontal_alignment = text


# ---------------------------------------------------------------- Building the UI

func _make_styles() -> void:
	_style_box_on = _flat(COL_MARK, COL_MARK, 1)
	_style_box_off = _flat(Color(0, 0, 0, 0), COL_DIM, 1)
	_style_row = _flat(Color(0, 0, 0, 0), Color(0, 0, 0, 0), 0, 4, 2)
	_style_row_hover = _flat(Color(1, 1, 1, 0.08), Color(0, 0, 0, 0), 0, 4, 2)
	_style_tab_on = _flat(Color(1, 1, 1, 0.1), COL_MARK, 0, 4, 2)
	_style_tab_on.border_width_bottom = 1
	_style_unknown = _flat(Color(0, 0, 0, 0.3), COL_UNKNOWN, 1)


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
	# Room for a full load (8 shells), so the display keeps its size while shells are fired.
	_hud_row.custom_minimum_size = Vector2(8 * 7 + 7 * 2, 16)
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
	_add_option(vb, "size")
	_add_option(vb, "debug_log")
	_add_option(vb, "cheats", false)
	_add_option(vb, "mods", false)
	_add_option(vb, "graphics", false)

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
	_add_button(foot, "close")

	# Pages with tabs. A "*" on a tab marks changed settings in it.
	_pages.clear()
	_tab_of.clear()
	_build_page(center, sb, "cheats", CHEAT_TABS, "ch_reset")
	_build_page(center, sb, "mods", MOD_TABS, "md_reset")
	_build_page(center, sb, "graphics", GFX_TABS, "gfx_reset")
	_gfx_panel = _pages["graphics"]["panel"]
	_gfx_status = _pages["graphics"]["status"]


func _build_page(center: Control, sb: StyleBox, page: String, tabs: Array, reset_id: String) -> void:
	var panel := PanelContainer.new()
	panel.custom_minimum_size = Vector2(470, 0)
	panel.add_theme_stylebox_override("panel", sb)
	panel.visible = false
	center.add_child(panel)
	var v := _vbox(3)   # a little tighter than the main page: up to eight rows per tab in 540
	panel.add_child(v)
	var head := _hbox(6)
	v.add_child(head)
	head.add_child(_tl(page, COL_BRASS, FONT_SIZE * 2))
	head.add_child(_spacer())
	var ver := _make_label("V" + VERSION, COL_DIM)
	ver.size_flags_vertical = Control.SIZE_SHRINK_END
	head.add_child(ver)
	v.add_child(_tl("gfx_hint", COL_DIM))
	var tab_row := _hbox(4)
	v.add_child(tab_row)
	for t in tabs:
		_add_tab(tab_row, t[0])
		_tab_of[t[0]] = page
	v.add_child(_separator())
	var pages: Array = []
	for t in tabs:
		var p := _vbox(3)
		v.add_child(p)
		for id in t[1]:
			if id == "pool_desc":
				p.add_child(_tl(id, COL_DIM))
			else:
				_add_choice(p, id)
		pages.append(p)
	v.add_child(_separator())
	var status := _make_label("", COL_DIM)
	v.add_child(status)
	if page != "graphics":
		v.add_child(_tl("cm_note", COL_DIM))
	var foot := _hbox(6)
	v.add_child(foot)
	var f1 := _tl("f1_close", COL_DIM)
	f1.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	foot.add_child(f1)
	foot.add_child(_spacer())
	_add_button(foot, reset_id, "gfx_reset")
	_add_button(foot, "back_" + page, "back")
	_pages[page] = {"panel": panel, "tabs": tabs, "pages": pages, "tab": 0, "status": status}


# Small panel with FPS and the 3D resolution, e.g. "60 FPS - 1920X1080" (top right unless moved
# on the graphics page).
func _build_fps() -> void:
	_fps_box = PanelContainer.new()
	_fps_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var sb := _flat(Color(0, 0, 0, 0.6), Color(0, 0, 0, 0), 0)
	sb.content_margin_left = 5
	sb.content_margin_right = 5
	sb.content_margin_top = 3
	sb.content_margin_bottom = 4
	_fps_box.add_theme_stylebox_override("panel", sb)
	_fps_label = _make_label("", COL_TEXT)
	_fps_box.add_child(_fps_label)
	_fps_box.visible = false
	add_child(_fps_box)   # added last: stays visible above the menu


# Clickable text like "[ CLOSE ]" (string key = id, unless another key is given).
func _add_button(parent: Control, id: String, key := "") -> void:
	var b := _clickable_row(id)
	b.add_child(_tl(key if key != "" else id, COL_MARK))
	parent.add_child(b)
	_options[id] = {"row": b}


# One menu row: check box, title (string key = id), effect tag on the right, description below.
# Without a box (a link to another page) the title stays in line with the other rows.
func _add_option(parent: Control, id: String, with_box := true) -> void:
	var row := _clickable_row(id)
	parent.add_child(row)
	var hb := _hbox(7)
	row.add_child(hb)

	var box_col := _vbox(0)          # check box at the height of the title line
	var pad := Control.new()
	pad.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pad.custom_minimum_size = Vector2(0, 2)
	box_col.add_child(pad)
	var box: Panel = null
	if with_box:
		box = Panel.new()
		box.mouse_filter = Control.MOUSE_FILTER_IGNORE
		box.custom_minimum_size = Vector2(7, 7)
		box_col.add_child(box)
	else:
		pad.custom_minimum_size = Vector2(7, 2)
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


# A tab of the graphics page: its name and a star that shows changed settings in it.
func _add_tab(parent: Control, id: String) -> void:
	var row := _clickable_row(id)
	parent.add_child(row)
	var hb := _hbox(2)
	row.add_child(hb)
	var t := _tl(id, COL_DIM)
	hb.add_child(t)
	var star := _make_label("*", COL_MARK)
	star.visible = false
	hb.add_child(star)
	_options[id] = {"row": row, "title": t, "star": star}


# One row of a page: title, current value on the right, description below. Left click = next
# value, right click = previous value (a one-click cheat: use it). The rows of the item pool
# carry the item's name in the game's own words and no description.
func _add_choice(parent: Control, id: String) -> void:
	var row := _clickable_row(id)
	parent.add_child(row)
	var vb := _vbox(1)
	row.add_child(vb)
	var top := _hbox(6)
	vb.add_child(top)
	var item := _pool_item(id)
	var t: Label
	if item != "":
		t = _make_label(_item_name(item), COL_TEXT)
		_i18n_game.append([t, item])
	else:
		t = _tl(id, COL_TEXT)
	top.add_child(t)
	top.add_child(_spacer())
	var val := _make_label("", COL_TEXT)
	top.add_child(val)
	if item == "":
		vb.add_child(_tl(id + "_desc", COL_DIM))
	_options[id] = {"row": row, "title": t, "value": val}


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
	# The mod translates its texts itself: the game's translations must not swap any of them.
	l.auto_translate = false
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


# ---------------------------------------------------------------- Debug log
#
# Turned on with DEBUG LOG in the menu. Every line gets a time stamp and is flushed right away,
# so nothing is lost when the game crashes or freezes. It holds what the mod does, what everyone
# at the table sees (a new load with its numbers, each shell fired or ejected), the menu and the
# window, FPS and graphics memory every 10 seconds, stutters, and the error lines of the game's own
# log from the game session before (test and tool runs skipped). The hidden shell order only
# appears while the shell order or dealer knows all is on (such a run no longer counts for the
# leaderboard anyway). Steam IDs and the Windows user name
# are masked. A start line and an end line frame every session: a start without an end means
# the game crashed or froze.

# One line for the game's log (godot.log) and, while it is on, the debug log.
func _log(msg: String) -> void:
	print(TAG + msg)
	_dbg("mod", msg)


func _dbg(kind: String, msg: String) -> void:
	if _log_file == null:
		return
	var ms := int(fmod(Time.get_unix_time_from_system(), 1.0) * 1000.0)
	_log_file.store_string("%s.%03d [%s] %s\n" % [Time.get_datetime_string_from_system(false, true), ms, kind,
		_private(msg)])
	_log_file.flush()
	if _log_file.get_position() >= LOG_PART_BYTES:
		_rotate_log()


func _private(s: String) -> String:
	if _log_steam_id != null:
		s = _log_steam_id.sub(s, "<steam id>", true)
	if _log_user_re != null:
		s = _log_user_re.sub(s, "<user>", true)
	return s


# The Windows user name and the name of the profile folder (they can differ), wherever one is a
# whole path segment: C:\Users\<name>\..., D:\<name>\SteamLibrary\... One-letter names too.
func _user_regex() -> RegEx:
	var names := PackedStringArray()
	for n in [OS.get_environment("USERNAME"), OS.get_environment("USERPROFILE").replace("\\", "/").get_file()]:
		if n != "" and not names.has(_re_escape(n)):
			names.append(_re_escape(n))
	if names.is_empty():
		return null
	var re := RegEx.new()
	if re.compile("(?i)(?<=[\\\\/])(?:" + "|".join(names) + ")(?=[\\\\/\\s\"'),;:]|$)") != OK:
		return null
	return re


func _re_escape(s: String) -> String:
	var out := ""
	for c in s:
		if "\\^$.|?*+()[]{}-/#&~ ".contains(c):
			out += "\\"
		out += c
	return out


func _open_log(reason: String, at_launch := false) -> void:
	if _log_file != null:
		return
	_log_user_re = _user_regex()
	_log_steam_id = RegEx.new()
	_log_steam_id.compile("7656\\d{13}")
	var fallback := false
	if not _open_log_in(_log_folder()):
		fallback = true
		if not _open_log_in(OS.get_user_data_dir()):
			print(TAG + "debug log: could not create " + LOG_NAME)
			return
	var unclean := _log_end_missing()
	_dbg("info", "=== start: %s - mod v%s" % [reason, VERSION])
	if unclean:
		_dbg("info", "the session logged before did not end cleanly (crash, freeze or closed by force)")
	if fallback:
		_dbg("info", "no write access to the mods folder, writing next to the settings instead")
		_show_toast(_t("log_fallback"))
	_log_system_info(at_launch)
	_log_engine_errors()
	_log_next_perf = Time.get_ticks_msec() + LOG_PERF_MS
	_log_stutters = 0
	_log_worst_ms = 0


func _close_log(why: String) -> void:
	if _log_file == null:
		return
	_dbg("perf", _perf_log_text())
	_dbg("info", "=== end: " + why)
	_log_file.close()
	_log_file = null


# The folder of this script, i.e. mods\ in the game folder (override.cfg loads it from there).
func _log_folder() -> String:
	if _log_dir != "":
		return _log_dir
	var p: String = get_script().resource_path
	if p.is_absolute_path() and not p.begins_with("res://") and not p.begins_with("user://"):
		return p.get_base_dir()
	return OS.get_executable_path().get_base_dir().path_join("mods")


func _open_log_in(dir: String) -> bool:
	if not DirAccess.dir_exists_absolute(dir):
		return false
	var path := dir.path_join(LOG_NAME)
	var f := FileAccess.open(path, FileAccess.READ_WRITE if FileAccess.file_exists(path) else FileAccess.WRITE)
	if f == null:
		return false
	f.seek_end()
	_log_file = f
	_log_path = path
	return true


# The last session in the log has a start line but no end line.
func _log_end_missing() -> bool:
	var size := _log_file.get_length()
	if size == 0:
		return false
	_log_file.seek(maxi(0, size - 4096))
	var tail := _log_file.get_buffer(mini(4096, size)).get_string_from_ascii()
	_log_file.seek_end()
	var end := tail.rfind("=== end:")
	return end == -1 or end < tail.rfind("=== start:")


# The current part is renamed to LOG_OLD_NAME (replacing the older one), a new part begins.
func _rotate_log() -> void:
	_log_file.close()
	_log_file = null
	var old := _log_path.get_base_dir().path_join(LOG_OLD_NAME)
	if FileAccess.file_exists(old):
		DirAccess.remove_absolute(old)
	var kept := DirAccess.rename_absolute(_log_path, old) == OK
	_log_file = FileAccess.open(_log_path, FileAccess.WRITE)
	_dbg("info", "log continued, the part before is in " + LOG_OLD_NAME if kept
		else "log started again, the part before could not be kept")


func _log_size_text() -> String:
	if _log_file == null:
		return ""
	return "%.1f MB" % (_log_file.get_length() / 1048576.0)


func _log_system_info(at_launch: bool) -> void:
	_dbg("info", "Godot %s, %s %s, language %s" % [Engine.get_version_info()["string"], OS.get_name(),
		OS.get_version(), _lang])
	_dbg("info", "CPU %s, %d threads" % [OS.get_processor_name(), OS.get_processor_count()])
	# Windows looks the driver up through WMI, which takes one to several seconds: only while the
	# game is loading anyway, never when the log is turned on in the middle of a game.
	var driver := "(read at game start only)"
	if at_launch:
		driver = " ".join(OS.get_video_adapter_driver_info()).strip_edges()
		if driver == "":
			driver = "unknown"
	_dbg("info", "GPU %s (%s), %s %s, driver %s, largest texture %d" % [RenderingServer.get_video_adapter_name(),
		RenderingServer.get_video_adapter_vendor(), ProjectSettings.get_setting("rendering/renderer/rendering_method", "?"),
		RenderingServer.get_video_adapter_api_version(), driver, _gpu_max_tex])
	var w := get_window()
	var screen := DisplayServer.window_get_current_screen()
	_dbg("info", "screen %dx%d at %d Hz, window %dx%d, %s" % [DisplayServer.screen_get_size(screen).x,
		DisplayServer.screen_get_size(screen).y, roundi(DisplayServer.screen_get_refresh_rate(screen)),
		w.size.x, w.size.y, _window_mode_name(w.mode)])
	_dbg("info", "options: memory aid %s, large display %s" % [_on_off(_memory_aid), _on_off(_size == 2)])
	_dbg("info", "cheats and mods: " + _cm_summary())
	_dbg("info", "graphics: " + _gfx_summary())
	_dbg("info", "log file: " + _log_path)


func _on_off(b: bool) -> String:
	return "on" if b else "off"


func _window_mode_name(mode: int) -> String:
	match mode:
		Window.MODE_MINIMIZED: return "minimized"
		Window.MODE_MAXIMIZED: return "maximized"
		Window.MODE_FULLSCREEN: return "fullscreen"
		Window.MODE_EXCLUSIVE_FULLSCREEN: return "exclusive fullscreen"
	return "windowed"


# The error lines of the game's own log from the game session before. Godot renames that log to
# godot<date>.log at every start (also for test and tool runs of the exe); the current one is only
# complete once the game has exited. Logs of test runs (the mod's start line says so) and of runs
# without the mod (no start line, e.g. a syntax check) are skipped, so their errors never show up
# as the player's.
func _log_engine_errors() -> void:
	if _log_engine_done:
		return
	_log_engine_done = true
	var dir := _log_engine_dir
	if dir == "":
		dir = str(ProjectSettings.get_setting("debug/file_logging/log_path", "user://logs/godot.log")).get_base_dir()
	var logs: Array = []
	for n in DirAccess.get_files_at(dir):
		if n.begins_with("godot") and n.ends_with(".log") and n != "godot.log":
			logs.append(n)
	if logs.is_empty():
		return
	logs.sort()
	logs.reverse()   # newest first: the names carry the date and time
	var prev := ""
	var skipped := 0
	for n in logs:
		if _log_run_kind(dir.path_join(n)) == "game":
			prev = n
			break
		skipped += 1
	var skip_note := ", skipped %d test or tool runs after it" % skipped if skipped > 0 else ""
	if prev == "":
		_dbg("engine", "no game log of a game session before (%d test or tool runs only)" % skipped)
		return
	var f := FileAccess.open(dir.path_join(prev), FileAccess.READ)
	if f == null:
		return
	# An error and its "at:" line count as one entry; repeats are counted instead of listed.
	var found: Array = []         # [error line, at line or ""]
	var after_error := false
	for raw in f.get_as_text().split("\n"):
		var line: String = raw.strip_edges(false, true)
		if line.begins_with("   at:"):
			if after_error:
				found[-1][1] = line
			after_error = false
		else:
			after_error = line.get_slice(":", 0) in ["ERROR", "WARNING", "USER ERROR", "USER WARNING",
				"SCRIPT ERROR", "USER SCRIPT ERROR", "SHADER ERROR"]
			if after_error:
				found.append([line, ""])
	var entries: Array = []       # [error line, at line, count]
	var index := {}
	for e in found:
		var key: String = e[0] + "|" + e[1]
		if index.has(key):
			entries[index[key]][2] += 1
		else:
			index[key] = entries.size()
			entries.append([e[0], e[1], 1])
	if entries.is_empty():
		_dbg("engine", "no errors in the game's log of the session before (%s%s)" % [prev, skip_note])
		return
	_dbg("engine", "errors in the game's log of the session before (%s%s):" % [prev, skip_note])
	for i in mini(entries.size(), LOG_ENGINE_LINES):
		var e: Array = entries[i]
		_dbg("engine", e[0] + ("  (%dx)" % e[2] if e[2] > 1 else ""))
		if e[1] != "":
			_dbg("engine", e[1])
	if entries.size() > LOG_ENGINE_LINES:
		_dbg("engine", "... and %d more" % (entries.size() - LOG_ENGINE_LINES))


# "game", "test" (a --script run) or "other" (no start line of the mod: a syntax check, a tool run,
# or the game without the mod). The start line comes early, so the first 256 KB are enough.
func _log_run_kind(path: String) -> String:
	var f := FileAccess.open(path, FileAccess.READ)
	if f == null:
		return "other"
	# ASCII: a multi-byte character cut at the end must not cause a parsing error in the game's log.
	var head := f.get_buffer(262144).get_string_from_ascii()
	if head.contains(TAG + "v") and head.contains(LOG_MARK_TEST):
		return "test"
	if head.contains(TAG + "v") and head.contains(LOG_MARK_GAME):
		return "game"
	return "other"


# Called every frame while the debug log is on.
func _log_frame(delta: float, now: int) -> void:
	var ms := int(delta * 1000.0)
	if ms >= LOG_STUTTER_MS:
		_log_stutters += 1
		_log_worst_ms = maxi(_log_worst_ms, ms)
		if ms >= 1000:
			_dbg("perf", "the game stood still for %d ms" % ms)
	if now >= _log_next_perf:
		_log_next_perf = now + LOG_PERF_MS
		_dbg("perf", _perf_log_text())
		_log_stutters = 0
		_log_worst_ms = 0


func _perf_log_text() -> String:
	var s := _render_size()
	var t := "%d fps, 3D %dx%d, process %.1f ms, video memory %d MB" % [Engine.get_frames_per_second(), s.x, s.y,
		Performance.get_monitor(Performance.TIME_PROCESS) * 1000.0,
		int(Performance.get_monitor(Performance.RENDER_VIDEO_MEM_USED) / 1048576.0)]
	# The game's engine build only counts this memory in debug builds; in the game it stays 0.
	var mem := int(Performance.get_monitor(Performance.MEMORY_STATIC) / 1048576.0)
	if mem > 0:
		t += ", memory %d MB" % mem
	t += ", objects %d, draw calls %d" % [int(Performance.get_monitor(Performance.OBJECT_COUNT)),
		int(Performance.get_monitor(Performance.RENDER_TOTAL_DRAW_CALLS_IN_FRAME))]
	if _beta_vp != null:
		t += ", beta render"
	if _menu_open:
		t += ", menu open"
	if _log_stutters > 0:
		t += ", %d stutters (longest %d ms)" % [_log_stutters, _log_worst_ms]
	return t


# ---------------------------------------------------------------- Settings

func _load_settings() -> void:
	_gfx_defaults()
	_cm_defaults()
	var cfg := ConfigFile.new()
	if cfg.load(_settings_path) != OK:
		return   # first start: only the memory aid is on, graphics like the original
	_memory_aid = bool(cfg.get_value("mod", "memory_aid", true))
	for id in CM_CHOICES:
		var v := str(cfg.get_value("gameplay", id, _cm_default(id)))
		_cm[id] = v if v in CM_CHOICES[id] else _cm_default(id)
	# Up to v1.5.1, cheat mode (now the shell order) and duel mode were on the main page.
	if not cfg.has_section_key("gameplay", "cheat") and bool(cfg.get_value("mod", "cheat_order", false)):
		_cm["cheat"] = "on"
	if not cfg.has_section_key("gameplay", "duel") and bool(cfg.get_value("mod", "duel", false)):
		_cm["duel"] = "on"
	_sync_cm()
	_size = 2 if int(cfg.get_value("mod", "hud_size", 1)) == 2 else 1
	_debug_log = bool(cfg.get_value("mod", "debug_log", false))
	for id in GFX_CHOICES:
		var v := str(cfg.get_value("graphics", id.trim_prefix("gfx_"), _gfx_default(id)))
		if id == "gfx_fps" and v == "on":
			v = "top_right"   # up to v1.4.0 the FPS display was on or off, always top right
		_gfx[id] = v if v in GFX_CHOICES[id] else _gfx_default(id)
	# Up to v1.0.5 there was only "sharp graphics": 3D at window resolution.
	if not cfg.has_section_key("graphics", "res") and bool(cfg.get_value("mod", "sharp_graphics", false)):
		_gfx["gfx_res"] = "native"
	# In v1.1.0, 150 % and 200 % were values of the resolution; now they are supersampling.
	var old_res := str(cfg.get_value("graphics", "res", ""))
	if old_res in ["150", "200"] and not cfg.has_section_key("graphics", "ss"):
		_gfx["gfx_res"] = "native"
		_gfx["gfx_ss"] = old_res
	# The beta was active when the last game ended without a clean exit (a crash, perhaps from
	# too little video memory): start with the engine's 2x instead, or it could crash at every
	# start before the menu can be opened.
	if bool(cfg.get_value("graphics", "beta_running", false)):
		if _gfx["gfx_limit"] != "2x":
			_gfx["gfx_limit"] = "2x"
			_beta_crashed = true
		_save_settings()


func _save_settings() -> void:
	var cfg := ConfigFile.new()
	cfg.set_value("mod", "memory_aid", _memory_aid)
	cfg.set_value("mod", "hud_size", _size)
	cfg.set_value("mod", "debug_log", _debug_log)
	for id in CM_CHOICES:
		cfg.set_value("gameplay", id, _cm[id])
	for id in GFX_CHOICES:
		cfg.set_value("graphics", id.trim_prefix("gfx_"), _gfx[id])
	if _beta_running:
		cfg.set_value("graphics", "beta_running", true)
	cfg.save(_settings_path)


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
		"memory_aid_desc": "SHOWS HOW MANY LIVE AND BLANK SHELLS ARE LEFT.\nSHELLS SEEN WITH PHONE OR MAGNIFIER ARE COLORED.\nONLY WHAT YOU COULD KEEP TRACK OF YOURSELF.",
		"cheat": "SHELL ORDER",
		"cheat_desc": "SHOWS THE EXACT ORDER OF ALL SHELLS, ALL THE TIME.\nYOU NO LONGER DRAW {magnifier} OR {phone}:\nYOUR OTHER ITEMS COME MORE OFTEN. THE DEALER STILL GETS THEM.",
		"duel": "DEALER KNOWS ALL",
		"duel_desc": "THE DEALER KNOWS EVERY SHELL. ALONE = HARDCORE.\nWITH SHELL ORDER = A DUEL ON EQUAL TERMS.\nHE NO LONGER DRAWS {magnifier} OR {phone}.",
		"size": "LARGE DISPLAY",
		"size_desc": "DOUBLES THE SIZE OF THE SHELL DISPLAY.",
		"debug_log": "DEBUG LOG",
		"debug_log_desc": "WRITES WHAT THE MOD DOES, FPS AND ERRORS LIVE INTO\nBUCKSHOT_MODMENU.LOG IN THE MODS FOLDER. UP TO 128 MB.",
		"cheats": "CHEATS",
		"cheats_desc": "SHELL ORDER, LIVES, ITEMS, SHOTGUN.",
		"mods": "MODS",
		"mods_desc": "DEALER KNOWS ALL, LIVES, SHELLS AND ITEMS PER LOAD,\nITEM POOL, A CUSTOM ITEM.",
		"n_on": "%d ON",
		"eff_open": "LEADERBOARD STAYS OPEN",
		"eff_confirm": "CLICK AGAIN TO CONFIRM",
		"this_ok": "THIS RUN: LEADERBOARD POSSIBLE",
		"this_no": "THIS RUN: NO LEADERBOARD - %s",
		"this_void": "THIS RUN: CHEATS INACTIVE (NO LEADERBOARD PROTECTION)",
		"next_ok": "NEXT RUN: LEADERBOARD POSSIBLE",
		"next_no": "NEXT RUN: NO LEADERBOARD - %s",
		"was_cheat": "A CHEAT WAS ON",
		"was_mod": "A MOD WAS ON",
		"on_cheat": "A CHEAT IS ON",
		"on_mod": "A MOD IS ON",
		"cm_note": "CHEATS AND MODS COUNT FOR THE WHOLE RUN:\nNO LEADERBOARD, NO STEAM ACHIEVEMENTS.",
		"tab_know": "KNOWLEDGE",
		"tab_health": "LIVES",
		"tab_items": "ITEMS",
		"tab_gun": "SHOTGUN",
		"tab_rules": "RULES",
		"tab_pool": "ITEM POOL",
		"tab_custom": "CUSTOM ITEMS",
		"ch_god": "INVULNERABLE",
		"ch_god_desc": "SHOTS AND EXPIRED MEDICINE COST YOU NO LIVES.",
		"ch_refill": "REFILL LIVES",
		"ch_refill_desc": "YOUR LIVES BACK TO FULL. ON YOUR TURN.",
		"ch_dealer1": "DEALER TO 1 LIFE",
		"ch_dealer1_desc": "THE DEALER DROPS TO 1 LIFE. ON YOUR TURN.",
		"ch_item": "CHOOSE ITEM",
		"ch_item_desc": "EVERY ITEM YOU DRAW FROM THE BRIEFCASE IS THIS ONE.\nIT HAS TO BE IN THE ITEM POOL (SEE MODS).",
		"ch_items_n": "YOUR ITEMS PER LOAD",
		"ch_items_n_desc": "HOW MANY ITEMS YOU DRAW. THE DEALER KEEPS HIS NUMBER.",
		"ch_flip": "FLIP CHAMBERED SHELL",
		"ch_flip_desc": "LIVE BECOMES BLANK, BLANK BECOMES LIVE. ON YOUR TURN.",
		"ch_double": "DOUBLE DAMAGE",
		"ch_double_desc": "YOUR SHOTS AT THE DEALER TAKE TWICE THE LIVES.",
		"ch_cuffed": "ENDLESS HANDCUFFS",
		"ch_cuffed_desc": "A CUFFED DEALER STAYS CUFFED UNTIL THE NEXT LOAD.",
		"md_health": "LIVES",
		"md_health_desc": "LIVES OF BOTH SIDES AT THE START OF A ROUND.\nA CHANGE SHOWS FROM THE NEXT ROUND ON.",
		"md_shells": "SHELLS PER LOAD",
		"md_shells_desc": "LIVE AND BLANK KEEP ABOUT THE GAME'S MIX.",
		"md_items": "ITEMS PER LOAD",
		"md_items_desc": "FOR YOU AND THE DEALER, ALSO IN THE FIRST ROUND.\n0 = NO ITEMS.",
		"pool_desc": "WHICH ITEMS CAN COME OUT OF THE BRIEFCASE.\nON = ALSO IN A GAME MODE THAT LEAVES THE ITEM OUT.",
		"pool_small": "ITEM POOL TOO SMALL: THE GAME'S OWN POOL IS USED.",
		"md_back": "SHELL TO THE BACK",
		"md_back_desc": "A CUSTOM ITEM ONLY FOR YOU: THE CHAMBERED SHELL GOES\nTO THE BACK, THE NEXT ONE COMES UP. HOW OFTEN PER LOAD.",
		"md_back_use": "SEND THE SHELL TO THE BACK",
		"md_back_use_desc": "ON YOUR TURN. IN THE GAME ALSO WITH F2.",
		"md_back_box": "IN THE BRIEFCASE",
		"md_back_box_desc": "SHELL TO THE BACK AS A REAL ITEM: IT COMES OUT OF\nTHE BRIEFCASE, ONLY FOR YOU. AT MOST THIS MANY AT ONCE.",
		"box_desc": "SENDS THE CURRENT SHELL IN THE\nCHAMBER TO THE BACK.",
		"back_done": "SHELL SENT TO THE BACK",
		"scores_note": "THE GAME ONLY UPLOADS SCORES IN DOUBLE OR NOTHING.",
		"f1_close": "F1 = CLOSE",
		"close": "[ CLOSE ]",
		"live": "%d LIVE",
		"blank": "%d BLANK",
		"hud_yellow": "YELLOW = IN THE CHAMBER",
		"hud_gray": "GRAY = UNKNOWN",
		"hud_flipped": "CHAMBER: INVERTED, UNKNOWN",
		"hud_duel": "DUEL",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "CHEATS",
		"hud_mod": "MODS",
		"hud_no_protect": "CHEATS OFF: NO LEADERBOARD PROTECTION",
		"hud_hint": "F1 = MOD MENU",
		"hud_back": "F2 = SHELL TO THE BACK (%d LEFT)",
		"board_yes": "LEADERBOARD: YES",
		"board_no": "LEADERBOARD: NO",
		"mp_off": "MOD MENU IS OFF IN MULTIPLAYER",
		"beta_crash": "RENDER LIMIT BACK TO 2X: THE LAST GAME DID NOT END CLEANLY",
		"log_fallback": "DEBUG LOG: GAME FOLDER NOT WRITABLE, SAVED IN THE SETTINGS FOLDER",
		"graphics": "GRAPHICS",
		"graphics_desc": "RESOLUTION, ANTI-ALIASING, SHADOWS, BRIGHTNESS, VSYNC, FPS.",
		"gfx_hint": "CLICK = NEXT VALUE - RIGHT CLICK = PREVIOUS VALUE",
		"tab_quality": "QUALITY",
		"tab_details": "DETAILS",
		"tab_screen": "SCREEN",
		"gfx_res": "3D RESOLUTION",
		"gfx_res_desc": "ORIGINAL = 960X540, NATIVE = YOUR SCREEN. HIGHER = DEMANDING.",
		"gfx_ss": "SUPERSAMPLING",
		"gfx_ss_desc": "MULTIPLIES THE 3D RESOLUTION UP TO THE RENDER LIMIT. DEMANDING.",
		"gfx_limit": "RENDER LIMIT",
		"gfx_limit_desc": "2X = ENGINE LIMIT: 3D AT UP TO TWICE YOUR SCREEN PER SIDE.\n4X-16X = BETA: UP TO 4-16 TIMES, THEN SCALED DOWN. VERY HEAVY.\nTURN OFF MSAA/TAA FIRST, OR THE GAME MAY HANG.",
		"gfx_upscale": "UPSCALING",
		"gfx_upscale_desc": "ONLY BELOW NATIVE RESOLUTION. FSR 1.0 IS SHARPER.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "SMOOTHS 3D EDGES. COSTS A LOT OF PERFORMANCE.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "SMOOTHS EDGES. BARELY COSTS ANYTHING, A LITTLE SOFTER.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "SMOOTHS EDGES AND FLICKER. CAN SMEAR IN MOTION.",
		"gfx_filter": "TEXTURE FILTER",
		"gfx_filter_desc": "ORIGINAL = PIXEL LOOK. ANISOTROPIC = SHARP EVEN AT AN ANGLE.",
		"gfx_shadow_res": "SHADOW RESOLUTION",
		"gfx_shadow_res_desc": "ORIGINAL = 4096. LOWER = COARSER, HIGHER = SHARPER.\nHIGHER COSTS MEMORY AND FPS. (MAX) = LIMIT OF YOUR GPU.",
		"gfx_shadow_filter": "SHADOW FILTER",
		"gfx_shadow_filter_desc": "SOFT SHADOW EDGES. ORIGINAL = LOW. HIGH/ULTRA COST MANY FPS.",
		"gfx_bloom": "BLOOM",
		"gfx_bloom_desc": "SOFT GLOW AROUND BRIGHT LIGHTS. NOT IN THE ORIGINAL LOOK.",
		"gfx_retro": "RETRO FILTER",
		"gfx_retro_desc": "THE GAME'S COLOR REDUCTION. OFF = SMOOTH COLORS.",
		"gfx_bright": "BRIGHTNESS",
		"gfx_bright_desc": "LIGHTER OR DARKER 3D SCENE. MENUS AND TEXTS STAY THE SAME.",
		"gfx_sharpen": "SHARPENING",
		"gfx_sharpen_desc": "SHARPENS THE 3D PICTURE. COSTS ALMOST NO FPS.",
		"gfx_deband": "DEBANDING",
		"gfx_deband_desc": "SMOOTHS COLOR STEPS IN DARK GRADIENTS. BEST WITH RETRO OFF.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "ON = NO TEARING. OFF = MORE FPS, BUT THE PICTURE MAY TEAR.\nADAPTIVE = TEARS ONLY WHEN SLOW. FAST = NO TEARING, LESS DELAY.",
		"gfx_fpslimit": "FPS LIMIT",
		"gfx_fpslimit_desc": "CAPS THE FRAME RATE: LESS HEAT AND FAN NOISE.",
		"gfx_fps": "FPS DISPLAY",
		"gfx_fps_desc": "SHOWS FPS AND 3D RESOLUTION AT THE CHOSEN SPOT.",
		"gfx_hud_pos": "SHELL DISPLAY",
		"gfx_hud_pos_desc": "WHERE THE SHELLS AND THE LEADERBOARD LINE APPEAR.",
		"gfx_reset": "[ RESET ]",
		"back": "[ BACK ]",
		"v_original": "ORIGINAL",
		"v_native": "NATIVE",
		"v_max": "MAX",
		"v_beta": "BETA",
		"v_custom": "CUSTOM",
		"v_on": "ON",
		"v_off": "OFF",
		"v_random": "RANDOM",
		"v_use": "USE",
		"v_not_in_pool": "NOT IN POOL",
		"v_dealer_only": "DEALER ONLY",
		"v_you_only": "YOU ONLY",
		"v_done": "DONE",
		"v_your_turn": "ONLY ON YOUR TURN",
		"v_in_game": "ONLY IN A GAME",
		"v_not_now": "NOT POSSIBLE NOW",
		"v_none_left": "NONE LEFT IN THIS LOAD",
		"v_no_protect": "NO PROTECTION",
		"v_bilinear": "BILINEAR",
		"v_trilinear": "TRILINEAR",
		"v_aniso": "ANISOTROPIC %dX",
		"v_hard": "HARD",
		"v_very_low": "VERY LOW",
		"v_low": "LOW",
		"v_medium": "MEDIUM",
		"v_high": "HIGH",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTIVE",
		"v_fast": "FAST",
		"v_top_left": "TOP LEFT",
		"v_top_center": "TOP CENTER",
		"v_top_right": "TOP RIGHT",
		"v_bottom_left": "BOTTOM LEFT",
		"v_bottom_center": "BOTTOM CENTER",
		"v_bottom_right": "BOTTOM RIGHT",
	},
	"EE": {
		"poem": "NEOON SUMISEB. UKS LÖÖB KINNI. EES ON LAUD.\nSEAL DIILER. VASTAS SINA - JA SU HAUD.\nPUNANE ON SURM JA SININE ON PÄÄS -\nMIS RAUAS ON, SEE ON SAATUSE KÄES.",
		"question": "KUIDAS TAHAD OMA MÄNGULE\nVEIDI VÜRTSI LISADA?",
		"click": "[ KLÕPSA ]",
		"title": "MODIMENÜÜ",
		"unofficial": "MITTEAMETLIK FÄNNIMOD - MITTE MÄNGU ARENDAJALT",
		"credit": "MODI AUTOR: RHEINWOLF - MÄNGU AUTOR: MIKE KLUBNIKA",
		"memory_aid": "MEELESPEA",
		"memory_aid_desc": "NÄITAB, MITU TERAVAT JA TÜHJA ON VEEL ALLES.\nTELEFONI VÕI LUUBIGA NÄHTUD PADRUNID ON VÄRVILISED.\nAINULT SEDA, MIDA SAAKSID KA ISE MEELES PIDADA.",
		"cheat": "PADRUNITE JÄRJEKORD",
		"cheat_desc": "NÄITAB KOGU AEG KÕIGI PADRUNITE TÄPSET JÄRJEKORDA.\n{magnifier} JA {phone}: SINA NEID ENAM EI VÕTA.\nTEISED ESEMED TULEVAD SAGEDAMINI. DIILER SAAB NEID EDASI.",
		"duel": "DIILER TEAB KÕIKE",
		"duel_desc": "DIILER TEAB IGAT PADRUNIT. ÜKSI = HARDCORE.\nKOOS PADRUNITE JÄRJEKORRAGA = VÕRDNE DUELL.\n{magnifier} JA {phone}: DIILER NEID ENAM EI SAA.",
		"size": "SUUR NÄIDIK",
		"size_desc": "KAHEKORDISTAB PADRUNITE NÄIDIKU.",
		"debug_log": "SILUMISLOGI",
		"debug_log_desc": "KIRJUTAB MODI TEGEVUSE, FPS-I JA VEAD JOOKSVALT\nFAILI BUCKSHOT_MODMENU.LOG MODS-KAUSTAS. KUNI 128 MB.",
		"cheats": "PETUD",
		"cheats_desc": "PADRUNITE JÄRJEKORD, ELUD, ESEMED, HAAVLIPÜSS.",
		"mods": "MODID",
		"mods_desc": "DIILER TEAB KÕIKE, ELUD, PADRUNID JA ESEMED LAADIMISES,\nESEMETE KOGUM, OMA ESE.",
		"n_on": "%d SEES",
		"eff_open": "EDETABEL JÄÄB AVATUKS",
		"eff_confirm": "KINNITAMISEKS KLÕPSA UUESTI",
		"this_ok": "SEE MÄNG: EDETABEL VÕIMALIK",
		"this_no": "SEE MÄNG: EDETABELIT POLE - %s",
		"this_void": "SEE MÄNG: PETUD EI TÖÖTA (EDETABELI KAITSE PUUDUB)",
		"next_ok": "JÄRGMINE MÄNG: EDETABEL VÕIMALIK",
		"next_no": "JÄRGMINE MÄNG: EDETABELIT POLE - %s",
		"was_cheat": "PETT OLI SEES",
		"was_mod": "MOD OLI SEES",
		"on_cheat": "PETT ON SEES",
		"on_mod": "MOD ON SEES",
		"cm_note": "PETUD JA MODID KEHTIVAD TERVE MÄNGU:\nEI EDETABELIT, EI STEAMI SAAVUTUSI.",
		"tab_know": "TEADMINE",
		"tab_health": "ELUD",
		"tab_items": "ESEMED",
		"tab_gun": "HAAVLIPÜSS",
		"tab_rules": "REEGLID",
		"tab_pool": "ESEMETE KOGUM",
		"tab_custom": "OMA ESEMED",
		"ch_god": "HAAVAMATU",
		"ch_god_desc": "LASUD JA AEGUNUD RAVIM EI VÕTA SINULT ELUSID.",
		"ch_refill": "TÄIDA ELUD",
		"ch_refill_desc": "SINU ELUD JÄLLE TÄIS. SINU KÄIGUL.",
		"ch_dealer1": "DIILER 1 ELULE",
		"ch_dealer1_desc": "DIILERIL JÄÄB 1 ELU. SINU KÄIGUL.",
		"ch_item": "VALI ESE",
		"ch_item_desc": "IGA ESE, MILLE KOHVRIST VÕTAD, ON SEE.\nSEE PEAB OLEMA ESEMETE KOGUMIS (VT MODID).",
		"ch_items_n": "SINU ESEMED LAADIMISES",
		"ch_items_n_desc": "MITU ESET SA VÕTAD. DIILER JÄÄB OMA ARVU JUURDE.",
		"ch_flip": "PÖÖRA RAUAS OLEV PADRUN",
		"ch_flip_desc": "TERAV MUUTUB TÜHJAKS, TÜHI TERAVAKS. SINU KÄIGUL.",
		"ch_double": "TOPELTKAHJU",
		"ch_double_desc": "SINU LASUD DIILERI PIHTA VÕTAVAD KAKS KORDA ROHKEM ELUSID.",
		"ch_cuffed": "LÕPUTUD KÄERAUAD",
		"ch_cuffed_desc": "RAUDUS DIILER JÄÄB RAUDU KUNI JÄRGMISE LAADIMISENI.",
		"md_health": "ELUD",
		"md_health_desc": "MÕLEMA POOLE ELUD VOORU ALGUSES.\nMUUDATUS KEHTIB JÄRGMISEST VOORUST.",
		"md_shells": "PADRUNEID LAADIMISES",
		"md_shells_desc": "TERAVATE JA TÜHJADE SUHE JÄÄB UMBES MÄNGU OMAKS.",
		"md_items": "ESEMEID LAADIMISES",
		"md_items_desc": "SULLE JA DIILERILE, KA ESIMESES VOORUS.\n0 = ESEMETETA.",
		"pool_desc": "MILLISED ESEMED VÕIVAD KOHVRIST TULLA.\nSEES = KA MÄNGUREŽIIMIS, KUS SEDA ESET MUIDU POLE.",
		"pool_small": "ESEMETE KOGUM LIIGA VÄIKE: KASUTATAKSE MÄNGU OMA.",
		"md_back": "PADRUN TAHA",
		"md_back_desc": "OMA ESE AINULT SULLE: RAUAS OLEV PADRUN LÄHEB TAHA,\nJÄRGMINE TULEB ETTE. MITU KORDA LAADIMISES.",
		"md_back_use": "SAADA PADRUN TAHA",
		"md_back_use_desc": "SINU KÄIGUL. MÄNGUS KA KLAHVIGA F2.",
		"md_back_box": "KOHVRIS",
		"md_back_box_desc": "PADRUN TAHA PÄRIS ESEMENA: TULEB KOHVRIST,\nAINULT SULLE. KORRAGA KÕIGE ROHKEM NII MITU.",
		"box_desc": "SAADAB KESTAHEITEAVAS OLEVA\nPADRUNI TAHA.",
		"back_done": "PADRUN SAADETI TAHA",
		"scores_note": "MÄNG LAADIB TULEMUSI ÜLES AINULT\nREŽIIMIS TOPELT VÕI MITTE MIDAGI.",
		"f1_close": "F1 = SULGE",
		"close": "[ SULGE ]",
		"live": "TERAVAID %d",
		"blank": "TÜHJE %d",
		"hud_yellow": "KOLLANE = RAUAS",
		"hud_gray": "HALL = TEADMATA",
		"hud_flipped": "RAUAS: ÜMBER PÖÖRATUD, TEADMATA",
		"hud_duel": "DUELL",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "PETUD",
		"hud_mod": "MODID",
		"hud_no_protect": "PETUD VÄLJAS: EDETABELI KAITSE PUUDUB",
		"hud_hint": "F1 = MODIMENÜÜ",
		"hud_back": "F2 = PADRUN TAHA (%d JÄREL)",
		"board_yes": "EDETABEL: JAH",
		"board_no": "EDETABEL: EI",
		"mp_off": "MODIMENÜÜ ON MITMIKMÄNGUS VÄLJAS",
		"beta_crash": "RENDERDUSE PIIR TAGASI 2X: EELMINE MÄNG EI LÕPPENUD KORRALIKULT",
		"log_fallback": "SILUMISLOGI: MÄNGU KAUST POLE KIRJUTATAV, SALVESTATUD SEADETE KAUSTA",
		"graphics": "GRAAFIKA",
		"graphics_desc": "RESOLUTSIOON, SILUMINE, VARJUD, HELEDUS, VSYNC, FPS.",
		"gfx_hint": "KLÕPS = JÄRGMINE VÄÄRTUS - PAREM KLÕPS = EELMINE VÄÄRTUS",
		"tab_quality": "KVALITEET",
		"tab_details": "DETAILID",
		"tab_screen": "EKRAAN",
		"gfx_res": "3D RESOLUTSIOON",
		"gfx_res_desc": "ORIGINAAL = 960X540, NATIIVNE = SINU EKRAAN. KÕRGEM = NÕUDLIK.",
		"gfx_ss": "SUPERSAMPLING",
		"gfx_ss_desc": "KORRUTAB 3D RESOLUTSIOONI RENDERDUSE PIIRINI. NÕUDLIK.",
		"gfx_limit": "RENDERDUSE PIIR",
		"gfx_limit_desc": "2X = MOOTORI PIIR: 3D IGAS SUUNAS KUNI 2X SINU EKRAAN.\n4X-16X = BETA: KUNI 4-16 KORDA, SIIS VÄHENDATUD. VÄGA NÕUDLIK.\nLÜLITA ENNE MSAA/TAA VÄLJA: MÄNG VÕIB HANGUDA.",
		"gfx_upscale": "SKALEERIMINE",
		"gfx_upscale_desc": "AINULT ALLPOOL NATIIVSET RESOLUTSIOONI. FSR 1.0 ON TERAVAM.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "SILUB 3D SERVI. NÕUAB PALJU JÕUDLUST.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "SILUB SERVI. PEAAEGU TASUTA, VEIDI PEHMEM.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "SILUB SERVI JA VIRVENDUST. LIIKUMISEL VÕIB HÄGUSTADA.",
		"gfx_filter": "TEKSTUURIFILTER",
		"gfx_filter_desc": "ORIGINAAL = PIKSLISTIIL. ANISOTROOPNE = TERAV KA NURGA ALT.",
		"gfx_shadow_res": "VARJUDE RESOLUTSIOON",
		"gfx_shadow_res_desc": "ORIGINAAL = 4096. MADALAM = JÄMEDAM, KÕRGEM = TERAVAM.\nKÕRGEM VÕTAB MÄLU JA FPS-I. (MAKS) = SINU GPU PIIR.",
		"gfx_shadow_filter": "VARJUFILTER",
		"gfx_shadow_filter_desc": "PEHMED VARJUSERVAD. ORIGINAAL = MADAL. KÕRGE/ULTRA ON RASKED.",
		"gfx_bloom": "HELK",
		"gfx_bloom_desc": "PEHME KUMA EREDATE TULEDE ÜMBER. POLE ORIGINAALIS.",
		"gfx_retro": "RETROFILTER",
		"gfx_retro_desc": "MÄNGU VÄRVIDE VÄHENDAMINE. VÄLJAS = SUJUVAD VÄRVID.",
		"gfx_bright": "HELEDUS",
		"gfx_bright_desc": "HELEDAM VÕI TUMEDAM 3D STSEEN. MENÜÜD JA TEKSTID EI MUUTU.",
		"gfx_sharpen": "TERAVUSTAMINE",
		"gfx_sharpen_desc": "TERAVDAB 3D PILTI. PEAAEGU TASUTA.",
		"gfx_deband": "TRIIBUDE SILUMINE",
		"gfx_deband_desc": "SILUB VÄRVIASTMEID TUMEDATES ALADES. PARIM ILMA RETROTA.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "SEES = REBENEMISETA. VÄLJAS = ROHKEM FPS, PILT VÕIB REBENEDA.\nADAPTIIVNE = REBENEB VAID AEGLASELT. KIIRE = VÄHEM VIIVITUST.",
		"gfx_fpslimit": "FPS PIIR",
		"gfx_fpslimit_desc": "PIIRAB KAADRISAGEDUST: VÄHEM SOOJUST JA VENTILAATORI MÜRA.",
		"gfx_fps": "FPS NÄIDIK",
		"gfx_fps_desc": "NÄITAB FPS-I JA 3D RESOLUTSIOONI VALITUD KOHAS.",
		"gfx_hud_pos": "PADRUNITE NÄIDIK",
		"gfx_hud_pos_desc": "KUS PADRUNID JA EDETABELI RIDA NÄHA ON.",
		"gfx_reset": "[ LÄHTESTA ]",
		"back": "[ TAGASI ]",
		"v_original": "ORIGINAAL",
		"v_native": "NATIIVNE",
		"v_max": "MAKS",
		"v_beta": "BETA",
		"v_custom": "KOHANDATUD",
		"v_on": "SEES",
		"v_off": "VÄLJAS",
		"v_random": "JUHUSLIK",
		"v_use": "KASUTA",
		"v_not_in_pool": "POLE KOGUMIS",
		"v_dealer_only": "AINULT DIILER",
		"v_you_only": "AINULT SINA",
		"v_done": "TEHTUD",
		"v_your_turn": "AINULT SINU KÄIGUL",
		"v_in_game": "AINULT MÄNGUS",
		"v_not_now": "PRAEGU EI SAA",
		"v_none_left": "SELLES LAADIMISES OTSAS",
		"v_no_protect": "KAITSE PUUDUB",
		"v_bilinear": "BILINEAARNE",
		"v_trilinear": "TRILINEAARNE",
		"v_aniso": "ANISOTROOPNE %dX",
		"v_hard": "KÕVA",
		"v_very_low": "VÄGA MADAL",
		"v_low": "MADAL",
		"v_medium": "KESKMINE",
		"v_high": "KÕRGE",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTIIVNE",
		"v_fast": "KIIRE",
		"v_top_left": "ÜLEVAL VASAKUL",
		"v_top_center": "ÜLEVAL KESKEL",
		"v_top_right": "ÜLEVAL PAREMAL",
		"v_bottom_left": "ALL VASAKUL",
		"v_bottom_center": "ALL KESKEL",
		"v_bottom_right": "ALL PAREMAL",
	},
	"RU": {
		"poem": "ГУДИТ НЕОН. ДВЕРЬ ЗАХЛОПНУЛАСЬ ВДРУГ.\nЗА СТОЛОМ - ДИЛЕР. НАПРОТИВ - ТЫ, МОЙ ДРУГ.\nКРАСНЫЙ - СМЕРТЬ, А СИНИЙ - ПОВЕЗЁТ.\nЧТО ЛЕЖИТ В СТВОЛЕ - НИКТО НЕ ЗАБЕРЁТ.",
		"question": "КАК ТЫ ХОЧЕШЬ ДОБАВИТЬ\nОСТРОТЫ В СВОЮ ИГРУ?",
		"click": "[ НАЖМИ ]",
		"title": "МОД-МЕНЮ",
		"unofficial": "НЕОФИЦИАЛЬНЫЙ ФАНАТСКИЙ МОД - НЕ ОТ РАЗРАБОТЧИКА ИГРЫ",
		"credit": "АВТОР МОДА: RHEINWOLF - АВТОР ИГРЫ: MIKE KLUBNIKA",
		"memory_aid": "ПОДСКАЗКА",
		"memory_aid_desc": "ПОКАЗЫВАЕТ, СКОЛЬКО ОСТАЛОСЬ БОЕВЫХ И ХОЛОСТЫХ.\nПАТРОНЫ, ПОКАЗАННЫЕ ТЕЛЕФОНОМ ИЛИ ЛУПОЙ, ОКРАШЕНЫ.\nТОЛЬКО ТО, ЧТО МОЖНО ЗАПОМНИТЬ САМОСТОЯТЕЛЬНО.",
		"cheat": "ПОРЯДОК ПАТРОНОВ",
		"cheat_desc": "ВСЕГДА ПОКАЗЫВАЕТ ТОЧНЫЙ ПОРЯДОК ВСЕХ ПАТРОНОВ.\n{magnifier} И {phone} ТЕБЕ БОЛЬШЕ НЕ ВЫПАДАЮТ:\nОСТАЛЬНЫЕ ПРЕДМЕТЫ ЧАЩЕ. ДИЛЕР ИХ ПО-ПРЕЖНЕМУ ПОЛУЧАЕТ.",
		"duel": "ДИЛЕР ЗНАЕТ ВСЁ",
		"duel_desc": "ДИЛЕР ЗНАЕТ КАЖДЫЙ ПАТРОН. ОТДЕЛЬНО = ХАРДКОР.\nС ПОРЯДКОМ ПАТРОНОВ = ДУЭЛЬ НА РАВНЫХ.\n{magnifier} И {phone} ДИЛЕРУ БОЛЬШЕ НЕ ВЫПАДАЮТ.",
		"size": "КРУПНАЯ ПАНЕЛЬ",
		"size_desc": "УВЕЛИЧИВАЕТ ПАНЕЛЬ ПАТРОНОВ ВДВОЕ.",
		"debug_log": "ЖУРНАЛ ОТЛАДКИ",
		"debug_log_desc": "ЗАПИСЫВАЕТ ДЕЙСТВИЯ МОДА, FPS И ОШИБКИ В РЕАЛЬНОМ ВРЕМЕНИ\nВ BUCKSHOT_MODMENU.LOG В ПАПКЕ MODS. ДО 128 МБ.",
		"cheats": "ЧИТЫ",
		"cheats_desc": "ПОРЯДОК ПАТРОНОВ, ЖИЗНИ, ПРЕДМЕТЫ, ДРОБОВИК.",
		"mods": "МОДЫ",
		"mods_desc": "ДИЛЕР ЗНАЕТ ВСЁ, ЖИЗНИ, ПАТРОНЫ И ПРЕДМЕТЫ ЗА ЗАРЯДКУ,\nНАБОР ПРЕДМЕТОВ, СВОЙ ПРЕДМЕТ.",
		"n_on": "ВКЛ: %d",
		"eff_open": "ТАБЛИЦА ЛИДЕРОВ ОТКРЫТА",
		"eff_confirm": "НАЖМИ ЕЩЁ РАЗ ДЛЯ ПОДТВЕРЖДЕНИЯ",
		"this_ok": "ЭТОТ ЗАБЕГ: ТАБЛИЦА ЛИДЕРОВ ДОСТУПНА",
		"this_no": "ЭТОТ ЗАБЕГ: БЕЗ ТАБЛИЦЫ ЛИДЕРОВ - %s",
		"this_void": "ЭТОТ ЗАБЕГ: ЧИТЫ НЕ РАБОТАЮТ (НЕТ ЗАЩИТЫ ТАБЛИЦЫ)",
		"next_ok": "СЛЕДУЮЩИЙ ЗАБЕГ: ТАБЛИЦА ЛИДЕРОВ ДОСТУПНА",
		"next_no": "СЛЕДУЮЩИЙ ЗАБЕГ: БЕЗ ТАБЛИЦЫ ЛИДЕРОВ - %s",
		"was_cheat": "БЫЛ ВКЛЮЧЁН ЧИТ",
		"was_mod": "БЫЛ ВКЛЮЧЁН МОД",
		"on_cheat": "ВКЛЮЧЁН ЧИТ",
		"on_mod": "ВКЛЮЧЁН МОД",
		"cm_note": "ЧИТЫ И МОДЫ ДЕЙСТВУЮТ НА ВЕСЬ ЗАБЕГ:\nБЕЗ ТАБЛИЦЫ ЛИДЕРОВ И ДОСТИЖЕНИЙ STEAM.",
		"tab_know": "ЗНАНИЕ",
		"tab_health": "ЖИЗНИ",
		"tab_items": "ПРЕДМЕТЫ",
		"tab_gun": "ДРОБОВИК",
		"tab_rules": "ПРАВИЛА",
		"tab_pool": "НАБОР ПРЕДМЕТОВ",
		"tab_custom": "СВОИ ПРЕДМЕТЫ",
		"ch_god": "НЕУЯЗВИМОСТЬ",
		"ch_god_desc": "ВЫСТРЕЛЫ И ПРОСРОЧЕННОЕ ЛЕКАРСТВО НЕ ОТНИМАЮТ ЖИЗНИ.",
		"ch_refill": "ВОССТАНОВИТЬ ЖИЗНИ",
		"ch_refill_desc": "ТВОИ ЖИЗНИ СНОВА ПОЛНЫЕ. В СВОЙ ХОД.",
		"ch_dealer1": "ДИЛЕРУ 1 ЖИЗНЬ",
		"ch_dealer1_desc": "У ДИЛЕРА ОСТАЁТСЯ 1 ЖИЗНЬ. В СВОЙ ХОД.",
		"ch_item": "ВЫБРАТЬ ПРЕДМЕТ",
		"ch_item_desc": "КАЖДЫЙ ПРЕДМЕТ ИЗ ЧЕМОДАНА БУДЕТ ЭТИМ.\nОН ДОЛЖЕН БЫТЬ В НАБОРЕ ПРЕДМЕТОВ (СМ. МОДЫ).",
		"ch_items_n": "ТВОИ ПРЕДМЕТЫ ЗА ЗАРЯДКУ",
		"ch_items_n_desc": "СКОЛЬКО ПРЕДМЕТОВ ТЫ БЕРЁШЬ. У ДИЛЕРА ЧИСЛО ПРЕЖНЕЕ.",
		"ch_flip": "ПЕРЕВЕРНУТЬ ПАТРОН В СТВОЛЕ",
		"ch_flip_desc": "БОЕВОЙ СТАНОВИТСЯ ХОЛОСТЫМ, ХОЛОСТОЙ - БОЕВЫМ. В СВОЙ ХОД.",
		"ch_double": "ДВОЙНОЙ УРОН",
		"ch_double_desc": "ТВОИ ВЫСТРЕЛЫ ПО ДИЛЕРУ ОТНИМАЮТ ВДВОЕ БОЛЬШЕ ЖИЗНЕЙ.",
		"ch_cuffed": "ВЕЧНЫЕ НАРУЧНИКИ",
		"ch_cuffed_desc": "ДИЛЕР В НАРУЧНИКАХ ОСТАЁТСЯ В НИХ ДО СЛЕДУЮЩЕЙ ЗАРЯДКИ.",
		"md_health": "ЖИЗНИ",
		"md_health_desc": "ЖИЗНИ ОБЕИХ СТОРОН В НАЧАЛЕ РАУНДА.\nИЗМЕНЕНИЕ ВИДНО СО СЛЕДУЮЩЕГО РАУНДА.",
		"md_shells": "ПАТРОНОВ ЗА ЗАРЯДКУ",
		"md_shells_desc": "БОЕВЫЕ И ХОЛОСТЫЕ ПРИМЕРНО В ПРОПОРЦИИ ИГРЫ.",
		"md_items": "ПРЕДМЕТОВ ЗА ЗАРЯДКУ",
		"md_items_desc": "ДЛЯ ТЕБЯ И ДИЛЕРА, ТАКЖЕ В ПЕРВОМ РАУНДЕ.\n0 = БЕЗ ПРЕДМЕТОВ.",
		"pool_desc": "КАКИЕ ПРЕДМЕТЫ МОГУТ ВЫПАСТЬ ИЗ ЧЕМОДАНА.\nВКЛ = ДАЖЕ В РЕЖИМЕ, ГДЕ ЭТОГО ПРЕДМЕТА НЕТ.",
		"pool_small": "НАБОР ПРЕДМЕТОВ МАЛ: ИСПОЛЬЗУЕТСЯ НАБОР ИГРЫ.",
		"md_back": "ПАТРОН НАЗАД",
		"md_back_desc": "СВОЙ ПРЕДМЕТ ТОЛЬКО ДЛЯ ТЕБЯ: ПАТРОН ИЗ СТВОЛА УХОДИТ\nВ КОНЕЦ, НА ЕГО МЕСТО - СЛЕДУЮЩИЙ.\nСКОЛЬКО РАЗ ЗА ЗАРЯДКУ.",
		"md_back_use": "ОТПРАВИТЬ ПАТРОН НАЗАД",
		"md_back_use_desc": "В СВОЙ ХОД. В ИГРЕ ТАКЖЕ КЛАВИШЕЙ F2.",
		"md_back_box": "В ЧЕМОДАНЕ",
		"md_back_box_desc": "ПАТРОН НАЗАД КАК НАСТОЯЩИЙ ПРЕДМЕТ: ВЫПАДАЕТ\nИЗ ЧЕМОДАНА, ТОЛЬКО ТЕБЕ. НЕ БОЛЬШЕ СТОЛЬКИХ СРАЗУ.",
		"box_desc": "ОТПРАВЛЯЕТ ТЕКУЩИЙ ПАТРОН\nИЗ ПАТРОННИКА В КОНЕЦ.",
		"back_done": "ПАТРОН ОТПРАВЛЕН НАЗАД",
		"scores_note": "ИГРА ЗАГРУЖАЕТ СЧЁТ ТОЛЬКО В РЕЖИМЕ «ВСЕ ИЛИ НИЧЕГО».",
		"f1_close": "F1 = ЗАКРЫТЬ",
		"close": "[ ЗАКРЫТЬ ]",
		"live": "БОЕВЫХ %d",
		"blank": "ХОЛОСТЫХ %d",
		"hud_yellow": "ЖЁЛТЫЙ = В СТВОЛЕ",
		"hud_gray": "СЕРЫЙ = НЕИЗВЕСТНО",
		"hud_flipped": "В СТВОЛЕ: ИНВЕРТИРОВАН, НЕИЗВЕСТНО",
		"hud_duel": "ДУЭЛЬ",
		"hud_hardcore": "ХАРДКОР",
		"hud_cheat": "ЧИТЫ",
		"hud_mod": "МОДЫ",
		"hud_no_protect": "ЧИТЫ ВЫКЛ.: НЕТ ЗАЩИТЫ ТАБЛИЦЫ",
		"hud_hint": "F1 = МОД-МЕНЮ",
		"hud_back": "F2 = ПАТРОН НАЗАД (ОСТАЛОСЬ %d)",
		"board_yes": "ТАБЛИЦА ЛИДЕРОВ: ДА",
		"board_no": "ТАБЛИЦА ЛИДЕРОВ: НЕТ",
		"mp_off": "МОД-МЕНЮ ОТКЛЮЧЕНО В МУЛЬТИПЛЕЕРЕ",
		"beta_crash": "ПРЕДЕЛ РЕНДЕРИНГА СНОВА 2X: ПРОШЛАЯ ИГРА ЗАВЕРШИЛАСЬ НЕКОРРЕКТНО",
		"log_fallback": "ЖУРНАЛ ОТЛАДКИ: ПАПКА ИГРЫ ЗАКРЫТА ДЛЯ ЗАПИСИ, СОХРАНЁН В ПАПКЕ НАСТРОЕК",
		"graphics": "ГРАФИКА",
		"graphics_desc": "РАЗРЕШЕНИЕ, СГЛАЖИВАНИЕ, ТЕНИ, ЯРКОСТЬ, VSYNC, FPS.",
		"gfx_hint": "КЛИК = СЛЕДУЮЩЕЕ ЗНАЧЕНИЕ - ПРАВЫЙ КЛИК = ПРЕДЫДУЩЕЕ",
		"tab_quality": "КАЧЕСТВО",
		"tab_details": "ДЕТАЛИ",
		"tab_screen": "ЭКРАН",
		"gfx_res": "3D-РАЗРЕШЕНИЕ",
		"gfx_res_desc": "ОРИГИНАЛ = 960X540, РОДНОЕ = ВАШ ЭКРАН. ВЫШЕ = ТЯЖЕЛО.",
		"gfx_ss": "СУПЕРСЭМПЛИНГ",
		"gfx_ss_desc": "УМНОЖАЕТ 3D-РАЗРЕШЕНИЕ ДО ПРЕДЕЛА РЕНДЕРИНГА. ТЯЖЕЛО.",
		"gfx_limit": "ПРЕДЕЛ РЕНДЕРИНГА",
		"gfx_limit_desc": "2X = ПРЕДЕЛ ДВИЖКА: 3D ДО 2X ВАШЕГО ЭКРАНА ПО КАЖДОЙ СТОРОНЕ.\n4X-16X = БЕТА: ДО 4-16 РАЗ, ПОТОМ УМЕНЬШАЕТСЯ. ОЧЕНЬ ТЯЖЕЛО.\nСНАЧАЛА ВЫКЛЮЧИТЕ MSAA/TAA: ИГРА МОЖЕТ ЗАВИСНУТЬ.",
		"gfx_upscale": "МАСШТАБИРОВАНИЕ",
		"gfx_upscale_desc": "ТОЛЬКО НИЖЕ РОДНОГО РАЗРЕШЕНИЯ. FSR 1.0 ЧЁТЧЕ.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "СГЛАЖИВАЕТ 3D-КРАЯ. СИЛЬНО НАГРУЖАЕТ.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "СГЛАЖИВАЕТ КРАЯ. ПОЧТИ БЕСПЛАТНО, ЧУТЬ МЯГЧЕ.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "СГЛАЖИВАЕТ КРАЯ И МЕРЦАНИЕ. В ДВИЖЕНИИ МОЖЕТ СМАЗЫВАТЬ.",
		"gfx_filter": "ФИЛЬТР ТЕКСТУР",
		"gfx_filter_desc": "ОРИГИНАЛ = ПИКСЕЛЬНЫЙ ВИД. АНИЗОТРОПНЫЙ = ЧЁТКО ПОД УГЛОМ.",
		"gfx_shadow_res": "РАЗРЕШЕНИЕ ТЕНЕЙ",
		"gfx_shadow_res_desc": "ОРИГИНАЛ = 4096. НИЖЕ = ГРУБЕЕ, ВЫШЕ = ЧЁТЧЕ.\nВЫШЕ = БОЛЬШЕ ПАМЯТИ, МЕНЬШЕ FPS. (МАКС) = ПРЕДЕЛ ВИДЕОКАРТЫ.",
		"gfx_shadow_filter": "ФИЛЬТР ТЕНЕЙ",
		"gfx_shadow_filter_desc": "МЯГКИЕ КРАЯ ТЕНЕЙ. ОРИГИНАЛ = НИЗКИЙ. ВЫСОКИЙ И УЛЬТРА ТЯЖЕЛЫ.",
		"gfx_bloom": "СВЕЧЕНИЕ",
		"gfx_bloom_desc": "МЯГКИЙ ОРЕОЛ ВОКРУГ ЯРКОГО СВЕТА. НЕТ В ОРИГИНАЛЕ.",
		"gfx_retro": "РЕТРО-ФИЛЬТР",
		"gfx_retro_desc": "УМЕНЬШЕНИЕ ЦВЕТОВ В ИГРЕ. ВЫКЛ = ПЛАВНЫЕ ЦВЕТА.",
		"gfx_bright": "ЯРКОСТЬ",
		"gfx_bright_desc": "СВЕТЛЕЕ ИЛИ ТЕМНЕЕ 3D-СЦЕНА. МЕНЮ И ТЕКСТ НЕ МЕНЯЮТСЯ.",
		"gfx_sharpen": "РЕЗКОСТЬ",
		"gfx_sharpen_desc": "ПОВЫШАЕТ РЕЗКОСТЬ 3D-КАРТИНКИ. ПОЧТИ БЕСПЛАТНО.",
		"gfx_deband": "ДЕБЭНДИНГ",
		"gfx_deband_desc": "УБИРАЕТ ЦВЕТОВЫЕ ПОЛОСЫ В ТЁМНЫХ ГРАДИЕНТАХ. ЛУЧШЕ БЕЗ РЕТРО.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "ВКЛ = БЕЗ РАЗРЫВОВ. ВЫКЛ = БОЛЬШЕ FPS, ВОЗМОЖНЫ РАЗРЫВЫ.\nАДАПТИВНЫЙ = РАЗРЫВЫ ПРИ ПРОСАДКАХ. БЫСТРЫЙ = МЕНЬШЕ ЗАДЕРЖКИ.",
		"gfx_fpslimit": "ЛИМИТ FPS",
		"gfx_fpslimit_desc": "ОГРАНИЧИВАЕТ ЧАСТОТУ КАДРОВ: МЕНЬШЕ НАГРЕВ И ШУМ.",
		"gfx_fps": "ПОКАЗ FPS",
		"gfx_fps_desc": "ПОКАЗЫВАЕТ FPS И 3D-РАЗРЕШЕНИЕ В ВЫБРАННОМ МЕСТЕ.",
		"gfx_hud_pos": "ПАНЕЛЬ ПАТРОНОВ",
		"gfx_hud_pos_desc": "ГДЕ ПОКАЗАНЫ ПАТРОНЫ И СТРОКА ТАБЛИЦЫ ЛИДЕРОВ.",
		"gfx_reset": "[ СБРОС ]",
		"back": "[ НАЗАД ]",
		"v_original": "ОРИГИНАЛ",
		"v_native": "РОДНОЕ",
		"v_max": "МАКС",
		"v_beta": "БЕТА",
		"v_custom": "СВОЁ",
		"v_on": "ВКЛ",
		"v_off": "ВЫКЛ",
		"v_random": "СЛУЧАЙНО",
		"v_use": "ПРИМЕНИТЬ",
		"v_not_in_pool": "НЕТ В НАБОРЕ",
		"v_dealer_only": "ТОЛЬКО ДИЛЕР",
		"v_you_only": "ТОЛЬКО ТЫ",
		"v_done": "ГОТОВО",
		"v_your_turn": "ТОЛЬКО В СВОЙ ХОД",
		"v_in_game": "ТОЛЬКО В ИГРЕ",
		"v_not_now": "СЕЙЧАС НЕЛЬЗЯ",
		"v_none_left": "В ЭТОЙ ЗАРЯДКЕ БОЛЬШЕ НЕТ",
		"v_no_protect": "НЕТ ЗАЩИТЫ",
		"v_bilinear": "БИЛИНЕЙНЫЙ",
		"v_trilinear": "ТРИЛИНЕЙНЫЙ",
		"v_aniso": "АНИЗОТРОПНЫЙ %dX",
		"v_hard": "ЖЁСТКИЙ",
		"v_very_low": "ОЧЕНЬ НИЗКИЙ",
		"v_low": "НИЗКИЙ",
		"v_medium": "СРЕДНИЙ",
		"v_high": "ВЫСОКИЙ",
		"v_ultra": "УЛЬТРА",
		"v_adaptive": "АДАПТИВНЫЙ",
		"v_fast": "БЫСТРЫЙ",
		"v_top_left": "СЛЕВА ВВЕРХУ",
		"v_top_center": "ВВЕРХУ ПО ЦЕНТРУ",
		"v_top_right": "СПРАВА ВВЕРХУ",
		"v_bottom_left": "СЛЕВА ВНИЗУ",
		"v_bottom_center": "ВНИЗУ ПО ЦЕНТРУ",
		"v_bottom_right": "СПРАВА ВНИЗУ",
	},
	"ES LATAM": {
		"poem": "ZUMBA EL NEÓN. PARPADEA LA LUZ.\nEN LA MESA, EL DEALER. ENFRENTE: TÚ.\nROJO ES LA MUERTE, Y AZUL ES LA SUERTE -\nLO QUE HAY EN EL CAÑÓN, NADIE LO REVIERTE.",
		"question": "¿CÓMO QUIERES DARLE A TU PARTIDA\nUN TOQUE EXTRA?",
		"click": "[ HAZ CLIC ]",
		"title": "MENÚ DE MODS",
		"unofficial": "MOD NO OFICIAL DE FANS - NO ES DEL DESARROLLADOR DEL JUEGO",
		"credit": "MOD DE RHEINWOLF - JUEGO DE MIKE KLUBNIKA",
		"memory_aid": "AYUDA DE MEMORIA",
		"memory_aid_desc": "MUESTRA CUÁNTAS BALAS CARGADAS Y DE FOGUEO QUEDAN.\nLAS BALAS VISTAS CON TELÉFONO O LUPA SALEN EN COLOR.\nSOLO LO QUE TAMBIÉN PODRÍAS RECORDAR TÚ.",
		"cheat": "ORDEN DE LAS BALAS",
		"cheat_desc": "MUESTRA SIEMPRE EL ORDEN EXACTO DE TODAS LAS BALAS.\nYA NO SACAS {magnifier} NI {phone}:\nTUS OTROS OBJETOS SALEN MÁS SEGUIDO. EL DEALER SÍ LOS SACA.",
		"duel": "EL DEALER LO SABE TODO",
		"duel_desc": "EL DEALER CONOCE CADA BALA. SOLO = HARDCORE.\nCON ORDEN DE LAS BALAS = DUELO DE IGUAL A IGUAL.\nEL DEALER YA NO SACA {magnifier} NI {phone}.",
		"size": "PANEL GRANDE",
		"size_desc": "DUPLICA EL PANEL DE BALAS.",
		"debug_log": "REGISTRO DE DEPURACIÓN",
		"debug_log_desc": "GUARDA AL MOMENTO LO QUE HACE EL MOD, FPS Y ERRORES\nEN BUCKSHOT_MODMENU.LOG (CARPETA MODS). HASTA 128 MB.",
		"cheats": "TRAMPAS",
		"cheats_desc": "ORDEN DE LAS BALAS, VIDAS, OBJETOS, ESCOPETA.",
		"mods": "MODS",
		"mods_desc": "EL DEALER LO SABE TODO, VIDAS, BALAS Y OBJETOS\nPOR CARGA, POOL DE OBJETOS, UN OBJETO PROPIO.",
		"n_on": "ACTIVOS: %d",
		"eff_open": "CLASIFICACIÓN ABIERTA",
		"eff_confirm": "HAZ CLIC OTRA VEZ PARA CONFIRMAR",
		"this_ok": "ESTA PARTIDA: CLASIFICACIÓN POSIBLE",
		"this_no": "ESTA PARTIDA: SIN CLASIFICACIÓN - %s",
		"this_void": "ESTA PARTIDA: TRAMPAS SIN EFECTO (FALTA LA PROTECCIÓN)",
		"next_ok": "PRÓXIMA PARTIDA: CLASIFICACIÓN POSIBLE",
		"next_no": "PRÓXIMA PARTIDA: SIN CLASIFICACIÓN - %s",
		"was_cheat": "HUBO UNA TRAMPA ACTIVA",
		"was_mod": "HUBO UN MOD ACTIVO",
		"on_cheat": "HAY UNA TRAMPA ACTIVA",
		"on_mod": "HAY UN MOD ACTIVO",
		"cm_note": "LAS TRAMPAS Y LOS MODS CUENTAN PARA TODA LA PARTIDA:\nSIN CLASIFICACIÓN NI LOGROS DE STEAM.",
		"tab_know": "CONOCIMIENTO",
		"tab_health": "VIDAS",
		"tab_items": "OBJETOS",
		"tab_gun": "ESCOPETA",
		"tab_rules": "REGLAS",
		"tab_pool": "POOL DE OBJETOS",
		"tab_custom": "OBJETOS PROPIOS",
		"ch_god": "INVULNERABLE",
		"ch_god_desc": "LOS DISPAROS Y LA MEDICINA VENCIDA NO TE QUITAN VIDAS.",
		"ch_refill": "RELLENAR VIDAS",
		"ch_refill_desc": "TUS VIDAS VUELVEN AL MÁXIMO. EN TU TURNO.",
		"ch_dealer1": "DEALER A 1 VIDA",
		"ch_dealer1_desc": "EL DEALER BAJA A 1 VIDA. EN TU TURNO.",
		"ch_item": "ELEGIR OBJETO",
		"ch_item_desc": "CADA OBJETO QUE SACAS DEL MALETÍN ES ESTE.\nTIENE QUE ESTAR EN EL POOL DE OBJETOS (VER MODS).",
		"ch_items_n": "TUS OBJETOS POR CARGA",
		"ch_items_n_desc": "CUÁNTOS OBJETOS SACAS. EL DEALER MANTIENE SU NÚMERO.",
		"ch_flip": "INVERTIR BALA EN LA RECÁMARA",
		"ch_flip_desc": "LA CARGADA PASA A SER DE FOGUEO Y AL REVÉS. EN TU TURNO.",
		"ch_double": "DAÑO DOBLE",
		"ch_double_desc": "TUS DISPAROS AL DEALER LE QUITAN EL DOBLE DE VIDAS.",
		"ch_cuffed": "ESPOSAS INFINITAS",
		"ch_cuffed_desc": "UN DEALER ESPOSADO SIGUE ESPOSADO HASTA LA PRÓXIMA CARGA.",
		"md_health": "VIDAS",
		"md_health_desc": "VIDAS DE AMBOS LADOS AL INICIO DE UNA RONDA.\nUN CAMBIO SE VE DESDE LA PRÓXIMA RONDA.",
		"md_shells": "BALAS POR CARGA",
		"md_shells_desc": "CARGADAS Y DE FOGUEO MANTIENEN MÁS O MENOS LA MEZCLA DEL JUEGO.",
		"md_items": "OBJETOS POR CARGA",
		"md_items_desc": "PARA TI Y EL DEALER, TAMBIÉN EN LA PRIMERA RONDA.\n0 = SIN OBJETOS.",
		"pool_desc": "QUÉ OBJETOS PUEDEN SALIR DEL MALETÍN.\nSÍ = TAMBIÉN EN UN MODO DE JUEGO QUE NO TIENE ESE OBJETO.",
		"pool_small": "POOL DE OBJETOS DEMASIADO PEQUEÑO: SE USA EL DEL JUEGO.",
		"md_back": "BALA AL FONDO",
		"md_back_desc": "UN OBJETO PROPIO SOLO PARA TI: LA BALA DE LA RECÁMARA\nVA AL FONDO Y SUBE LA SIGUIENTE. CUÁNTAS VECES POR CARGA.",
		"md_back_use": "MANDAR LA BALA AL FONDO",
		"md_back_use_desc": "EN TU TURNO. EN EL JUEGO TAMBIÉN CON F2.",
		"md_back_box": "EN EL MALETÍN",
		"md_back_box_desc": "BALA AL FONDO COMO OBJETO DE VERDAD: SALE DEL\nMALETÍN, SOLO PARA TI. COMO MÁXIMO TANTAS A LA VEZ.",
		"box_desc": "MANDA AL FONDO EL CARTUCHO\nQUE HAY EN LA RECÁMARA.",
		"back_done": "BALA ENVIADA AL FONDO",
		"scores_note": "EL JUEGO SOLO SUBE PUNTUACIONES EN DOBLE O NADA.",
		"f1_close": "F1 = CERRAR",
		"close": "[ CERRAR ]",
		"live": "CARGADAS %d",
		"blank": "DE FOGUEO %d",
		"hud_yellow": "AMARILLO = EN LA RECÁMARA",
		"hud_gray": "GRIS = DESCONOCIDA",
		"hud_flipped": "EN LA RECÁMARA: INVERTIDA, DESCONOCIDA",
		"hud_duel": "DUELO",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "TRAMPAS",
		"hud_mod": "MODS",
		"hud_no_protect": "TRAMPAS DESACTIVADAS: FALTA LA PROTECCIÓN",
		"hud_hint": "F1 = MENÚ DE MODS",
		"hud_back": "F2 = BALA AL FONDO (QUEDAN %d)",
		"board_yes": "CLASIFICACIÓN: SÍ",
		"board_no": "CLASIFICACIÓN: NO",
		"mp_off": "EL MENÚ DE MODS ESTÁ DESACTIVADO EN MULTIJUGADOR",
		"beta_crash": "LÍMITE DE RENDER DE VUELTA A 2X: LA ÚLTIMA PARTIDA NO SE CERRÓ BIEN",
		"log_fallback": "REGISTRO: SIN PERMISO EN LA CARPETA DEL JUEGO, GUARDADO CON LOS AJUSTES",
		"graphics": "GRÁFICOS",
		"graphics_desc": "RESOLUCIÓN, ANTIALIASING, SOMBRAS, BRILLO, VSYNC, FPS.",
		"gfx_hint": "CLIC = SIGUIENTE VALOR - CLIC DERECHO = VALOR ANTERIOR",
		"tab_quality": "CALIDAD",
		"tab_details": "DETALLES",
		"tab_screen": "PANTALLA",
		"gfx_res": "RESOLUCIÓN 3D",
		"gfx_res_desc": "ORIGINAL = 960X540, NATIVA = TU PANTALLA. MÁS ALTA = EXIGENTE.",
		"gfx_ss": "SUPERMUESTREO",
		"gfx_ss_desc": "MULTIPLICA LA RESOLUCIÓN 3D HASTA EL LÍMITE. EXIGENTE.",
		"gfx_limit": "LÍMITE DE RENDER",
		"gfx_limit_desc": "2X = LÍMITE DEL MOTOR: 3D HASTA 2X TU PANTALLA POR LADO.\n4X-16X = BETA: HASTA 4-16 VECES, LUEGO SE REDUCE. MUY EXIGENTE.\nAPAGA ANTES MSAA/TAA O EL JUEGO PUEDE COLGARSE.",
		"gfx_upscale": "ESCALADO",
		"gfx_upscale_desc": "SOLO BAJO LA RESOLUCIÓN NATIVA. FSR 1.0 ES MÁS NÍTIDO.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "SUAVIZA LOS BORDES 3D. CUESTA MUCHO RENDIMIENTO.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "SUAVIZA BORDES. CASI NO CUESTA NADA, ALGO MÁS SUAVE.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "SUAVIZA BORDES Y PARPADEO. PUEDE EMBORRONAR EN MOVIMIENTO.",
		"gfx_filter": "FILTRO DE TEXTURAS",
		"gfx_filter_desc": "ORIGINAL = ASPECTO PIXELADO. ANISOTRÓPICO = NÍTIDO EN ÁNGULO.",
		"gfx_shadow_res": "RESOLUCIÓN DE SOMBRAS",
		"gfx_shadow_res_desc": "ORIGINAL = 4096. MENOS = MÁS TOSCA, MÁS = MÁS NÍTIDA.\nMÁS GASTA MEMORIA Y FPS. (MÁX) = LÍMITE DE TU GPU.",
		"gfx_shadow_filter": "FILTRO DE SOMBRAS",
		"gfx_shadow_filter_desc": "SUAVIZA LAS SOMBRAS. ORIGINAL = BAJO. ALTO/ULTRA PESAN MUCHO.",
		"gfx_bloom": "RESPLANDOR",
		"gfx_bloom_desc": "BRILLO SUAVE EN LAS LUCES FUERTES. NO ESTÁ EN EL ORIGINAL.",
		"gfx_retro": "FILTRO RETRO",
		"gfx_retro_desc": "LA REDUCCIÓN DE COLOR DEL JUEGO. NO = COLORES SUAVES.",
		"gfx_bright": "BRILLO",
		"gfx_bright_desc": "ESCENA 3D MÁS CLARA U OSCURA. MENÚS Y TEXTOS NO CAMBIAN.",
		"gfx_sharpen": "NITIDEZ",
		"gfx_sharpen_desc": "HACE MÁS NÍTIDA LA IMAGEN 3D. CASI NO CUESTA NADA.",
		"gfx_deband": "ANTI-BANDAS",
		"gfx_deband_desc": "SUAVIZA BANDAS DE COLOR EN ZONAS OSCURAS. MEJOR SIN RETRO.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "SÍ = SIN CORTES. NO = MÁS FPS, PERO LA IMAGEN PUEDE CORTARSE.\nADAPTATIVO = SOLO CORTA SI VA LENTO. RÁPIDO = MENOS RETRASO.",
		"gfx_fpslimit": "LÍMITE DE FPS",
		"gfx_fpslimit_desc": "LIMITA LOS FOTOGRAMAS: MENOS CALOR Y RUIDO DEL VENTILADOR.",
		"gfx_fps": "MOSTRAR FPS",
		"gfx_fps_desc": "MUESTRA FPS Y RESOLUCIÓN 3D DONDE ELIJAS.",
		"gfx_hud_pos": "PANEL DE BALAS",
		"gfx_hud_pos_desc": "DÓNDE APARECEN LAS BALAS Y LA LÍNEA DE CLASIFICACIÓN.",
		"gfx_reset": "[ RESTABLECER ]",
		"back": "[ VOLVER ]",
		"v_original": "ORIGINAL",
		"v_native": "NATIVA",
		"v_max": "MÁX",
		"v_beta": "BETA",
		"v_custom": "PERSONALIZADO",
		"v_on": "SÍ",
		"v_off": "NO",
		"v_random": "ALEATORIO",
		"v_use": "USAR",
		"v_not_in_pool": "NO ESTÁ EN EL POOL",
		"v_dealer_only": "SOLO EL DEALER",
		"v_you_only": "SOLO TÚ",
		"v_done": "HECHO",
		"v_your_turn": "SOLO EN TU TURNO",
		"v_in_game": "SOLO EN UNA PARTIDA",
		"v_not_now": "AHORA NO ES POSIBLE",
		"v_none_left": "NO QUEDAN EN ESTA CARGA",
		"v_no_protect": "SIN PROTECCIÓN",
		"v_bilinear": "BILINEAL",
		"v_trilinear": "TRILINEAL",
		"v_aniso": "ANISOTRÓPICO %dX",
		"v_hard": "DURO",
		"v_very_low": "MUY BAJO",
		"v_low": "BAJO",
		"v_medium": "MEDIO",
		"v_high": "ALTO",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTATIVO",
		"v_fast": "RÁPIDO",
		"v_top_left": "ARRIBA A LA IZQUIERDA",
		"v_top_center": "ARRIBA AL CENTRO",
		"v_top_right": "ARRIBA A LA DERECHA",
		"v_bottom_left": "ABAJO A LA IZQUIERDA",
		"v_bottom_center": "ABAJO AL CENTRO",
		"v_bottom_right": "ABAJO A LA DERECHA",
	},
	"ES": {
		"poem": "ZUMBA EL NEÓN. PARPADEA LA LUZ.\nEN LA MESA, EL REPARTIDOR. ENFRENTE: TÚ.\nROJO ES LA MUERTE, Y AZUL ES LA SUERTE -\nLO QUE HAY EN EL CAÑÓN, NADIE LO REVIERTE.",
		"question": "¿CÓMO QUIERES DARLE A TU PARTIDA\nUN TOQUE EXTRA?",
		"click": "[ HAZ CLIC ]",
		"title": "MENÚ DE MODS",
		"unofficial": "MOD NO OFICIAL DE FANS - NO ES DEL DESARROLLADOR DEL JUEGO",
		"credit": "MOD DE RHEINWOLF - JUEGO DE MIKE KLUBNIKA",
		"memory_aid": "AYUDA DE MEMORIA",
		"memory_aid_desc": "MUESTRA CUÁNTAS BALAS CARGADAS Y DE FOGUEO QUEDAN.\nLAS BALAS VISTAS CON TELÉFONO O LUPA SALEN EN COLOR.\nSOLO LO QUE TAMBIÉN PODRÍAS RECORDAR TÚ.",
		"cheat": "ORDEN DE LAS BALAS",
		"cheat_desc": "MUESTRA SIEMPRE EL ORDEN EXACTO DE TODAS LAS BALAS.\nYA NO SACAS {magnifier} NI {phone}:\nTUS OTROS OBJETOS SALEN MÁS. EL REPARTIDOR AÚN LOS SACA.",
		"duel": "EL REPARTIDOR LO SABE TODO",
		"duel_desc": "EL REPARTIDOR CONOCE CADA BALA. SOLO = HARDCORE.\nCON ORDEN DE LAS BALAS = DUELO DE IGUAL A IGUAL.\nEL REPARTIDOR YA NO SACA {magnifier} NI {phone}.",
		"size": "PANEL GRANDE",
		"size_desc": "DUPLICA EL PANEL DE BALAS.",
		"debug_log": "REGISTRO DE DEPURACIÓN",
		"debug_log_desc": "GUARDA AL INSTANTE LO QUE HACE EL MOD, FPS Y ERRORES\nEN BUCKSHOT_MODMENU.LOG (CARPETA MODS). HASTA 128 MB.",
		"cheats": "TRAMPAS",
		"cheats_desc": "ORDEN DE LAS BALAS, VIDAS, OBJETOS, ESCOPETA.",
		"mods": "MODS",
		"mods_desc": "EL REPARTIDOR LO SABE TODO, VIDAS, BALAS Y OBJETOS\nPOR CARGA, POOL DE OBJETOS, UN OBJETO PROPIO.",
		"n_on": "ACTIVOS: %d",
		"eff_open": "CLASIFICACIÓN ABIERTA",
		"eff_confirm": "HAZ CLIC OTRA VEZ PARA CONFIRMAR",
		"this_ok": "ESTA PARTIDA: CLASIFICACIÓN POSIBLE",
		"this_no": "ESTA PARTIDA: SIN CLASIFICACIÓN - %s",
		"this_void": "ESTA PARTIDA: TRAMPAS SIN EFECTO (FALTA LA PROTECCIÓN)",
		"next_ok": "PRÓXIMA PARTIDA: CLASIFICACIÓN POSIBLE",
		"next_no": "PRÓXIMA PARTIDA: SIN CLASIFICACIÓN - %s",
		"was_cheat": "HUBO UNA TRAMPA ACTIVA",
		"was_mod": "HUBO UN MOD ACTIVO",
		"on_cheat": "HAY UNA TRAMPA ACTIVA",
		"on_mod": "HAY UN MOD ACTIVO",
		"cm_note": "LAS TRAMPAS Y LOS MODS CUENTAN PARA TODA LA PARTIDA:\nSIN CLASIFICACIÓN NI LOGROS DE STEAM.",
		"tab_know": "CONOCIMIENTO",
		"tab_health": "VIDAS",
		"tab_items": "OBJETOS",
		"tab_gun": "ESCOPETA",
		"tab_rules": "REGLAS",
		"tab_pool": "POOL DE OBJETOS",
		"tab_custom": "OBJETOS PROPIOS",
		"ch_god": "INVULNERABLE",
		"ch_god_desc": "LOS DISPAROS Y LA MEDICINA CADUCADA NO TE QUITAN VIDAS.",
		"ch_refill": "RELLENAR VIDAS",
		"ch_refill_desc": "TUS VIDAS VUELVEN AL MÁXIMO. EN TU TURNO.",
		"ch_dealer1": "REPARTIDOR A 1 VIDA",
		"ch_dealer1_desc": "EL REPARTIDOR BAJA A 1 VIDA. EN TU TURNO.",
		"ch_item": "ELEGIR OBJETO",
		"ch_item_desc": "CADA OBJETO QUE SACAS DEL MALETÍN ES ESTE.\nTIENE QUE ESTAR EN EL POOL DE OBJETOS (VER MODS).",
		"ch_items_n": "TUS OBJETOS POR CARGA",
		"ch_items_n_desc": "CUÁNTOS OBJETOS SACAS. EL REPARTIDOR MANTIENE SU NÚMERO.",
		"ch_flip": "INVERTIR BALA EN LA RECÁMARA",
		"ch_flip_desc": "LA CARGADA PASA A SER DE FOGUEO Y AL REVÉS. EN TU TURNO.",
		"ch_double": "DAÑO DOBLE",
		"ch_double_desc": "TUS DISPAROS AL REPARTIDOR LE QUITAN EL DOBLE DE VIDAS.",
		"ch_cuffed": "ESPOSAS INFINITAS",
		"ch_cuffed_desc": "UN REPARTIDOR ESPOSADO SIGUE ESPOSADO HASTA LA PRÓXIMA CARGA.",
		"md_health": "VIDAS",
		"md_health_desc": "VIDAS DE AMBOS LADOS AL INICIO DE UNA RONDA.\nUN CAMBIO SE VE DESDE LA PRÓXIMA RONDA.",
		"md_shells": "BALAS POR CARGA",
		"md_shells_desc": "CARGADAS Y DE FOGUEO MANTIENEN MÁS O MENOS LA MEZCLA DEL JUEGO.",
		"md_items": "OBJETOS POR CARGA",
		"md_items_desc": "PARA TI Y EL REPARTIDOR, TAMBIÉN EN LA PRIMERA RONDA.\n0 = SIN OBJETOS.",
		"pool_desc": "QUÉ OBJETOS PUEDEN SALIR DEL MALETÍN.\nSÍ = TAMBIÉN EN UN MODO DE JUEGO QUE NO TIENE ESE OBJETO.",
		"pool_small": "POOL DE OBJETOS DEMASIADO PEQUEÑO: SE USA EL DEL JUEGO.",
		"md_back": "BALA AL FONDO",
		"md_back_desc": "UN OBJETO PROPIO SOLO PARA TI: LA BALA DE LA RECÁMARA\nVA AL FONDO Y SUBE LA SIGUIENTE. CUÁNTAS VECES POR CARGA.",
		"md_back_use": "MANDAR LA BALA AL FONDO",
		"md_back_use_desc": "EN TU TURNO. EN EL JUEGO TAMBIÉN CON F2.",
		"md_back_box": "EN EL MALETÍN",
		"md_back_box_desc": "BALA AL FONDO COMO OBJETO DE VERDAD: SALE DEL\nMALETÍN, SOLO PARA TI. COMO MÁXIMO TANTAS A LA VEZ.",
		"box_desc": "MANDA AL FONDO EL CARTUCHO\nDE LA RECÁMARA.",
		"back_done": "BALA ENVIADA AL FONDO",
		"scores_note": "EL JUEGO SOLO SUBE PUNTUACIONES EN DOBLE O NADA.",
		"f1_close": "F1 = CERRAR",
		"close": "[ CERRAR ]",
		"live": "CARGADAS %d",
		"blank": "DE FOGUEO %d",
		"hud_yellow": "AMARILLO = EN LA RECÁMARA",
		"hud_gray": "GRIS = DESCONOCIDA",
		"hud_flipped": "EN LA RECÁMARA: INVERTIDA, DESCONOCIDA",
		"hud_duel": "DUELO",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "TRAMPAS",
		"hud_mod": "MODS",
		"hud_no_protect": "TRAMPAS DESACTIVADAS: FALTA LA PROTECCIÓN",
		"hud_hint": "F1 = MENÚ DE MODS",
		"hud_back": "F2 = BALA AL FONDO (QUEDAN %d)",
		"board_yes": "CLASIFICACIÓN: SÍ",
		"board_no": "CLASIFICACIÓN: NO",
		"mp_off": "EL MENÚ DE MODS ESTÁ DESACTIVADO EN MULTIJUGADOR",
		"beta_crash": "LÍMITE DE RENDER DE VUELTA A 2X: LA ÚLTIMA PARTIDA NO SE CERRÓ BIEN",
		"log_fallback": "REGISTRO: SIN PERMISO EN LA CARPETA DEL JUEGO, GUARDADO CON LOS AJUSTES",
		"graphics": "GRÁFICOS",
		"graphics_desc": "RESOLUCIÓN, ANTIALIASING, SOMBRAS, BRILLO, VSYNC, FPS.",
		"gfx_hint": "CLIC = SIGUIENTE VALOR - CLIC DERECHO = VALOR ANTERIOR",
		"tab_quality": "CALIDAD",
		"tab_details": "DETALLES",
		"tab_screen": "PANTALLA",
		"gfx_res": "RESOLUCIÓN 3D",
		"gfx_res_desc": "ORIGINAL = 960X540, NATIVA = TU PANTALLA. MÁS ALTA = EXIGENTE.",
		"gfx_ss": "SUPERMUESTREO",
		"gfx_ss_desc": "MULTIPLICA LA RESOLUCIÓN 3D HASTA EL LÍMITE. EXIGENTE.",
		"gfx_limit": "LÍMITE DE RENDER",
		"gfx_limit_desc": "2X = LÍMITE DEL MOTOR: 3D HASTA 2X TU PANTALLA POR LADO.\n4X-16X = BETA: HASTA 4-16 VECES, LUEGO SE REDUCE. MUY EXIGENTE.\nAPAGA ANTES MSAA/TAA O EL JUEGO PUEDE COLGARSE.",
		"gfx_upscale": "ESCALADO",
		"gfx_upscale_desc": "SOLO BAJO LA RESOLUCIÓN NATIVA. FSR 1.0 ES MÁS NÍTIDO.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "SUAVIZA LOS BORDES 3D. CUESTA MUCHO RENDIMIENTO.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "SUAVIZA BORDES. CASI NO CUESTA NADA, ALGO MÁS SUAVE.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "SUAVIZA BORDES Y PARPADEO. PUEDE EMBORRONAR EN MOVIMIENTO.",
		"gfx_filter": "FILTRO DE TEXTURAS",
		"gfx_filter_desc": "ORIGINAL = ASPECTO PIXELADO. ANISOTRÓPICO = NÍTIDO EN ÁNGULO.",
		"gfx_shadow_res": "RESOLUCIÓN DE SOMBRAS",
		"gfx_shadow_res_desc": "ORIGINAL = 4096. MENOS = MÁS TOSCA, MÁS = MÁS NÍTIDA.\nMÁS GASTA MEMORIA Y FPS. (MÁX) = LÍMITE DE TU GPU.",
		"gfx_shadow_filter": "FILTRO DE SOMBRAS",
		"gfx_shadow_filter_desc": "SUAVIZA LAS SOMBRAS. ORIGINAL = BAJO. ALTO/ULTRA PESAN MUCHO.",
		"gfx_bloom": "RESPLANDOR",
		"gfx_bloom_desc": "BRILLO SUAVE EN LAS LUCES FUERTES. NO ESTÁ EN EL ORIGINAL.",
		"gfx_retro": "FILTRO RETRO",
		"gfx_retro_desc": "LA REDUCCIÓN DE COLOR DEL JUEGO. NO = COLORES SUAVES.",
		"gfx_bright": "BRILLO",
		"gfx_bright_desc": "ESCENA 3D MÁS CLARA U OSCURA. MENÚS Y TEXTOS NO CAMBIAN.",
		"gfx_sharpen": "NITIDEZ",
		"gfx_sharpen_desc": "HACE MÁS NÍTIDA LA IMAGEN 3D. CASI NO CUESTA NADA.",
		"gfx_deband": "ANTI-BANDAS",
		"gfx_deband_desc": "SUAVIZA BANDAS DE COLOR EN ZONAS OSCURAS. MEJOR SIN RETRO.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "SÍ = SIN CORTES. NO = MÁS FPS, PERO LA IMAGEN PUEDE CORTARSE.\nADAPTATIVO = SOLO CORTA SI VA LENTO. RÁPIDO = MENOS RETRASO.",
		"gfx_fpslimit": "LÍMITE DE FPS",
		"gfx_fpslimit_desc": "LIMITA LOS FOTOGRAMAS: MENOS CALOR Y RUIDO DEL VENTILADOR.",
		"gfx_fps": "MOSTRAR FPS",
		"gfx_fps_desc": "MUESTRA FPS Y RESOLUCIÓN 3D DONDE ELIJAS.",
		"gfx_hud_pos": "PANEL DE BALAS",
		"gfx_hud_pos_desc": "DÓNDE APARECEN LAS BALAS Y LA LÍNEA DE CLASIFICACIÓN.",
		"gfx_reset": "[ RESTABLECER ]",
		"back": "[ VOLVER ]",
		"v_original": "ORIGINAL",
		"v_native": "NATIVA",
		"v_max": "MÁX",
		"v_beta": "BETA",
		"v_custom": "PERSONALIZADO",
		"v_on": "SÍ",
		"v_off": "NO",
		"v_random": "ALEATORIO",
		"v_use": "USAR",
		"v_not_in_pool": "NO ESTÁ EN EL POOL",
		"v_dealer_only": "SOLO EL REPARTIDOR",
		"v_you_only": "SOLO TÚ",
		"v_done": "HECHO",
		"v_your_turn": "SOLO EN TU TURNO",
		"v_in_game": "SOLO EN UNA PARTIDA",
		"v_not_now": "AHORA NO ES POSIBLE",
		"v_none_left": "NO QUEDAN EN ESTA CARGA",
		"v_no_protect": "SIN PROTECCIÓN",
		"v_bilinear": "BILINEAL",
		"v_trilinear": "TRILINEAL",
		"v_aniso": "ANISOTRÓPICO %dX",
		"v_hard": "DURO",
		"v_very_low": "MUY BAJO",
		"v_low": "BAJO",
		"v_medium": "MEDIO",
		"v_high": "ALTO",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTATIVO",
		"v_fast": "RÁPIDO",
		"v_top_left": "ARRIBA A LA IZQUIERDA",
		"v_top_center": "ARRIBA AL CENTRO",
		"v_top_right": "ARRIBA A LA DERECHA",
		"v_bottom_left": "ABAJO A LA IZQUIERDA",
		"v_bottom_center": "ABAJO AL CENTRO",
		"v_bottom_right": "ABAJO A LA DERECHA",
	},
	"FR": {
		"poem": "LE NÉON BOURDONNE. LA PORTE EST CLOSE.\nÀ LA TABLE, LE DONNEUR. EN FACE : TOI. ON OSE ?\nLE ROUGE, C'EST LA MORT, ET LE BLEU, LA CHANCE -\nCE QUI EST DANS LE CANON, NUL N'EN CHANGE LA SENTENCE.",
		"question": "COMMENT VEUX-TU PIMENTER\nTA PARTIE ?",
		"click": "[ CLIQUER ]",
		"title": "MENU MOD",
		"unofficial": "MOD DE FAN NON OFFICIEL - PAS DU DÉVELOPPEUR DU JEU",
		"credit": "MOD DE RHEINWOLF - JEU DE MIKE KLUBNIKA",
		"memory_aid": "AIDE-MÉMOIRE",
		"memory_aid_desc": "MONTRE COMBIEN DE CARTOUCHES RÉELLES ET INERTES IL RESTE.\nCARTOUCHES VUES AU TÉLÉPHONE OU À LA LOUPE : EN COULEUR.\nSEULEMENT CE QUE TU POURRAIS RETENIR TOI-MÊME.",
		"cheat": "ORDRE DES CARTOUCHES",
		"cheat_desc": "AFFICHE EN PERMANENCE L'ORDRE EXACT DE TOUTES LES CARTOUCHES.\n{magnifier} ET {phone} : TU N'EN TIRES PLUS.\nTES AUTRES OBJETS SORTENT PLUS. LE DONNEUR EN TIRE ENCORE.",
		"duel": "LE DONNEUR SAIT TOUT",
		"duel_desc": "LE DONNEUR CONNAÎT CHAQUE CARTOUCHE. SEUL = HARDCORE.\nAVEC ORDRE DES CARTOUCHES = DUEL À ARMES ÉGALES.\n{magnifier} ET {phone} : LE DONNEUR N'EN TIRE PLUS.",
		"size": "GRAND AFFICHAGE",
		"size_desc": "DOUBLE LA TAILLE DE L'AFFICHAGE DES CARTOUCHES.",
		"debug_log": "JOURNAL DE DÉBOGAGE",
		"debug_log_desc": "ÉCRIT EN DIRECT CE QUE FAIT LE MOD, FPS ET ERREURS\nDANS BUCKSHOT_MODMENU.LOG DU DOSSIER MODS. 128 MO MAX.",
		"cheats": "TRICHES",
		"cheats_desc": "ORDRE DES CARTOUCHES, VIES, OBJETS, FUSIL.",
		"mods": "MODS",
		"mods_desc": "LE DONNEUR SAIT TOUT, VIES, CARTOUCHES ET OBJETS\nPAR CHARGEMENT, RÉSERVE D'OBJETS, UN OBJET PERSO.",
		"n_on": "ACTIFS : %d",
		"eff_open": "CLASSEMENT OUVERT",
		"eff_confirm": "CLIQUE ENCORE POUR CONFIRMER",
		"this_ok": "CETTE PARTIE : CLASSEMENT POSSIBLE",
		"this_no": "CETTE PARTIE : PAS DE CLASSEMENT - %s",
		"this_void": "CETTE PARTIE : TRICHES INACTIVES (PAS DE PROTECTION)",
		"next_ok": "PROCHAINE PARTIE : CLASSEMENT POSSIBLE",
		"next_no": "PROCHAINE PARTIE : PAS DE CLASSEMENT - %s",
		"was_cheat": "UNE TRICHE ÉTAIT ACTIVE",
		"was_mod": "UN MOD ÉTAIT ACTIF",
		"on_cheat": "UNE TRICHE EST ACTIVE",
		"on_mod": "UN MOD EST ACTIF",
		"cm_note": "TRICHES ET MODS COMPTENT POUR TOUTE LA PARTIE :\nPAS DE CLASSEMENT, PAS DE SUCCÈS STEAM.",
		"tab_know": "SAVOIR",
		"tab_health": "VIES",
		"tab_items": "OBJETS",
		"tab_gun": "FUSIL",
		"tab_rules": "RÈGLES",
		"tab_pool": "RÉSERVE D'OBJETS",
		"tab_custom": "OBJETS PERSO",
		"ch_god": "INVULNÉRABLE",
		"ch_god_desc": "LES TIRS ET LE MÉDICAMENT PÉRIMÉ NE TE COÛTENT AUCUNE VIE.",
		"ch_refill": "RESTAURER LES VIES",
		"ch_refill_desc": "TES VIES REVIENNENT AU MAXIMUM. À TON TOUR.",
		"ch_dealer1": "DONNEUR À 1 VIE",
		"ch_dealer1_desc": "LE DONNEUR TOMBE À 1 VIE. À TON TOUR.",
		"ch_item": "CHOISIR L'OBJET",
		"ch_item_desc": "CHAQUE OBJET QUE TU TIRES DE LA MALLETTE EST CELUI-CI.\nIL DOIT ÊTRE DANS LA RÉSERVE D'OBJETS (VOIR MODS).",
		"ch_items_n": "TES OBJETS PAR CHARGEMENT",
		"ch_items_n_desc": "COMBIEN D'OBJETS TU TIRES. LE DONNEUR GARDE SON NOMBRE.",
		"ch_flip": "INVERSER LA CARTOUCHE CHAMBRÉE",
		"ch_flip_desc": "RÉELLE DEVIENT INERTE, INERTE DEVIENT RÉELLE. À TON TOUR.",
		"ch_double": "DÉGÂTS DOUBLES",
		"ch_double_desc": "TES TIRS SUR LE DONNEUR LUI ENLÈVENT DEUX FOIS PLUS DE VIES.",
		"ch_cuffed": "MENOTTES SANS FIN",
		"ch_cuffed_desc": "UN DONNEUR MENOTTÉ LE RESTE JUSQU'AU PROCHAIN CHARGEMENT.",
		"md_health": "VIES",
		"md_health_desc": "VIES DES DEUX CÔTÉS AU DÉBUT D'UNE MANCHE.\nUN CHANGEMENT S'APPLIQUE DÈS LA MANCHE SUIVANTE.",
		"md_shells": "CARTOUCHES PAR CHARGEMENT",
		"md_shells_desc": "RÉELLES ET INERTES GARDENT À PEU PRÈS LE MÉLANGE DU JEU.",
		"md_items": "OBJETS PAR CHARGEMENT",
		"md_items_desc": "POUR TOI ET LE DONNEUR, AUSSI À LA PREMIÈRE MANCHE.\n0 = AUCUN OBJET.",
		"pool_desc": "QUELS OBJETS PEUVENT SORTIR DE LA MALLETTE.\nOUI = AUSSI DANS UN MODE DE JEU QUI EXCLUT L'OBJET.",
		"pool_small": "RÉSERVE D'OBJETS TROP PETITE : CELLE DU JEU EST UTILISÉE.",
		"md_back": "CARTOUCHE AU FOND",
		"md_back_desc": "UN OBJET PERSO POUR TOI SEUL : LA CARTOUCHE CHAMBRÉE\nPASSE AU FOND, LA SUIVANTE MONTE. NOMBRE PAR CHARGEMENT.",
		"md_back_use": "ENVOYER LA CARTOUCHE AU FOND",
		"md_back_use_desc": "À TON TOUR. EN JEU AUSSI AVEC F2.",
		"md_back_box": "DANS LA MALLETTE",
		"md_back_box_desc": "CARTOUCHE AU FOND COMME VRAI OBJET : ELLE SORT DE LA\nMALLETTE, POUR TOI SEUL. AU PLUS CE NOMBRE À LA FOIS.",
		"box_desc": "ENVOIE AU FOND LA CARTOUCHE\nQUI EST DANS LA CHAMBRE.",
		"back_done": "CARTOUCHE ENVOYÉE AU FOND",
		"scores_note": "LE JEU N'ENVOIE LES SCORES QU'EN QUITTE OU DOUBLE.",
		"f1_close": "F1 = FERMER",
		"close": "[ FERMER ]",
		"live": "RÉELLES %d",
		"blank": "INERTES %d",
		"hud_yellow": "JAUNE = DANS LA CHAMBRE",
		"hud_gray": "GRIS = INCONNUE",
		"hud_flipped": "CHAMBRE : INVERSÉE, INCONNUE",
		"hud_duel": "DUEL",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "TRICHES",
		"hud_mod": "MODS",
		"hud_no_protect": "TRICHES OFF : PAS DE PROTECTION DU CLASSEMENT",
		"hud_hint": "F1 = MENU MOD",
		"hud_back": "F2 = CARTOUCHE AU FOND (ENCORE %d)",
		"board_yes": "CLASSEMENT : OUI",
		"board_no": "CLASSEMENT : NON",
		"mp_off": "LE MENU MOD EST DÉSACTIVÉ EN MULTIJOUEUR",
		"beta_crash": "LIMITE DE RENDU REMISE À 2X : LA DERNIÈRE PARTIE NE S'EST PAS BIEN TERMINÉE",
		"log_fallback": "JOURNAL : DOSSIER DU JEU PROTÉGÉ EN ÉCRITURE, ENREGISTRÉ AVEC LES PARAMÈTRES",
		"graphics": "GRAPHISMES",
		"graphics_desc": "RÉSOLUTION, ANTICRÉNELAGE, OMBRES, LUMINOSITÉ, VSYNC, FPS.",
		"gfx_hint": "CLIC = VALEUR SUIVANTE - CLIC DROIT = VALEUR PRÉCÉDENTE",
		"tab_quality": "QUALITÉ",
		"tab_details": "DÉTAILS",
		"tab_screen": "ÉCRAN",
		"gfx_res": "RÉSOLUTION 3D",
		"gfx_res_desc": "ORIGINAL = 960X540, NATIVE = TON ÉCRAN. PLUS HAUT = LOURD.",
		"gfx_ss": "SURÉCHANTILLONNAGE",
		"gfx_ss_desc": "MULTIPLIE LA RÉSOLUTION 3D JUSQU'À LA LIMITE DE RENDU. LOURD.",
		"gfx_limit": "LIMITE DE RENDU",
		"gfx_limit_desc": "2X = LIMITE DU MOTEUR : 3D JUSQU'À 2X TON ÉCRAN PAR CÔTÉ.\n4X-16X = BÊTA : JUSQU'À 4-16 FOIS, PUIS RÉDUIT. TRÈS LOURD.\nCOUPE MSAA/TAA AVANT, OU LE JEU PEUT SE FIGER.",
		"gfx_upscale": "MISE À L'ÉCHELLE",
		"gfx_upscale_desc": "SEULEMENT SOUS LA RÉSOLUTION NATIVE. FSR 1.0 EST PLUS NET.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "LISSE LES BORDS 3D. TRÈS GOURMAND.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "LISSE LES BORDS. PRESQUE GRATUIT, UN PEU PLUS FLOU.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "LISSE LES BORDS ET LE SCINTILLEMENT. PEUT BAVER EN MOUVEMENT.",
		"gfx_filter": "FILTRE DE TEXTURES",
		"gfx_filter_desc": "ORIGINAL = ASPECT PIXELISÉ. ANISOTROPE = NET MÊME EN BIAIS.",
		"gfx_shadow_res": "RÉSOLUTION DES OMBRES",
		"gfx_shadow_res_desc": "ORIGINAL = 4096. MOINS = PLUS GROSSIER, PLUS = PLUS NET.\nPLUS COÛTE MÉMOIRE ET FPS. (MAX) = LIMITE DE TON GPU.",
		"gfx_shadow_filter": "FILTRE DES OMBRES",
		"gfx_shadow_filter_desc": "BORDS D'OMBRE DOUX. ORIGINAL = BAS. HAUT/ULTRA TRÈS LOURDS.",
		"gfx_bloom": "BLOOM",
		"gfx_bloom_desc": "UN HALO DOUX AUTOUR DES LUMIÈRES. PAS DANS LE LOOK ORIGINAL.",
		"gfx_retro": "FILTRE RÉTRO",
		"gfx_retro_desc": "LA RÉDUCTION DES COULEURS DU JEU. NON = COULEURS DOUCES.",
		"gfx_bright": "LUMINOSITÉ",
		"gfx_bright_desc": "SCÈNE 3D PLUS CLAIRE OU PLUS SOMBRE. MENUS ET TEXTES INCHANGÉS.",
		"gfx_sharpen": "NETTETÉ",
		"gfx_sharpen_desc": "REND L'IMAGE 3D PLUS NETTE. PRESQUE GRATUIT.",
		"gfx_deband": "ANTI-BANDES",
		"gfx_deband_desc": "LISSE LES PALIERS DE COULEUR DANS LE SOMBRE. MIEUX SANS RÉTRO.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "OUI = SANS DÉCHIRURE. NON = PLUS DE FPS, DÉCHIRURES POSSIBLES.\nADAPTATIF = DÉCHIRE SEULEMENT SI LENT. RAPIDE = MOINS DE DÉLAI.",
		"gfx_fpslimit": "LIMITE FPS",
		"gfx_fpslimit_desc": "PLAFONNE LES IMAGES/S : MOINS DE CHALEUR ET DE BRUIT.",
		"gfx_fps": "AFFICHAGE FPS",
		"gfx_fps_desc": "AFFICHE LES FPS ET LA RÉSOLUTION 3D À L'ENDROIT CHOISI.",
		"gfx_hud_pos": "AFFICHAGE DES CARTOUCHES",
		"gfx_hud_pos_desc": "OÙ S'AFFICHENT LES CARTOUCHES ET LA LIGNE DU CLASSEMENT.",
		"gfx_reset": "[ RÉINITIALISER ]",
		"back": "[ RETOUR ]",
		"v_original": "ORIGINAL",
		"v_native": "NATIVE",
		"v_max": "MAX",
		"v_beta": "BÊTA",
		"v_custom": "PERSONNALISÉ",
		"v_on": "OUI",
		"v_off": "NON",
		"v_random": "ALÉATOIRE",
		"v_use": "UTILISER",
		"v_not_in_pool": "PAS DANS LA RÉSERVE",
		"v_dealer_only": "DONNEUR SEULEMENT",
		"v_you_only": "TOI SEULEMENT",
		"v_done": "FAIT",
		"v_your_turn": "SEULEMENT À TON TOUR",
		"v_in_game": "SEULEMENT EN PARTIE",
		"v_not_now": "IMPOSSIBLE MAINTENANT",
		"v_none_left": "ÉPUISÉ POUR CE CHARGEMENT",
		"v_no_protect": "PAS DE PROTECTION",
		"v_bilinear": "BILINÉAIRE",
		"v_trilinear": "TRILINÉAIRE",
		"v_aniso": "ANISOTROPE %dX",
		"v_hard": "DUR",
		"v_very_low": "TRÈS BAS",
		"v_low": "BAS",
		"v_medium": "MOYEN",
		"v_high": "HAUT",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTATIF",
		"v_fast": "RAPIDE",
		"v_top_left": "EN HAUT À GAUCHE",
		"v_top_center": "EN HAUT AU CENTRE",
		"v_top_right": "EN HAUT À DROITE",
		"v_bottom_left": "EN BAS À GAUCHE",
		"v_bottom_center": "EN BAS AU CENTRE",
		"v_bottom_right": "EN BAS À DROITE",
	},
	"IT": {
		"poem": "RONZA IL NEON. LA PORTA NON SI APRE PIÙ.\nAL TAVOLO, IL BANCO. DI FRONTE: TU.\nIL ROSSO È LA MORTE, IL BLU LA SORTE -\nQUEL CHE È IN CANNA, NESSUNO LO RIPORTA.",
		"question": "COME VUOI DARE AL TUO GIOCO\nUNA SCOSSA IN PIÙ?",
		"click": "[ CLICCA ]",
		"title": "MENU MOD",
		"unofficial": "MOD NON UFFICIALE DI UN FAN - NON DELLO SVILUPPATORE DEL GIOCO",
		"credit": "MOD DI RHEINWOLF - GIOCO DI MIKE KLUBNIKA",
		"memory_aid": "PROMEMORIA",
		"memory_aid_desc": "MOSTRA QUANTI COLPI VERI E A SALVE RESTANO.\nI COLPI VISTI CON TELEFONO O LENTE SONO COLORATI.\nSOLO CIÒ CHE POTRESTI RICORDARE ANCHE TU.",
		"cheat": "ORDINE DEI COLPI",
		"cheat_desc": "MOSTRA SEMPRE L'ORDINE ESATTO DI TUTTI I COLPI.\nNON PESCHI PIÙ {magnifier} NÉ {phone}:\nGLI ALTRI OGGETTI ESCONO PIÙ SPESSO. IL BANCO LI PESCA.",
		"duel": "IL BANCO SA TUTTO",
		"duel_desc": "IL BANCO CONOSCE OGNI COLPO. DA SOLO = HARDCORE.\nCON ORDINE DEI COLPI = DUELLO ALLA PARI.\nIL BANCO NON PESCA PIÙ {magnifier}\nNÉ {phone}.",
		"size": "INDICATORE GRANDE",
		"size_desc": "RADDOPPIA L'INDICATORE COLPI.",
		"debug_log": "LOG DI DEBUG",
		"debug_log_desc": "SCRIVE IN TEMPO REALE COSA FA LA MOD, FPS ED ERRORI\nIN BUCKSHOT_MODMENU.LOG (CARTELLA MODS). FINO A 128 MB.",
		"cheats": "TRUCCHI",
		"cheats_desc": "ORDINE DEI COLPI, VITE, OGGETTI, FUCILE.",
		"mods": "MOD",
		"mods_desc": "IL BANCO SA TUTTO, VITE, COLPI E OGGETTI PER CARICAMENTO,\nPOOL DI OGGETTI, UN OGGETTO PROPRIO.",
		"n_on": "ATTIVI: %d",
		"eff_open": "CLASSIFICA APERTA",
		"eff_confirm": "CLICCA ANCORA PER CONFERMARE",
		"this_ok": "QUESTA PARTITA: CLASSIFICA POSSIBILE",
		"this_no": "QUESTA PARTITA: NIENTE CLASSIFICA - %s",
		"this_void": "QUESTA PARTITA: TRUCCHI INATTIVI (MANCA LA PROTEZIONE)",
		"next_ok": "PROSSIMA PARTITA: CLASSIFICA POSSIBILE",
		"next_no": "PROSSIMA PARTITA: NIENTE CLASSIFICA - %s",
		"was_cheat": "UN TRUCCO ERA ATTIVO",
		"was_mod": "UNA MOD ERA ATTIVA",
		"on_cheat": "UN TRUCCO È ATTIVO",
		"on_mod": "UNA MOD È ATTIVA",
		"cm_note": "TRUCCHI E MOD VALGONO PER TUTTA LA PARTITA:\nNIENTE CLASSIFICA, NIENTE OBIETTIVI STEAM.",
		"tab_know": "CONOSCENZA",
		"tab_health": "VITE",
		"tab_items": "OGGETTI",
		"tab_gun": "FUCILE",
		"tab_rules": "REGOLE",
		"tab_pool": "POOL DI OGGETTI",
		"tab_custom": "OGGETTI PROPRI",
		"ch_god": "INVULNERABILE",
		"ch_god_desc": "I COLPI E LA MEDICINA SCADUTA NON TI TOLGONO VITE.",
		"ch_refill": "RICARICA VITE",
		"ch_refill_desc": "LE TUE VITE TORNANO AL MASSIMO. NEL TUO TURNO.",
		"ch_dealer1": "BANCO A 1 VITA",
		"ch_dealer1_desc": "IL BANCO SCENDE A 1 VITA. NEL TUO TURNO.",
		"ch_item": "SCEGLI OGGETTO",
		"ch_item_desc": "OGNI OGGETTO CHE PESCHI DALLA VALIGETTA È QUESTO.\nDEVE ESSERE NEL POOL DI OGGETTI (VEDI MOD).",
		"ch_items_n": "I TUOI OGGETTI PER CARICAMENTO",
		"ch_items_n_desc": "QUANTI OGGETTI PESCHI. IL BANCO MANTIENE IL SUO NUMERO.",
		"ch_flip": "INVERTI IL COLPO IN CANNA",
		"ch_flip_desc": "VERO DIVENTA A SALVE, A SALVE DIVENTA VERO. NEL TUO TURNO.",
		"ch_double": "DANNO DOPPIO",
		"ch_double_desc": "I TUOI COLPI AL BANCO GLI TOLGONO IL DOPPIO DELLE VITE.",
		"ch_cuffed": "MANETTE INFINITE",
		"ch_cuffed_desc": "IL BANCO AMMANETTATO RESTA COSÌ FINO AL PROSSIMO CARICAMENTO.",
		"md_health": "VITE",
		"md_health_desc": "VITE DI ENTRAMBI ALL'INIZIO DI UN ROUND.\nUNA MODIFICA VALE DAL ROUND SUCCESSIVO.",
		"md_shells": "COLPI PER CARICAMENTO",
		"md_shells_desc": "VERI E A SALVE MANTENGONO CIRCA IL MIX DEL GIOCO.",
		"md_items": "OGGETTI PER CARICAMENTO",
		"md_items_desc": "PER TE E IL BANCO, ANCHE NEL PRIMO ROUND.\n0 = NESSUN OGGETTO.",
		"pool_desc": "QUALI OGGETTI POSSONO USCIRE DALLA VALIGETTA.\nSÌ = ANCHE IN UNA MODALITÀ CHE ESCLUDE L'OGGETTO.",
		"pool_small": "POOL DI OGGETTI TROPPO PICCOLO: SI USA QUELLO DEL GIOCO.",
		"md_back": "COLPO IN FONDO",
		"md_back_desc": "UN OGGETTO PROPRIO SOLO PER TE: IL COLPO IN CANNA VA\nIN FONDO, SALE IL SEGUENTE. QUANTE VOLTE PER CARICAMENTO.",
		"md_back_use": "MANDA IL COLPO IN FONDO",
		"md_back_use_desc": "NEL TUO TURNO. IN GIOCO ANCHE CON F2.",
		"md_back_box": "NELLA VALIGETTA",
		"md_back_box_desc": "COLPO IN FONDO COME VERO OGGETTO: ESCE DALLA\nVALIGETTA, SOLO PER TE. AL MASSIMO TANTI ALLA VOLTA.",
		"box_desc": "MANDA IN FONDO IL PROIETTILE\nPRESENTE IN CANNA.",
		"back_done": "COLPO MANDATO IN FONDO",
		"scores_note": "IL GIOCO CARICA I PUNTEGGI SOLO IN LASCIA O RADDOPPIA.",
		"f1_close": "F1 = CHIUDI",
		"close": "[ CHIUDI ]",
		"live": "VERI %d",
		"blank": "A SALVE %d",
		"hud_yellow": "GIALLO = IN CANNA",
		"hud_gray": "GRIGIO = SCONOSCIUTO",
		"hud_flipped": "IN CANNA: INVERTITO, SCONOSCIUTO",
		"hud_duel": "DUELLO",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "TRUCCHI",
		"hud_mod": "MOD",
		"hud_no_protect": "TRUCCHI OFF: MANCA LA PROTEZIONE CLASSIFICA",
		"hud_hint": "F1 = MENU MOD",
		"hud_back": "F2 = COLPO IN FONDO (ANCORA %d)",
		"board_yes": "CLASSIFICA: SÌ",
		"board_no": "CLASSIFICA: NO",
		"mp_off": "IL MENU MOD È DISATTIVATO IN MULTIGIOCATORE",
		"beta_crash": "LIMITE DI RENDERING TORNATO A 2X: L'ULTIMA PARTITA NON SI È CHIUSA BENE",
		"log_fallback": "LOG DI DEBUG: CARTELLA DEL GIOCO NON SCRIVIBILE, SALVATO CON LE IMPOSTAZIONI",
		"graphics": "GRAFICA",
		"graphics_desc": "RISOLUZIONE, ANTI-ALIASING, OMBRE, LUMINOSITÀ, VSYNC, FPS.",
		"gfx_hint": "CLIC = VALORE SUCCESSIVO - CLIC DESTRO = VALORE PRECEDENTE",
		"tab_quality": "QUALITÀ",
		"tab_details": "DETTAGLI",
		"tab_screen": "SCHERMO",
		"gfx_res": "RISOLUZIONE 3D",
		"gfx_res_desc": "ORIGINALE = 960X540, NATIVA = IL TUO SCHERMO. OLTRE = PESANTE.",
		"gfx_ss": "SUPERSAMPLING",
		"gfx_ss_desc": "MOLTIPLICA LA RISOLUZIONE 3D FINO AL LIMITE DI RENDER. PESANTE.",
		"gfx_limit": "LIMITE DI RENDERING",
		"gfx_limit_desc": "2X = LIMITE DEL MOTORE: 3D FINO A 2X IL TUO SCHERMO PER LATO.\n4X-16X = BETA: FINO A 4-16 VOLTE, POI RIDOTTO. MOLTO PESANTE.\nPRIMA SPEGNI MSAA/TAA, O IL GIOCO PUÒ BLOCCARSI.",
		"gfx_upscale": "UPSCALING",
		"gfx_upscale_desc": "SOLO SOTTO LA RISOLUZIONE NATIVA. FSR 1.0 È PIÙ NITIDO.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "AMMORBIDISCE I BORDI 3D. COSTA MOLTE PRESTAZIONI.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "AMMORBIDISCE I BORDI. QUASI GRATIS, UN PO' PIÙ MORBIDO.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "AMMORBIDISCE BORDI E SFARFALLIO. PUÒ SBAVARE IN MOVIMENTO.",
		"gfx_filter": "FILTRO TEXTURE",
		"gfx_filter_desc": "ORIGINALE = LOOK PIXELATO. ANISOTROPICO = NITIDO ANCHE DI LATO.",
		"gfx_shadow_res": "RISOLUZIONE OMBRE",
		"gfx_shadow_res_desc": "ORIGINALE = 4096. MENO = PIÙ GROSSOLANA, PIÙ = PIÙ NITIDA.\nDI PIÙ COSTA MEMORIA E FPS. (MAX) = LIMITE DELLA TUA GPU.",
		"gfx_shadow_filter": "FILTRO OMBRE",
		"gfx_shadow_filter_desc": "OMBRE PIÙ MORBIDE. ORIGINALE = BASSO. ALTO/ULTRA PESANTI.",
		"gfx_bloom": "BAGLIORE",
		"gfx_bloom_desc": "ALONE MORBIDO SULLE LUCI FORTI. NON C'È NELL'ORIGINALE.",
		"gfx_retro": "FILTRO RETRÒ",
		"gfx_retro_desc": "LA RIDUZIONE DEI COLORI DEL GIOCO. NO = COLORI MORBIDI.",
		"gfx_bright": "LUMINOSITÀ",
		"gfx_bright_desc": "SCENA 3D PIÙ CHIARA O PIÙ SCURA. MENU E TESTI NON CAMBIANO.",
		"gfx_sharpen": "NITIDEZZA",
		"gfx_sharpen_desc": "RENDE PIÙ NITIDA L'IMMAGINE 3D. QUASI GRATIS.",
		"gfx_deband": "ANTI-BANDING",
		"gfx_deband_desc": "SFUMA I GRADINI DI COLORE NELLO SCURO. MEGLIO SENZA RETRÒ.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "SÌ = NIENTE TEARING. NO = PIÙ FPS, MA POSSIBILE TEARING.\nADATTIVO = TEARING SOLO SE LENTO. VELOCE = MENO RITARDO.",
		"gfx_fpslimit": "LIMITE FPS",
		"gfx_fpslimit_desc": "LIMITA I FOTOGRAMMI: MENO CALORE E RUMORE DELLA VENTOLA.",
		"gfx_fps": "MOSTRA FPS",
		"gfx_fps_desc": "MOSTRA FPS E RISOLUZIONE 3D NEL PUNTO SCELTO.",
		"gfx_hud_pos": "INDICATORE COLPI",
		"gfx_hud_pos_desc": "DOVE APPAIONO I COLPI E LA RIGA DELLA CLASSIFICA.",
		"gfx_reset": "[ RIPRISTINA ]",
		"back": "[ INDIETRO ]",
		"v_original": "ORIGINALE",
		"v_native": "NATIVA",
		"v_max": "MAX",
		"v_beta": "BETA",
		"v_custom": "PERSONALIZZATO",
		"v_on": "SÌ",
		"v_off": "NO",
		"v_random": "CASUALE",
		"v_use": "USA",
		"v_not_in_pool": "NON NEL POOL",
		"v_dealer_only": "SOLO IL BANCO",
		"v_you_only": "SOLO TU",
		"v_done": "FATTO",
		"v_your_turn": "SOLO NEL TUO TURNO",
		"v_in_game": "SOLO IN PARTITA",
		"v_not_now": "ORA NON POSSIBILE",
		"v_none_left": "FINITI PER QUESTO CARICAMENTO",
		"v_no_protect": "NESSUNA PROTEZIONE",
		"v_bilinear": "BILINEARE",
		"v_trilinear": "TRILINEARE",
		"v_aniso": "ANISOTROPICO %dX",
		"v_hard": "NETTO",
		"v_very_low": "MOLTO BASSO",
		"v_low": "BASSO",
		"v_medium": "MEDIO",
		"v_high": "ALTO",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADATTIVO",
		"v_fast": "VELOCE",
		"v_top_left": "IN ALTO A SINISTRA",
		"v_top_center": "IN ALTO AL CENTRO",
		"v_top_right": "IN ALTO A DESTRA",
		"v_bottom_left": "IN BASSO A SINISTRA",
		"v_bottom_center": "IN BASSO AL CENTRO",
		"v_bottom_right": "IN BASSO A DESTRA",
	},
	"JA": {
		"poem": "ネオンが唸る。扉が閉まる。\nテーブルにディーラー。向かいに、あなた。\n赤は死。青は幸運。\n装填されたものは、もう戻らない。",
		"question": "このゲームに、どんな\nスパイスを加える？",
		"click": "[ クリック ]",
		"title": "MODメニュー",
		"unofficial": "非公式ファンMOD - ゲーム開発者によるものではありません",
		"credit": "MOD制作：RHEINWOLF - ゲーム制作：MIKE KLUBNIKA",
		"memory_aid": "記憶サポート",
		"memory_aid_desc": "残りの実弾と空包の数を表示。\n電話や虫眼鏡で見た弾は色付きで表示。\n自分でも覚えておける情報だけ。",
		"cheat": "弾の順番",
		"cheat_desc": "全ての弾の正確な順番を常に表示。\n{magnifier}と{phone}は自分には出なくなる。\n他のアイテムがその分よく出る。ディーラーには出る。",
		"duel": "ディーラーは全てを知る",
		"duel_desc": "ディーラーが全ての弾を知る。単独ならハードコア。\n弾の順番と併用で対等なデュエル。\nディーラーには{magnifier}と{phone}が出なくなる。",
		"size": "大きい表示",
		"size_desc": "弾の表示を2倍にする。",
		"debug_log": "デバッグログ",
		"debug_log_desc": "MODの動作、FPS、エラーをリアルタイムで記録します。\nMODSフォルダのBUCKSHOT_MODMENU.LOG(最大128MB)。",
		"cheats": "チート",
		"cheats_desc": "弾の順番、ライフ、アイテム、ショットガン。",
		"mods": "MOD",
		"mods_desc": "ディーラーは全てを知る、ライフ、装填ごとの弾数とアイテム数、\nアイテムプール、オリジナルアイテム。",
		"n_on": "%d 個オン",
		"eff_open": "リーダーボード有効のまま",
		"eff_confirm": "もう一度クリックで確定",
		"this_ok": "このラン：リーダーボード対象",
		"this_no": "このラン：リーダーボード対象外 - %s",
		"this_void": "このラン：チート無効（リーダーボード保護なし）",
		"next_ok": "次のラン：リーダーボード対象",
		"next_no": "次のラン：リーダーボード対象外 - %s",
		"was_cheat": "チートがオンだった",
		"was_mod": "MODがオンだった",
		"on_cheat": "チートがオン",
		"on_mod": "MODがオン",
		"cm_note": "チートとMODはラン全体に適用：\nリーダーボードもSTEAM実績もなし。",
		"tab_know": "情報",
		"tab_health": "ライフ",
		"tab_items": "アイテム",
		"tab_gun": "ショットガン",
		"tab_rules": "ルール",
		"tab_pool": "アイテムプール",
		"tab_custom": "オリジナルアイテム",
		"ch_god": "無敵",
		"ch_god_desc": "射撃や期限切れ薬でライフが減らない。",
		"ch_refill": "ライフ全回復",
		"ch_refill_desc": "自分のライフを満タンに。自分のターンのみ。",
		"ch_dealer1": "ディーラーをライフ1に",
		"ch_dealer1_desc": "ディーラーのライフが1になる。自分のターンのみ。",
		"ch_item": "アイテム指定",
		"ch_item_desc": "ケースから引くアイテムが全てこれになる。\nアイテムプールに含まれている必要あり（MOD参照）。",
		"ch_items_n": "装填ごとの自分のアイテム数",
		"ch_items_n_desc": "自分が引くアイテムの数。ディーラーの数は変わらない。",
		"ch_flip": "装填中の弾を反転",
		"ch_flip_desc": "実弾は空包に、空包は実弾に。自分のターンのみ。",
		"ch_double": "ダメージ2倍",
		"ch_double_desc": "ディーラーへの射撃で減るライフが2倍。",
		"ch_cuffed": "手錠が外れない",
		"ch_cuffed_desc": "手錠をかけたディーラーは次の装填まで手錠のまま。",
		"md_health": "ライフ",
		"md_health_desc": "ラウンド開始時の双方のライフ。\n変更は次のラウンドから反映。",
		"md_shells": "装填ごとの弾数",
		"md_shells_desc": "実弾と空包の割合はゲームとほぼ同じ。",
		"md_items": "装填ごとのアイテム数",
		"md_items_desc": "自分とディーラー、最初のラウンドにも適用。\n0 = アイテムなし。",
		"pool_desc": "ケースから出る可能性のあるアイテム。\nオン = そのアイテムがないゲームモードでも出る。",
		"pool_small": "アイテムプールが少なすぎるため、ゲーム本来のプールを使用。",
		"md_back": "弾を最後尾へ",
		"md_back_desc": "自分専用のオリジナルアイテム：装填中の弾を最後尾に回し、\n次の弾が装填される。装填ごとの使用回数。",
		"md_back_use": "弾を最後尾へ送る",
		"md_back_use_desc": "自分のターンのみ。ゲーム中はF2キーでも使える。",
		"md_back_box": "ケースから出る",
		"md_back_box_desc": "弾を最後尾へを本物のアイテムとして：自分だけ\nケースから出る。同時に持てる最大数。",
		"box_desc": "薬室の弾を最後尾へ",
		"back_done": "弾を最後尾へ送った",
		"scores_note": "スコアが送信されるのはダブル・オア・ナッシングのみ。",
		"f1_close": "F1 = 閉じる",
		"close": "[ 閉じる ]",
		"live": "実弾 %d",
		"blank": "空包 %d",
		"hud_yellow": "黄色 = 装填中",
		"hud_gray": "灰色 = 不明",
		"hud_flipped": "装填中：反転済み、不明",
		"hud_duel": "デュエル",
		"hud_hardcore": "ハードコア",
		"hud_cheat": "チート",
		"hud_mod": "MOD",
		"hud_no_protect": "チート停止：リーダーボード保護なし",
		"hud_hint": "F1 = MODメニュー",
		"hud_back": "F2 = 弾を最後尾へ（残り%d回）",
		"board_yes": "リーダーボード：対象",
		"board_no": "リーダーボード：対象外",
		"mp_off": "MODメニューはマルチプレイでは無効",
		"beta_crash": "レンダリング上限を2Xに戻しました：前回のゲームが正常に終了しませんでした",
		"log_fallback": "デバッグログ：ゲームフォルダに書き込めないため設定フォルダに保存しました",
		"graphics": "グラフィック",
		"graphics_desc": "解像度、アンチエイリアス、影、明るさ、垂直同期、FPS。",
		"gfx_hint": "クリック = 次の値 - 右クリック = 前の値",
		"tab_quality": "品質",
		"tab_details": "詳細",
		"tab_screen": "画面",
		"gfx_res": "3D解像度",
		"gfx_res_desc": "オリジナル = 960X540、ネイティブ = 画面と同じ。高いほど高負荷。",
		"gfx_ss": "スーパーサンプリング",
		"gfx_ss_desc": "3D解像度をレンダリング上限まで倍増。高負荷。",
		"gfx_limit": "レンダリング上限",
		"gfx_limit_desc": "2X = エンジンの上限：3Dは各辺で画面の最大2倍。\n4X-16X = ベータ：最大4-16倍で描いて縮小。非常に高負荷。\n先にMSAA/TAAをオフに。ゲームが固まる恐れあり。",
		"gfx_upscale": "アップスケール",
		"gfx_upscale_desc": "ネイティブ解像度未満のときのみ。FSR 1.0の方がシャープ。",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "3Dの輪郭を滑らかにする。負荷が大きい。",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "輪郭を滑らかにする。ほぼ負荷なし、少しぼやける。",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "輪郭とちらつきを滑らかにする。動くとにじむことがある。",
		"gfx_filter": "テクスチャフィルター",
		"gfx_filter_desc": "オリジナル = ドット感そのまま。異方性 = 斜めでもくっきり。",
		"gfx_shadow_res": "影の解像度",
		"gfx_shadow_res_desc": "オリジナル = 4096。低いと粗く、高いとくっきり。\n高いほどメモリとFPSを消費。(最大) = GPUの上限。",
		"gfx_shadow_filter": "影のフィルター",
		"gfx_shadow_filter_desc": "影の輪郭をぼかす。オリジナル = 低。高とウルトラは高負荷。",
		"gfx_bloom": "ブルーム",
		"gfx_bloom_desc": "明るい光の周りに柔らかな輝き。オリジナルにはない効果。",
		"gfx_retro": "レトロフィルター",
		"gfx_retro_desc": "ゲームの減色処理。オフ = なめらかな色。",
		"gfx_bright": "明るさ",
		"gfx_bright_desc": "3Dシーンを明るく・暗くする。メニューと文字はそのまま。",
		"gfx_sharpen": "シャープ化",
		"gfx_sharpen_desc": "3Dの画面をシャープにする。ほぼ負荷なし。",
		"gfx_deband": "デバンディング",
		"gfx_deband_desc": "暗いグラデーションの色の段差をなめらかに。レトロオフ向き。",
		"gfx_vsync": "垂直同期",
		"gfx_vsync_desc": "オン = ティアリングなし。オフ = FPSは上がるが画面が裂けることがある。\nアダプティブ = 遅いときだけ裂ける。高速 = 裂けず遅延が少ない。",
		"gfx_fpslimit": "FPS上限",
		"gfx_fpslimit_desc": "フレームレートを制限：発熱とファンの音が減る。",
		"gfx_fps": "FPS表示",
		"gfx_fps_desc": "選んだ位置にFPSと3D解像度を表示する。",
		"gfx_hud_pos": "弾の表示",
		"gfx_hud_pos_desc": "弾とリーダーボードの行を表示する位置。",
		"gfx_reset": "[ リセット ]",
		"back": "[ 戻る ]",
		"v_original": "オリジナル",
		"v_native": "ネイティブ",
		"v_max": "最大",
		"v_beta": "ベータ",
		"v_custom": "カスタム",
		"v_on": "オン",
		"v_off": "オフ",
		"v_random": "ランダム",
		"v_use": "使う",
		"v_not_in_pool": "プール外",
		"v_dealer_only": "ディーラーのみ",
		"v_you_only": "自分のみ",
		"v_done": "完了",
		"v_your_turn": "自分のターンのみ",
		"v_in_game": "ゲーム中のみ",
		"v_not_now": "今は使えない",
		"v_none_left": "この装填では使い切った",
		"v_no_protect": "保護なし",
		"v_bilinear": "バイリニア",
		"v_trilinear": "トライリニア",
		"v_aniso": "異方性 %dX",
		"v_hard": "ハード",
		"v_very_low": "最低",
		"v_low": "低",
		"v_medium": "中",
		"v_high": "高",
		"v_ultra": "ウルトラ",
		"v_adaptive": "アダプティブ",
		"v_fast": "高速",
		"v_top_left": "左上",
		"v_top_center": "上中央",
		"v_top_right": "右上",
		"v_bottom_left": "左下",
		"v_bottom_center": "下中央",
		"v_bottom_right": "右下",
	},
	"KO": {
		"poem": "네온이 웅웅댄다. 문이 닫힌다.\n테이블엔 딜러. 맞은편엔 당신.\n빨강은 죽음, 파랑은 행운.\n장전된 것은 되돌릴 수 없다.",
		"question": "어떻게 게임에\n짜릿함을 더해 볼래?",
		"click": "[ 클릭 ]",
		"title": "모드 메뉴",
		"unofficial": "비공식 팬 모드 - 게임 개발자가 만든 것이 아님",
		"credit": "모드 제작: RHEINWOLF - 게임 제작: MIKE KLUBNIKA",
		"memory_aid": "기억 보조",
		"memory_aid_desc": "남은 실탄과 공포탄 수를 보여 줌.\n전화기나 돋보기로 본 탄은 색으로 표시.\n스스로도 기억할 수 있는 정보만.",
		"cheat": "탄 순서",
		"cheat_desc": "모든 탄의 정확한 순서를 항상 보여 줌.\n{magnifier}, {phone}: 나에게는 더 이상 안 나옴.\n다른 아이템이 더 자주 나옴. 딜러는 그대로 뽑음.",
		"duel": "딜러가 모든 걸 앎",
		"duel_desc": "딜러가 모든 탄을 안다. 단독 = 하드코어.\n탄 순서와 함께 = 대등한 결투.\n{magnifier}, {phone}: 딜러에게 더 이상 안 나옴.",
		"size": "큰 표시",
		"size_desc": "탄 표시를 2배로 키움.",
		"debug_log": "디버그 로그",
		"debug_log_desc": "모드 동작, FPS, 오류를 실시간으로 기록합니다.\nMODS 폴더의 BUCKSHOT_MODMENU.LOG (최대 128MB).",
		"cheats": "치트",
		"cheats_desc": "탄 순서, 목숨, 아이템, 산탄총.",
		"mods": "모드",
		"mods_desc": "딜러가 모든 걸 앎, 목숨, 장전당 탄과 아이템 수, 아이템 풀,\n커스텀 아이템.",
		"n_on": "%d개 켬",
		"eff_open": "리더보드 유지",
		"eff_confirm": "확인하려면 다시 클릭",
		"this_ok": "이번 판: 리더보드 가능",
		"this_no": "이번 판: 리더보드 불가 - %s",
		"this_void": "이번 판: 치트 무효 (리더보드 보호 없음)",
		"next_ok": "다음 판: 리더보드 가능",
		"next_no": "다음 판: 리더보드 불가 - %s",
		"was_cheat": "치트가 켜져 있었음",
		"was_mod": "모드가 켜져 있었음",
		"on_cheat": "치트 켜짐",
		"on_mod": "모드 켜짐",
		"cm_note": "치트와 모드는 판 전체에 적용됨:\n리더보드도 STEAM 도전 과제도 없음.",
		"tab_know": "정보",
		"tab_health": "목숨",
		"tab_items": "아이템",
		"tab_gun": "산탄총",
		"tab_rules": "규칙",
		"tab_pool": "아이템 풀",
		"tab_custom": "커스텀 아이템",
		"ch_god": "무적",
		"ch_god_desc": "사격과 상한 약으로 목숨을 잃지 않음.",
		"ch_refill": "목숨 채우기",
		"ch_refill_desc": "내 목숨을 가득 채움. 내 차례에만.",
		"ch_dealer1": "딜러 목숨 1",
		"ch_dealer1_desc": "딜러의 목숨이 1로 떨어짐. 내 차례에만.",
		"ch_item": "아이템 선택",
		"ch_item_desc": "가방에서 뽑는 아이템이 모두 이것이 됨.\n아이템 풀에 있어야 함 (모드 참고).",
		"ch_items_n": "장전당 내 아이템 수",
		"ch_items_n_desc": "내가 뽑는 아이템 수. 딜러의 수는 그대로.",
		"ch_flip": "약실 탄 뒤집기",
		"ch_flip_desc": "실탄은 공포탄으로, 공포탄은 실탄으로. 내 차례에만.",
		"ch_double": "피해 2배",
		"ch_double_desc": "딜러를 쏘면 목숨이 2배로 줄어듦.",
		"ch_cuffed": "끝없는 수갑",
		"ch_cuffed_desc": "수갑을 찬 딜러는 다음 장전까지 수갑을 찬 채로 있음.",
		"md_health": "목숨",
		"md_health_desc": "라운드 시작 시 양쪽 목숨.\n변경은 다음 라운드부터 적용.",
		"md_shells": "장전당 탄 수",
		"md_shells_desc": "실탄과 공포탄 비율은 게임과 거의 같음.",
		"md_items": "장전당 아이템 수",
		"md_items_desc": "나와 딜러 모두, 첫 라운드에도 적용.\n0 = 아이템 없음.",
		"pool_desc": "가방에서 나올 수 있는 아이템.\n켬 = 그 아이템이 없는 게임 모드에서도 나옴.",
		"pool_small": "아이템 풀이 너무 작음: 게임 기본 풀을 사용.",
		"md_back": "탄을 맨 뒤로",
		"md_back_desc": "나만 쓰는 커스텀 아이템: 약실의 탄을 맨 뒤로 보내고\n다음 탄이 올라온다. 장전당 사용 횟수.",
		"md_back_use": "탄을 맨 뒤로 보내기",
		"md_back_use_desc": "내 차례에만. 게임 중에는 F2로도 사용.",
		"md_back_box": "가방에서 등장",
		"md_back_box_desc": "탄을 맨 뒤로를 진짜 아이템으로: 나에게만\n가방에서 나온다. 한 번에 최대 개수.",
		"box_desc": "약실에 장전된 탄을\n맨 뒤로 보냅니다.",
		"back_done": "탄을 맨 뒤로 보냈다",
		"scores_note": "점수는 더블 아니면 꽝 모드에서만 업로드됨.",
		"f1_close": "F1 = 닫기",
		"close": "[ 닫기 ]",
		"live": "실탄 %d",
		"blank": "공포탄 %d",
		"hud_yellow": "노란색 = 약실 안",
		"hud_gray": "회색 = 알 수 없음",
		"hud_flipped": "약실: 뒤집힘, 알 수 없음",
		"hud_duel": "결투",
		"hud_hardcore": "하드코어",
		"hud_cheat": "치트",
		"hud_mod": "모드",
		"hud_no_protect": "치트 꺼짐: 리더보드 보호 없음",
		"hud_hint": "F1 = 모드 메뉴",
		"hud_back": "F2 = 탄을 맨 뒤로 (%d회 남음)",
		"board_yes": "리더보드: 가능",
		"board_no": "리더보드: 불가",
		"mp_off": "멀티플레이에서는 모드 메뉴가 꺼져 있음",
		"beta_crash": "렌더링 한계를 2X로 되돌림: 지난 게임이 정상적으로 종료되지 않음",
		"log_fallback": "디버그 로그: 게임 폴더에 쓸 수 없어 설정 폴더에 저장함",
		"graphics": "그래픽",
		"graphics_desc": "해상도, 안티에일리어싱, 그림자, 밝기, 수직 동기화, FPS.",
		"gfx_hint": "클릭 = 다음 값 - 우클릭 = 이전 값",
		"tab_quality": "품질",
		"tab_details": "세부",
		"tab_screen": "화면",
		"gfx_res": "3D 해상도",
		"gfx_res_desc": "원본 = 960X540, 네이티브 = 화면 해상도. 높을수록 부하 큼.",
		"gfx_ss": "슈퍼샘플링",
		"gfx_ss_desc": "3D 해상도를 렌더링 한계까지 배로 높임. 부하 큼.",
		"gfx_limit": "렌더링 한계",
		"gfx_limit_desc": "2X = 엔진 한계: 3D를 각 변마다 화면의 최대 2배로.\n4X-16X = 베타: 최대 4-16배로 그린 뒤 축소. 부하 매우 큼.\n먼저 MSAA/TAA를 끄세요. 게임이 멈출 수 있음.",
		"gfx_upscale": "업스케일링",
		"gfx_upscale_desc": "네이티브 해상도보다 낮을 때만. FSR 1.0이 더 선명함.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "3D 가장자리를 부드럽게. 성능 부담이 큼.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "가장자리를 부드럽게. 부담이 거의 없고 약간 흐림.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "가장자리와 깜빡임을 부드럽게. 움직일 때 번질 수 있음.",
		"gfx_filter": "텍스처 필터",
		"gfx_filter_desc": "원본 = 픽셀 느낌 유지. 이방성 = 비스듬해도 선명함.",
		"gfx_shadow_res": "그림자 해상도",
		"gfx_shadow_res_desc": "원본 = 4096. 낮으면 거칠고 높으면 선명함.\n높을수록 메모리와 FPS 부담 큼. (최대) = GPU 한계.",
		"gfx_shadow_filter": "그림자 필터",
		"gfx_shadow_filter_desc": "그림자 가장자리를 부드럽게. 원본 = 낮음. 높음/울트라는 부하 큼.",
		"gfx_bloom": "블룸",
		"gfx_bloom_desc": "밝은 빛 주변에 부드러운 빛번짐. 원본에는 없는 효과.",
		"gfx_retro": "레트로 필터",
		"gfx_retro_desc": "게임의 색상 감소 효과. 끔 = 부드러운 색.",
		"gfx_bright": "밝기",
		"gfx_bright_desc": "3D 장면을 밝게 또는 어둡게. 메뉴와 글자는 그대로.",
		"gfx_sharpen": "선명화",
		"gfx_sharpen_desc": "3D 화면을 선명하게. 부담이 거의 없음.",
		"gfx_deband": "디밴딩",
		"gfx_deband_desc": "어두운 그라데이션의 색 계단을 부드럽게. 레트로 끔과 잘 맞음.",
		"gfx_vsync": "수직 동기화",
		"gfx_vsync_desc": "켬 = 화면 찢김 없음. 끔 = FPS는 높지만 화면이 찢어질 수 있음.\n적응형 = 느릴 때만 찢김. 빠름 = 찢김 없이 지연이 적음.",
		"gfx_fpslimit": "FPS 제한",
		"gfx_fpslimit_desc": "프레임 수를 제한: 발열과 팬 소음이 줄어듦.",
		"gfx_fps": "FPS 표시",
		"gfx_fps_desc": "고른 위치에 FPS와 3D 해상도를 표시.",
		"gfx_hud_pos": "탄 표시",
		"gfx_hud_pos_desc": "탄과 리더보드 줄이 표시되는 위치.",
		"gfx_reset": "[ 초기화 ]",
		"back": "[ 뒤로 ]",
		"v_original": "원본",
		"v_native": "네이티브",
		"v_max": "최대",
		"v_beta": "베타",
		"v_custom": "사용자 지정",
		"v_on": "켬",
		"v_off": "끔",
		"v_random": "무작위",
		"v_use": "사용",
		"v_not_in_pool": "풀에 없음",
		"v_dealer_only": "딜러만",
		"v_you_only": "나만",
		"v_done": "완료",
		"v_your_turn": "내 차례에만",
		"v_in_game": "게임 중에만",
		"v_not_now": "지금은 불가",
		"v_none_left": "이번 장전에는 남지 않음",
		"v_no_protect": "보호 없음",
		"v_bilinear": "이중선형",
		"v_trilinear": "삼중선형",
		"v_aniso": "이방성 %dX",
		"v_hard": "하드",
		"v_very_low": "매우 낮음",
		"v_low": "낮음",
		"v_medium": "중간",
		"v_high": "높음",
		"v_ultra": "울트라",
		"v_adaptive": "적응형",
		"v_fast": "빠름",
		"v_top_left": "왼쪽 위",
		"v_top_center": "위 가운데",
		"v_top_right": "오른쪽 위",
		"v_bottom_left": "왼쪽 아래",
		"v_bottom_center": "아래 가운데",
		"v_bottom_right": "오른쪽 아래",
	},
	"PL": {
		"poem": "BRZĘCZY NEON. ZA TOBĄ ZAMKNĘŁY SIĘ DRZWI.\nPRZY STOLE KRUPIER, A NAPRZECIW - TY.\nCZERWONY TO ŚMIERĆ, A NIEBIESKI SZCZĘŚCIE -\nCO W LUFIE, NIE WRÓCI NA SWOJE MIEJSCE.",
		"question": "JAK CHCESZ DODAĆ SWOJEJ GRZE\nODROBINĘ DRESZCZYKU?",
		"click": "[ KLIKNIJ ]",
		"title": "MENU MODA",
		"unofficial": "NIEOFICJALNY MOD FANA - NIE OD TWÓRCY GRY",
		"credit": "AUTOR MODA: RHEINWOLF - AUTOR GRY: MIKE KLUBNIKA",
		"memory_aid": "PODPOWIEDŹ",
		"memory_aid_desc": "POKAZUJE, ILE OSTRYCH I ŚLEPYCH NABOJÓW ZOSTAŁO.\nNABOJE POKAZANE PRZEZ TELEFON LUB LUPĘ SĄ KOLOROWE.\nTYLKO TO, CO MOŻNA ZAPAMIĘTAĆ SAMODZIELNIE.",
		"cheat": "KOLEJNOŚĆ NABOJÓW",
		"cheat_desc": "ZAWSZE POKAZUJE DOKŁADNĄ KOLEJNOŚĆ WSZYSTKICH NABOJÓW.\n{magnifier} I {phone} JUŻ CI NIE WYPADAJĄ:\nINNE PRZEDMIOTY WYPADAJĄ CZĘŚCIEJ. KRUPIER DALEJ JE DOSTAJE.",
		"duel": "KRUPIER WIE WSZYSTKO",
		"duel_desc": "KRUPIER ZNA KAŻDY NABÓJ. OSOBNO = HARDCORE.\nZ KOLEJNOŚCIĄ NABOJÓW = POJEDYNEK NA RÓWNI.\nKRUPIEROWI NIE WYPADAJĄ JUŻ {magnifier} I {phone}.",
		"size": "DUŻY WSKAŹNIK",
		"size_desc": "PODWAJA WSKAŹNIK NABOJÓW.",
		"debug_log": "DZIENNIK DEBUGOWANIA",
		"debug_log_desc": "ZAPISUJE NA BIEŻĄCO DZIAŁANIA MODA, FPS I BŁĘDY\nW BUCKSHOT_MODMENU.LOG W FOLDERZE MODS. DO 128 MB.",
		"cheats": "OSZUSTWA",
		"cheats_desc": "KOLEJNOŚĆ NABOJÓW, ŻYCIA, PRZEDMIOTY, STRZELBA.",
		"mods": "MODY",
		"mods_desc": "KRUPIER WIE WSZYSTKO, ŻYCIA, NABOJE I PRZEDMIOTY\nNA ŁADOWANIE, PULA PRZEDMIOTÓW, WŁASNY PRZEDMIOT.",
		"n_on": "WŁ.: %d",
		"eff_open": "RANKING POZOSTAJE OTWARTY",
		"eff_confirm": "KLIKNIJ PONOWNIE, BY POTWIERDZIĆ",
		"this_ok": "TA ROZGRYWKA: RANKING MOŻLIWY",
		"this_no": "TA ROZGRYWKA: BEZ RANKINGU - %s",
		"this_void": "TA ROZGRYWKA: OSZUSTWA NIEAKTYWNE (BRAK OCHRONY RANKINGU)",
		"next_ok": "NASTĘPNA ROZGRYWKA: RANKING MOŻLIWY",
		"next_no": "NASTĘPNA ROZGRYWKA: BEZ RANKINGU - %s",
		"was_cheat": "OSZUSTWO BYŁO WŁĄCZONE",
		"was_mod": "MOD BYŁ WŁĄCZONY",
		"on_cheat": "OSZUSTWO WŁĄCZONE",
		"on_mod": "MOD WŁĄCZONY",
		"cm_note": "OSZUSTWA I MODY DOTYCZĄ CAŁEJ ROZGRYWKI:\nBEZ RANKINGU I OSIĄGNIĘĆ STEAM.",
		"tab_know": "WIEDZA",
		"tab_health": "ŻYCIA",
		"tab_items": "PRZEDMIOTY",
		"tab_gun": "STRZELBA",
		"tab_rules": "ZASADY",
		"tab_pool": "PULA PRZEDMIOTÓW",
		"tab_custom": "WŁASNE PRZEDMIOTY",
		"ch_god": "NIEŚMIERTELNOŚĆ",
		"ch_god_desc": "STRZAŁY I PRZETERMINOWANY LEK NIE ODBIERAJĄ CI ŻYĆ.",
		"ch_refill": "UZUPEŁNIJ ŻYCIA",
		"ch_refill_desc": "TWOJE ŻYCIA ZNÓW PEŁNE. W TWOJEJ TURZE.",
		"ch_dealer1": "KRUPIER NA 1 ŻYCIE",
		"ch_dealer1_desc": "KRUPIER SPADA DO 1 ŻYCIA. W TWOJEJ TURZE.",
		"ch_item": "WYBIERZ PRZEDMIOT",
		"ch_item_desc": "KAŻDY PRZEDMIOT WYCIĄGNIĘTY Z WALIZKI TO TEN.\nMUSI BYĆ W PULI PRZEDMIOTÓW (ZOBACZ MODY).",
		"ch_items_n": "TWOJE PRZEDMIOTY NA ŁADOWANIE",
		"ch_items_n_desc": "ILE PRZEDMIOTÓW WYCIĄGASZ. KRUPIER ZACHOWUJE SWOJĄ LICZBĘ.",
		"ch_flip": "ODWRÓĆ NABÓJ W KOMORZE",
		"ch_flip_desc": "OSTRY STAJE SIĘ ŚLEPY, ŚLEPY OSTRY. W TWOJEJ TURZE.",
		"ch_double": "PODWÓJNE OBRAŻENIA",
		"ch_double_desc": "TWOJE STRZAŁY W KRUPIERA ODBIERAJĄ MU DWA RAZY WIĘCEJ ŻYĆ.",
		"ch_cuffed": "WIECZNE KAJDANKI",
		"ch_cuffed_desc": "SKUTY KRUPIER ZOSTAJE SKUTY DO NASTĘPNEGO ŁADOWANIA.",
		"md_health": "ŻYCIA",
		"md_health_desc": "ŻYCIA OBU STRON NA POCZĄTKU RUNDY.\nZMIANA DZIAŁA OD NASTĘPNEJ RUNDY.",
		"md_shells": "NABOJE NA ŁADOWANIE",
		"md_shells_desc": "OSTRE I ŚLEPE ZACHOWUJĄ MNIEJ WIĘCEJ PROPORCJE GRY.",
		"md_items": "PRZEDMIOTY NA ŁADOWANIE",
		"md_items_desc": "DLA CIEBIE I KRUPIERA, TAKŻE W PIERWSZEJ RUNDZIE.\n0 = BEZ PRZEDMIOTÓW.",
		"pool_desc": "JAKIE PRZEDMIOTY MOGĄ WYPAŚĆ Z WALIZKI.\nWŁ. = TAKŻE W TRYBIE GRY, KTÓRY GO POMIJA.",
		"pool_small": "PULA PRZEDMIOTÓW ZA MAŁA: UŻYWANA JEST PULA GRY.",
		"md_back": "NABÓJ NA KONIEC",
		"md_back_desc": "WŁASNY PRZEDMIOT TYLKO DLA CIEBIE: NABÓJ Z KOMORY IDZIE\nNA KONIEC, WCHODZI NASTĘPNY. ILE RAZY NA ŁADOWANIE.",
		"md_back_use": "PRZEŚLIJ NABÓJ NA KONIEC",
		"md_back_use_desc": "W TWOJEJ TURZE. W GRZE TAKŻE KLAWISZEM F2.",
		"md_back_box": "W WALIZCE",
		"md_back_box_desc": "NABÓJ NA KONIEC JAKO PRAWDZIWY PRZEDMIOT: WYPADA\nZ WALIZKI, TYLKO DLA CIEBIE. NAJWYŻEJ TYLE NARAZ.",
		"box_desc": "PRZESUWA NABÓJ Z KOMORY\nNA KONIEC.",
		"back_done": "NABÓJ PRZESŁANY NA KONIEC",
		"scores_note": "GRA WYSYŁA WYNIKI TYLKO W TRYBIE PODWÓJNA STAWKA ALBO NIC.",
		"f1_close": "F1 = ZAMKNIJ",
		"close": "[ ZAMKNIJ ]",
		"live": "OSTRE %d",
		"blank": "ŚLEPE %d",
		"hud_yellow": "ŻÓŁTY = W KOMORZE",
		"hud_gray": "SZARY = NIEZNANY",
		"hud_flipped": "W KOMORZE: ODWRÓCONY, NIEZNANY",
		"hud_duel": "POJEDYNEK",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "OSZUSTWA",
		"hud_mod": "MODY",
		"hud_no_protect": "OSZUSTWA WYŁ.: BRAK OCHRONY RANKINGU",
		"hud_hint": "F1 = MENU MODA",
		"hud_back": "F2 = NABÓJ NA KONIEC (ZOSTAŁO %d)",
		"board_yes": "RANKING: TAK",
		"board_no": "RANKING: NIE",
		"mp_off": "MENU MODA JEST WYŁĄCZONE W TRYBIE WIELOOSOBOWYM",
		"beta_crash": "LIMIT RENDEROWANIA ZNÓW 2X: OSTATNIA GRA NIE ZAKOŃCZYŁA SIĘ PRAWIDŁOWO",
		"log_fallback": "DZIENNIK: BRAK ZAPISU W FOLDERZE GRY, ZAPISANO OBOK USTAWIEŃ",
		"graphics": "GRAFIKA",
		"graphics_desc": "ROZDZIELCZOŚĆ, WYGŁADZANIE, CIENIE, JASNOŚĆ, VSYNC, FPS.",
		"gfx_hint": "KLIK = NASTĘPNA WARTOŚĆ - PRAWY KLIK = POPRZEDNIA WARTOŚĆ",
		"tab_quality": "JAKOŚĆ",
		"tab_details": "SZCZEGÓŁY",
		"tab_screen": "EKRAN",
		"gfx_res": "ROZDZIELCZOŚĆ 3D",
		"gfx_res_desc": "ORYGINAŁ = 960X540, NATYWNA = TWÓJ EKRAN. WYŻEJ = WYMAGAJĄCE.",
		"gfx_ss": "SUPERSAMPLING",
		"gfx_ss_desc": "MNOŻY ROZDZIELCZOŚĆ 3D DO LIMITU RENDEROWANIA. WYMAGAJĄCE.",
		"gfx_limit": "LIMIT RENDEROWANIA",
		"gfx_limit_desc": "2X = LIMIT SILNIKA: 3D DO 2X TWOJEGO EKRANU W KAŻDYM WYMIARZE.\n4X-16X = BETA: DO 4-16 RAZY, POTEM ZMNIEJSZONE. CIĘŻKIE.\nNAJPIERW WYŁĄCZ MSAA/TAA: GRA MOŻE SIĘ ZAWIESIĆ.",
		"gfx_upscale": "SKALOWANIE",
		"gfx_upscale_desc": "TYLKO PONIŻEJ ROZDZIELCZOŚCI NATYWNEJ.\nFSR 1.0 JEST OSTRZEJSZE.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "WYGŁADZA KRAWĘDZIE 3D. KOSZTUJE DUŻO WYDAJNOŚCI.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "WYGŁADZA KRAWĘDZIE. PRAWIE DARMOWE, TROCHĘ MIĘKSZE.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "WYGŁADZA KRAWĘDZIE I MIGOTANIE. W RUCHU MOŻE SMUŻYĆ.",
		"gfx_filter": "FILTR TEKSTUR",
		"gfx_filter_desc": "ORYGINAŁ = PIKSELOWY WYGLĄD. ANIZOTROPOWY = OSTRO POD KĄTEM.",
		"gfx_shadow_res": "ROZDZIELCZOŚĆ CIENI",
		"gfx_shadow_res_desc": "ORYGINAŁ = 4096. NIŻEJ = GRUBIEJ, WYŻEJ = OSTRZEJ.\nWYŻEJ KOSZTUJE PAMIĘĆ I FPS. (MAKS) = LIMIT TWOJEJ KARTY.",
		"gfx_shadow_filter": "FILTR CIENI",
		"gfx_shadow_filter_desc": "MIĘKKIE CIENIE. ORYGINAŁ = NISKI. WYSOKI/ULTRA SĄ CIĘŻKIE.",
		"gfx_bloom": "POŚWIATA",
		"gfx_bloom_desc": "MIĘKKI BLASK WOKÓŁ JASNYCH ŚWIATEŁ. NIE MA GO W ORYGINALE.",
		"gfx_retro": "FILTR RETRO",
		"gfx_retro_desc": "REDUKCJA KOLORÓW W GRZE. WYŁ. = PŁYNNE KOLORY.",
		"gfx_bright": "JASNOŚĆ",
		"gfx_bright_desc": "JAŚNIEJSZA LUB CIEMNIEJSZA SCENA 3D. MENU I TEKSTY BEZ ZMIAN.",
		"gfx_sharpen": "WYOSTRZANIE",
		"gfx_sharpen_desc": "WYOSTRZA OBRAZ 3D. PRAWIE DARMOWE.",
		"gfx_deband": "USUWANIE PASM",
		"gfx_deband_desc": "WYGŁADZA PASMA KOLORÓW W CIEMNYCH MIEJSCACH. LEPIEJ BEZ RETRO.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "WŁ. = BEZ RWANIA. WYŁ. = WIĘCEJ FPS, ALE OBRAZ MOŻE SIĘ RWAĆ.\nADAPTACYJNY = RWIE PRZY SPADKACH. SZYBKI = MNIEJ OPÓŹNIENIA.",
		"gfx_fpslimit": "LIMIT FPS",
		"gfx_fpslimit_desc": "OGRANICZA LICZBĘ KLATEK: MNIEJ CIEPŁA I HAŁASU WENTYLATORA.",
		"gfx_fps": "WYŚWIETLANIE FPS",
		"gfx_fps_desc": "POKAZUJE FPS I ROZDZIELCZOŚĆ 3D W WYBRANYM MIEJSCU.",
		"gfx_hud_pos": "WSKAŹNIK NABOJÓW",
		"gfx_hud_pos_desc": "GDZIE WIDAĆ NABOJE I WIERSZ RANKINGU.",
		"gfx_reset": "[ RESETUJ ]",
		"back": "[ WSTECZ ]",
		"v_original": "ORYGINAŁ",
		"v_native": "NATYWNA",
		"v_max": "MAKS",
		"v_beta": "BETA",
		"v_custom": "WŁASNE",
		"v_on": "WŁ.",
		"v_off": "WYŁ.",
		"v_random": "LOSOWO",
		"v_use": "UŻYJ",
		"v_not_in_pool": "NIE MA W PULI",
		"v_dealer_only": "TYLKO KRUPIER",
		"v_you_only": "TYLKO TY",
		"v_done": "GOTOWE",
		"v_your_turn": "TYLKO W TWOJEJ TURZE",
		"v_in_game": "TYLKO W GRZE",
		"v_not_now": "TERAZ NIEMOŻLIWE",
		"v_none_left": "BRAK W TYM ŁADOWANIU",
		"v_no_protect": "BRAK OCHRONY",
		"v_bilinear": "DWULINIOWY",
		"v_trilinear": "TRÓJLINIOWY",
		"v_aniso": "ANIZOTROPOWY %dX",
		"v_hard": "TWARDY",
		"v_very_low": "BARDZO NISKI",
		"v_low": "NISKI",
		"v_medium": "ŚREDNI",
		"v_high": "WYSOKI",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTACYJNY",
		"v_fast": "SZYBKI",
		"v_top_left": "LEWY GÓRNY RÓG",
		"v_top_center": "GÓRA, ŚRODEK",
		"v_top_right": "PRAWY GÓRNY RÓG",
		"v_bottom_left": "LEWY DOLNY RÓG",
		"v_bottom_center": "DÓŁ, ŚRODEK",
		"v_bottom_right": "PRAWY DOLNY RÓG",
	},
	"PT": {
		"poem": "O NÉON ZUMBE. A PORTA FECHA-SE ATRÁS.\nÀ MESA, O DEALER. EM FRENTE, TU ESTÁS.\nVERMELHO É A MORTE, AZUL É A SORTE -\nO QUE ESTÁ NO CANO NÃO VOLTA, POR MAIS FORTE.",
		"question": "COMO QUERES DAR AO TEU JOGO\nUM POUCO MAIS DE EMOÇÃO?",
		"click": "[ CLICA ]",
		"title": "MENU DE MODS",
		"unofficial": "MOD NÃO OFICIAL DE FÃ - NÃO É DO PROGRAMADOR DO JOGO",
		"credit": "MOD DE RHEINWOLF - JOGO DE MIKE KLUBNIKA",
		"memory_aid": "AJUDA DE MEMÓRIA",
		"memory_aid_desc": "MOSTRA QUANTAS MUNIÇÕES REAIS E SEM BALA RESTAM.\nAS MUNIÇÕES VISTAS COM TELEFONE OU LUPA FICAM A CORES.\nSÓ O QUE TAMBÉM CONSEGUIRIAS MEMORIZAR.",
		"cheat": "ORDEM DAS MUNIÇÕES",
		"cheat_desc": "MOSTRA SEMPRE A ORDEM EXATA DE TODAS AS MUNIÇÕES.\nJÁ NÃO TIRAS {magnifier} NEM {phone}:\nOS TEUS OUTROS ITENS SAEM MAIS VEZES. O DEALER AINDA OS TIRA.",
		"duel": "O DEALER SABE TUDO",
		"duel_desc": "O DEALER CONHECE CADA MUNIÇÃO. SOZINHO = HARDCORE.\nCOM ORDEM DAS MUNIÇÕES = DUELO DE IGUAL PARA IGUAL.\nO DEALER JÁ NÃO TIRA {magnifier} NEM {phone}.",
		"size": "PAINEL GRANDE",
		"size_desc": "DUPLICA O PAINEL DE MUNIÇÃO.",
		"debug_log": "LOG DE DEPURAÇÃO",
		"debug_log_desc": "REGISTRA EM TEMPO REAL O QUE O MOD FAZ, FPS E ERROS\nEM BUCKSHOT_MODMENU.LOG NA PASTA MODS. ATÉ 128 MB.",
		"cheats": "TRAPAÇAS",
		"cheats_desc": "ORDEM DAS MUNIÇÕES, VIDAS, ITENS, ESPINGARDA.",
		"mods": "MODS",
		"mods_desc": "O DEALER SABE TUDO, VIDAS, MUNIÇÕES E ITENS POR CARGA,\nCONJUNTO DE ITENS, UM ITEM PRÓPRIO.",
		"n_on": "ATIVOS: %d",
		"eff_open": "CLASSIFICAÇÃO ABERTA",
		"eff_confirm": "CLICA OUTRA VEZ PARA CONFIRMAR",
		"this_ok": "ESTA PARTIDA: CLASSIFICAÇÃO POSSÍVEL",
		"this_no": "ESTA PARTIDA: SEM CLASSIFICAÇÃO - %s",
		"this_void": "ESTA PARTIDA: TRAPAÇAS SEM EFEITO (FALTA A PROTEÇÃO)",
		"next_ok": "PRÓXIMA PARTIDA: CLASSIFICAÇÃO POSSÍVEL",
		"next_no": "PRÓXIMA PARTIDA: SEM CLASSIFICAÇÃO - %s",
		"was_cheat": "UMA TRAPAÇA ESTEVE ATIVA",
		"was_mod": "UM MOD ESTEVE ATIVO",
		"on_cheat": "UMA TRAPAÇA ESTÁ ATIVA",
		"on_mod": "UM MOD ESTÁ ATIVO",
		"cm_note": "TRAPAÇAS E MODS CONTAM PARA A PARTIDA INTEIRA:\nSEM CLASSIFICAÇÃO NEM CONQUISTAS STEAM.",
		"tab_know": "CONHECIMENTO",
		"tab_health": "VIDAS",
		"tab_items": "ITENS",
		"tab_gun": "ESPINGARDA",
		"tab_rules": "REGRAS",
		"tab_pool": "CONJUNTO DE ITENS",
		"tab_custom": "ITENS PRÓPRIOS",
		"ch_god": "INVULNERÁVEL",
		"ch_god_desc": "TIROS E REMÉDIO EXPIRADO NÃO TE TIRAM VIDAS.",
		"ch_refill": "REPOR VIDAS",
		"ch_refill_desc": "AS TUAS VIDAS VOLTAM AO MÁXIMO. NA TUA VEZ.",
		"ch_dealer1": "DEALER COM 1 VIDA",
		"ch_dealer1_desc": "O DEALER DESCE PARA 1 VIDA. NA TUA VEZ.",
		"ch_item": "ESCOLHER ITEM",
		"ch_item_desc": "CADA ITEM QUE TIRAS DA MALETA É ESTE.\nTEM DE ESTAR NO CONJUNTO DE ITENS (VER MODS).",
		"ch_items_n": "OS TEUS ITENS POR CARGA",
		"ch_items_n_desc": "QUANTOS ITENS TIRAS. O DEALER MANTÉM O SEU NÚMERO.",
		"ch_flip": "INVERTER MUNIÇÃO NA CÂMARA",
		"ch_flip_desc": "REAL PASSA A SEM BALA, SEM BALA PASSA A REAL. NA TUA VEZ.",
		"ch_double": "DANO A DOBRAR",
		"ch_double_desc": "OS TEUS TIROS NO DEALER TIRAM-LHE O DOBRO DAS VIDAS.",
		"ch_cuffed": "ALGEMAS SEM FIM",
		"ch_cuffed_desc": "UM DEALER ALGEMADO FICA ALGEMADO ATÉ À PRÓXIMA CARGA.",
		"md_health": "VIDAS",
		"md_health_desc": "VIDAS DE AMBOS OS LADOS NO INÍCIO DE UMA RONDA.\nUMA ALTERAÇÃO VALE A PARTIR DA PRÓXIMA RONDA.",
		"md_shells": "MUNIÇÕES POR CARGA",
		"md_shells_desc": "REAIS E SEM BALA MANTÊM MAIS OU MENOS A MISTURA DO JOGO.",
		"md_items": "ITENS POR CARGA",
		"md_items_desc": "PARA TI E PARA O DEALER, TAMBÉM NA PRIMEIRA RONDA.\n0 = SEM ITENS.",
		"pool_desc": "QUE ITENS PODEM SAIR DA MALETA.\nLIGADO = TAMBÉM NUM MODO DE JOGO QUE DEIXA O ITEM DE FORA.",
		"pool_small": "CONJUNTO DE ITENS PEQUENO DEMAIS: USA-SE O DO JOGO.",
		"md_back": "MUNIÇÃO PARA O FIM",
		"md_back_desc": "UM ITEM PRÓPRIO SÓ PARA TI: A MUNIÇÃO DA CÂMARA VAI\nPARA O FIM E SOBE A SEGUINTE. QUANTAS VEZES POR CARGA.",
		"md_back_use": "MANDAR A MUNIÇÃO PARA O FIM",
		"md_back_use_desc": "NA TUA VEZ. NO JOGO TAMBÉM COM F2.",
		"md_back_box": "NA MALETA",
		"md_back_box_desc": "MUNIÇÃO PARA O FIM COMO ITEM A SÉRIO: SAI DA\nMALETA, SÓ PARA TI. NO MÁXIMO TANTAS DE UMA VEZ.",
		"box_desc": "ENVIA O CARTUCHO ATUAL NA\nCÂMARA PARA O FIM.",
		"back_done": "MUNIÇÃO ENVIADA PARA O FIM",
		"scores_note": "O JOGO SÓ ENVIA PONTUAÇÕES NO MODO O DOBRO OU NADA.",
		"f1_close": "F1 = FECHAR",
		"close": "[ FECHAR ]",
		"live": "REAIS %d",
		"blank": "SEM BALA %d",
		"hud_yellow": "AMARELO = NA CÂMARA",
		"hud_gray": "CINZENTO = DESCONHECIDA",
		"hud_flipped": "NA CÂMARA: INVERTIDA, DESCONHECIDA",
		"hud_duel": "DUELO",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "TRAPAÇAS",
		"hud_mod": "MODS",
		"hud_no_protect": "TRAPAÇAS DESLIGADAS: FALTA A PROTEÇÃO",
		"hud_hint": "F1 = MENU DE MODS",
		"hud_back": "F2 = MUNIÇÃO PARA O FIM (RESTAM %d)",
		"board_yes": "CLASSIFICAÇÃO: SIM",
		"board_no": "CLASSIFICAÇÃO: NÃO",
		"mp_off": "O MENU DE MODS ESTÁ DESLIGADO NO MULTIJOGADOR",
		"beta_crash": "LIMITE DE RENDER DE VOLTA A 2X: O ÚLTIMO JOGO NÃO TERMINOU CORRETAMENTE",
		"log_fallback": "LOG: SEM PERMISSÃO NA PASTA DO JOGO, SALVO JUNTO DAS CONFIGURAÇÕES",
		"graphics": "GRÁFICOS",
		"graphics_desc": "RESOLUÇÃO, ANTIALIASING, SOMBRAS, BRILHO, VSYNC, FPS.",
		"gfx_hint": "CLIQUE = PRÓXIMO VALOR - CLIQUE DIREITO = VALOR ANTERIOR",
		"tab_quality": "QUALIDADE",
		"tab_details": "DETALHES",
		"tab_screen": "ECRÃ",
		"gfx_res": "RESOLUÇÃO 3D",
		"gfx_res_desc": "ORIGINAL = 960X540, NATIVA = O TEU ECRÃ. MAIS ALTA = PESADO.",
		"gfx_ss": "SUPERAMOSTRAGEM",
		"gfx_ss_desc": "MULTIPLICA A RESOLUÇÃO 3D ATÉ AO LIMITE DE RENDER. PESADO.",
		"gfx_limit": "LIMITE DE RENDER",
		"gfx_limit_desc": "2X = LIMITE DO MOTOR: 3D ATÉ 2X O TEU ECRÃ POR LADO.\n4X-16X = BETA: ATÉ 4-16 VEZES, DEPOIS REDUZIDO. MUITO PESADO.\nDESLIGA ANTES MSAA/TAA: O JOGO PODE BLOQUEAR.",
		"gfx_upscale": "UPSCALING",
		"gfx_upscale_desc": "SÓ ABAIXO DA RESOLUÇÃO NATIVA. FSR 1.0 É MAIS NÍTIDO.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "SUAVIZA AS BORDAS 3D. CUSTA MUITO DESEMPENHO.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "SUAVIZA BORDAS. QUASE NÃO PESA, UM POUCO MAIS SUAVE.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "SUAVIZA BORDAS E CINTILAÇÃO. PODE BORRAR EM MOVIMENTO.",
		"gfx_filter": "FILTRO DE TEXTURA",
		"gfx_filter_desc": "ORIGINAL = VISUAL PIXELADO. ANISOTRÓPICO = NÍTIDO EM ÂNGULO.",
		"gfx_shadow_res": "RESOLUÇÃO DAS SOMBRAS",
		"gfx_shadow_res_desc": "ORIGINAL = 4096. MENOS = MAIS TOSCA, MAIS = MAIS NÍTIDA.\nMAIS GASTA MEMÓRIA E FPS. (MÁX) = LIMITE DA TUA GPU.",
		"gfx_shadow_filter": "FILTRO DAS SOMBRAS",
		"gfx_shadow_filter_desc": "SOMBRAS MAIS SUAVES. ORIGINAL = BAIXO. ALTO/ULTRA PESAM MUITO.",
		"gfx_bloom": "BLOOM",
		"gfx_bloom_desc": "UM BRILHO SUAVE NAS LUZES FORTES. NÃO FAZ PARTE DO ORIGINAL.",
		"gfx_retro": "FILTRO RETRÔ",
		"gfx_retro_desc": "A REDUÇÃO DE CORES DO JOGO. DESLIGADO = CORES SUAVES.",
		"gfx_bright": "BRILHO",
		"gfx_bright_desc": "CENA 3D MAIS CLARA OU ESCURA. MENUS E TEXTOS NÃO MUDAM.",
		"gfx_sharpen": "NITIDEZ",
		"gfx_sharpen_desc": "TORNA A IMAGEM 3D MAIS NÍTIDA. QUASE NÃO PESA.",
		"gfx_deband": "ANTI-BANDAS",
		"gfx_deband_desc": "SUAVIZA DEGRAUS DE COR EM ZONAS ESCURAS. MELHOR SEM RETRÔ.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "LIGADO = SEM RASGOS. DESLIGADO = MAIS FPS, MAS PODE RASGAR.\nADAPTATIVO = SÓ RASGA SE LENTO. RÁPIDO = MENOS ATRASO.",
		"gfx_fpslimit": "LIMITE DE FPS",
		"gfx_fpslimit_desc": "LIMITA OS FOTOGRAMAS: MENOS CALOR E RUÍDO DA VENTOINHA.",
		"gfx_fps": "MOSTRAR FPS",
		"gfx_fps_desc": "MOSTRA FPS E RESOLUÇÃO 3D NO LUGAR ESCOLHIDO.",
		"gfx_hud_pos": "PAINEL DE MUNIÇÃO",
		"gfx_hud_pos_desc": "ONDE APARECEM A MUNIÇÃO E A LINHA DA CLASSIFICAÇÃO.",
		"gfx_reset": "[ REDEFINIR ]",
		"back": "[ VOLTAR ]",
		"v_original": "ORIGINAL",
		"v_native": "NATIVA",
		"v_max": "MÁX",
		"v_beta": "BETA",
		"v_custom": "PERSONALIZADO",
		"v_on": "LIGADO",
		"v_off": "DESLIGADO",
		"v_random": "ALEATÓRIO",
		"v_use": "USAR",
		"v_not_in_pool": "FORA DO CONJUNTO",
		"v_dealer_only": "SÓ O DEALER",
		"v_you_only": "SÓ TU",
		"v_done": "FEITO",
		"v_your_turn": "SÓ NA TUA VEZ",
		"v_in_game": "SÓ NUMA PARTIDA",
		"v_not_now": "AGORA NÃO É POSSÍVEL",
		"v_none_left": "ESGOTADO NESTA CARGA",
		"v_no_protect": "SEM PROTEÇÃO",
		"v_bilinear": "BILINEAR",
		"v_trilinear": "TRILINEAR",
		"v_aniso": "ANISOTRÓPICO %dX",
		"v_hard": "DURO",
		"v_very_low": "MUITO BAIXO",
		"v_low": "BAIXO",
		"v_medium": "MÉDIO",
		"v_high": "ALTO",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTATIVO",
		"v_fast": "RÁPIDO",
		"v_top_left": "EM CIMA À ESQUERDA",
		"v_top_center": "EM CIMA AO CENTRO",
		"v_top_right": "EM CIMA À DIREITA",
		"v_bottom_left": "EM BAIXO À ESQUERDA",
		"v_bottom_center": "EM BAIXO AO CENTRO",
		"v_bottom_right": "EM BAIXO À DIREITA",
	},
	"DE": {
		"poem": "DAS NEONLICHT SUMMT. DIE TÜR FÄLLT ZU.\nAM TISCH DER DEALER. GEGENÜBER: DU.\nROT IST DER TOD, UND BLAU IST DAS GLÜCK -\nWAS IM LAUF LIEGT, NIMMT KEINER ZURÜCK.",
		"question": "WIE WILLST DU DEINEM SPIELERLEBNIS\nEINEN KICK GEBEN?",
		"click": "[ KLICKEN ]",
		"title": "MOD-MENÜ",
		"unofficial": "INOFFIZIELLE FAN-MOD - NICHT VOM ENTWICKLER DES SPIELS",
		"credit": "MOD VON RHEINWOLF - SPIEL VON MIKE KLUBNIKA",
		"memory_aid": "MERKHILFE",
		"memory_aid_desc": "ZEIGT, WIE VIELE SCHARFE UND LEERE NOCH ÜBRIG SIND.\nVON TELEFON ODER LUPE GEZEIGTE PATRONEN SIND FARBIG.\nNUR DAS, WAS DU DIR AUCH SELBST MERKEN KÖNNTEST.",
		"cheat": "PATRONEN-REIHENFOLGE",
		"cheat_desc": "ZEIGT DAUERHAFT DIE GENAUE REIHENFOLGE ALLER PATRONEN.\n{magnifier} UND {phone} ZIEHST DU NICHT MEHR:\nDEINE ANDEREN ITEMS KOMMEN ÖFTER. DER DEALER ZIEHT SIE WEITER.",
		"duel": "DEALER WEISS ALLES",
		"duel_desc": "DER DEALER KENNT JEDE PATRONE. ALLEIN = HARDCORE.\nMIT PATRONEN-REIHENFOLGE = DUELL AUF AUGENHÖHE.\n{magnifier} UND {phone} ZIEHT ER NICHT MEHR.",
		"size": "GROSSE ANZEIGE",
		"size_desc": "VERDOPPELT DIE PATRONENANZEIGE.",
		"debug_log": "DEBUG-LOG",
		"debug_log_desc": "SCHREIBT LIVE, WAS DIE MOD TUT, FPS UND FEHLER\nIN BUCKSHOT_MODMENU.LOG IM MODS-ORDNER. BIS 128 MB.",
		"cheats": "CHEATS",
		"cheats_desc": "PATRONEN-REIHENFOLGE, LEBEN, ITEMS, SCHROTFLINTE.",
		"mods": "MODS",
		"mods_desc": "DEALER WEISS ALLES, LEBEN, PATRONEN UND ITEMS PRO LADUNG,\nITEM-POOL, EIN EIGENES ITEM.",
		"n_on": "%d AN",
		"eff_open": "LEADERBOARD BLEIBT OFFEN",
		"eff_confirm": "NOCHMAL KLICKEN = BESTÄTIGEN",
		"this_ok": "DIESER LAUF: LEADERBOARD MÖGLICH",
		"this_no": "DIESER LAUF: KEIN LEADERBOARD - %s",
		"this_void": "DIESER LAUF: CHEATS WIRKUNGSLOS (LEADERBOARD-SCHUTZ FEHLT)",
		"next_ok": "NÄCHSTER LAUF: LEADERBOARD MÖGLICH",
		"next_no": "NÄCHSTER LAUF: KEIN LEADERBOARD - %s",
		"was_cheat": "EIN CHEAT WAR AN",
		"was_mod": "EINE MOD WAR AN",
		"on_cheat": "EIN CHEAT IST AN",
		"on_mod": "EINE MOD IST AN",
		"cm_note": "CHEATS UND MODS GELTEN FÜR DEN GANZEN LAUF:\nKEIN LEADERBOARD, KEINE STEAM-ERFOLGE.",
		"tab_know": "WISSEN",
		"tab_health": "LEBEN",
		"tab_items": "ITEMS",
		"tab_gun": "SCHROTFLINTE",
		"tab_rules": "REGELN",
		"tab_pool": "ITEM-POOL",
		"tab_custom": "EIGENE ITEMS",
		"ch_god": "UNVERWUNDBAR",
		"ch_god_desc": "SCHÜSSE UND ABGELAUFENE MEDIKAMENTE KOSTEN DICH KEIN LEBEN.",
		"ch_refill": "LEBEN AUFFÜLLEN",
		"ch_refill_desc": "DEINE LEBEN WIEDER VOLL. WENN DU DRAN BIST.",
		"ch_dealer1": "DEALER AUF 1 LEBEN",
		"ch_dealer1_desc": "DER DEALER FÄLLT AUF 1 LEBEN. WENN DU DRAN BIST.",
		"ch_item": "ITEM WÄHLEN",
		"ch_item_desc": "JEDES ITEM, DAS DU AUS DEM KOFFER ZIEHST, IST DIESES.\nES MUSS IM ITEM-POOL SEIN (SIEHE MODS).",
		"ch_items_n": "DEINE ITEMS PRO LADUNG",
		"ch_items_n_desc": "WIE VIELE ITEMS DU ZIEHST. DER DEALER BEHÄLT SEINE ANZAHL.",
		"ch_flip": "PATRONE IM LAUF UMDREHEN",
		"ch_flip_desc": "SCHARF WIRD LEER, LEER WIRD SCHARF. WENN DU DRAN BIST.",
		"ch_double": "DOPPELTER SCHADEN",
		"ch_double_desc": "DEINE SCHÜSSE AUF DEN DEALER KOSTEN IHN DOPPELT SO VIELE LEBEN.",
		"ch_cuffed": "ENDLOSE HANDSCHELLEN",
		"ch_cuffed_desc": "EIN GEFESSELTER DEALER BLEIBT ES BIS ZUR NÄCHSTEN LADUNG.",
		"md_health": "LEBEN",
		"md_health_desc": "LEBEN BEIDER SEITEN ZU BEGINN EINER RUNDE.\nEINE ÄNDERUNG GILT AB DER NÄCHSTEN RUNDE.",
		"md_shells": "PATRONEN PRO LADUNG",
		"md_shells_desc": "SCHARFE UND LEERE BEHALTEN ETWA DIE MISCHUNG DES SPIELS.",
		"md_items": "ITEMS PRO LADUNG",
		"md_items_desc": "FÜR DICH UND DEN DEALER, AUCH IN DER ERSTEN RUNDE.\n0 = KEINE ITEMS.",
		"pool_desc": "WELCHE ITEMS AUS DEM KOFFER KOMMEN KÖNNEN.\nAN = AUCH IN EINEM SPIELMODUS, DER DAS ITEM WEGLÄSST.",
		"pool_small": "ITEM-POOL ZU KLEIN: DER POOL DES SPIELS WIRD GENUTZT.",
		"md_back": "PATRONE NACH HINTEN",
		"md_back_desc": "EIN EIGENES ITEM NUR FÜR DICH: DIE PATRONE IM LAUF\nKOMMT NACH HINTEN, DIE NÄCHSTE RÜCKT VOR. WIE OFT PRO LADUNG.",
		"md_back_use": "PATRONE NACH HINTEN SCHICKEN",
		"md_back_use_desc": "WENN DU DRAN BIST. IM SPIEL AUCH MIT F2.",
		"md_back_box": "IM KOFFER",
		"md_back_box_desc": "PATRONE NACH HINTEN ALS ECHTES ITEM: ES KOMMT AUS DEM\nKOFFER, NUR FÜR DICH. HÖCHSTENS SO VIELE AUF EINMAL.",
		"box_desc": "SCHIEBT DIE AKTUELLE PATRONE\nIN DER KAMMER NACH HINTEN.",
		"back_done": "PATRONE NACH HINTEN GESCHICKT",
		"scores_note": "DAS SPIEL LÄDT SCORES NUR BEI DOPPELT ODER NICHTS HOCH.",
		"f1_close": "F1 = SCHLIESSEN",
		"close": "[ SCHLIESSEN ]",
		"live": "%d SCHARF",
		"blank": "%d LEER",
		"hud_yellow": "GELB = LIEGT IM LAUF",
		"hud_gray": "GRAU = UNBEKANNT",
		"hud_flipped": "IM LAUF: UMGEDREHT, UNBEKANNT",
		"hud_duel": "DUELL",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "CHEATS",
		"hud_mod": "MODS",
		"hud_no_protect": "CHEATS AUS: LEADERBOARD-SCHUTZ FEHLT",
		"hud_hint": "F1 = MOD-MENÜ",
		"hud_back": "F2 = PATRONE NACH HINTEN (NOCH %d)",
		"board_yes": "LEADERBOARD: JA",
		"board_no": "LEADERBOARD: NEIN",
		"mp_off": "MOD-MENÜ IST IM MULTIPLAYER AUS",
		"beta_crash": "RENDER-LIMIT ZURÜCK AUF 2X: DAS LETZTE SPIEL ENDETE NICHT SAUBER",
		"log_fallback": "DEBUG-LOG: SPIELORDNER NICHT BESCHREIBBAR, LIEGT BEI DEN EINSTELLUNGEN",
		"graphics": "GRAFIK",
		"graphics_desc": "AUFLÖSUNG, KANTENGLÄTTUNG, SCHATTEN, HELLIGKEIT, VSYNC, FPS.",
		"gfx_hint": "KLICK = NÄCHSTER WERT - RECHTSKLICK = VORHERIGER WERT",
		"tab_quality": "QUALITÄT",
		"tab_details": "DETAILS",
		"tab_screen": "BILD",
		"gfx_res": "3D-AUFLÖSUNG",
		"gfx_res_desc": "ORIGINAL = 960X540, NATIV = DEIN BILDSCHIRM. HÖHER = FORDERND.",
		"gfx_ss": "SUPERSAMPLING",
		"gfx_ss_desc": "VERVIELFACHT DIE 3D-AUFLÖSUNG BIS ZUM RENDER-LIMIT. FORDERND.",
		"gfx_limit": "RENDER-LIMIT",
		"gfx_limit_desc": "2X = GRENZE DER ENGINE: 3D JE SEITE BIS 2X DEIN BILDSCHIRM.\n4X-16X = BETA: 4- BIS 16-FACH, DANN VERKLEINERT. SEHR FORDERND.\nVORHER MSAA/TAA AUS, SONST KANN DAS SPIEL HÄNGEN.",
		"gfx_upscale": "HOCHSKALIEREN",
		"gfx_upscale_desc": "NUR UNTER NATIVER AUFLÖSUNG. FSR 1.0 IST SCHÄRFER.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "GLÄTTET 3D-KANTEN. KOSTET VIEL LEISTUNG.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "GLÄTTET KANTEN. KOSTET KAUM LEISTUNG, ETWAS WEICHER.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "GLÄTTET KANTEN UND FLIMMERN. KANN BEI BEWEGUNG SCHMIEREN.",
		"gfx_filter": "TEXTURFILTER",
		"gfx_filter_desc": "ORIGINAL = PIXEL-LOOK. ANISOTROP = AUCH SCHRÄG SCHARF.",
		"gfx_shadow_res": "SCHATTEN-AUFLÖSUNG",
		"gfx_shadow_res_desc": "ORIGINAL = 4096. NIEDRIGER = GRÖBER, HÖHER = SCHÄRFER.\nHÖHER KOSTET SPEICHER UND FPS. (MAX) = GRENZE DEINER GPU.",
		"gfx_shadow_filter": "SCHATTENFILTER",
		"gfx_shadow_filter_desc": "WEICHE SCHATTEN. ORIGINAL = NIEDRIG. HOCH/ULTRA SIND FORDERND.",
		"gfx_bloom": "BLOOM",
		"gfx_bloom_desc": "WEICHES LEUCHTEN UM HELLE LICHTER. NICHT IM ORIGINAL-LOOK.",
		"gfx_retro": "RETRO-FILTER",
		"gfx_retro_desc": "DIE FARBREDUZIERUNG DES SPIELS. AUS = WEICHE FARBEN.",
		"gfx_bright": "HELLIGKEIT",
		"gfx_bright_desc": "3D-SZENE HELLER ODER DUNKLER. MENÜS UND TEXTE BLEIBEN GLEICH.",
		"gfx_sharpen": "SCHÄRFEN",
		"gfx_sharpen_desc": "SCHÄRFT DAS 3D-BILD. KOSTET KAUM LEISTUNG.",
		"gfx_deband": "DEBANDING",
		"gfx_deband_desc": "GLÄTTET FARBSTUFEN IN DUNKLEN VERLÄUFEN. AM BESTEN OHNE RETRO.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "AN = KEIN BILDREISSEN. AUS = MEHR FPS, DAS BILD KANN REISSEN.\nADAPTIV = REISST NUR BEI WENIG FPS. SCHNELL = WENIGER LAG.",
		"gfx_fpslimit": "FPS-LIMIT",
		"gfx_fpslimit_desc": "BEGRENZT DIE BILDRATE: WENIGER WÄRME UND LÜFTERLÄRM.",
		"gfx_fps": "FPS-ANZEIGE",
		"gfx_fps_desc": "ZEIGT FPS UND 3D-AUFLÖSUNG AN DER GEWÄHLTEN STELLE.",
		"gfx_hud_pos": "PATRONENANZEIGE",
		"gfx_hud_pos_desc": "WO PATRONEN UND LEADERBOARD-ZEILE ERSCHEINEN.",
		"gfx_reset": "[ ZURÜCKSETZEN ]",
		"back": "[ ZURÜCK ]",
		"v_original": "ORIGINAL",
		"v_native": "NATIV",
		"v_max": "MAX",
		"v_beta": "BETA",
		"v_custom": "ANGEPASST",
		"v_on": "AN",
		"v_off": "AUS",
		"v_random": "ZUFÄLLIG",
		"v_use": "NUTZEN",
		"v_not_in_pool": "NICHT IM POOL",
		"v_dealer_only": "NUR DEALER",
		"v_you_only": "NUR DU",
		"v_done": "ERLEDIGT",
		"v_your_turn": "NUR WENN DU DRAN BIST",
		"v_in_game": "NUR IM SPIEL",
		"v_not_now": "GERADE NICHT MÖGLICH",
		"v_none_left": "IN DIESER LADUNG AUFGEBRAUCHT",
		"v_no_protect": "KEIN SCHUTZ",
		"v_bilinear": "BILINEAR",
		"v_trilinear": "TRILINEAR",
		"v_aniso": "ANISOTROP %dX",
		"v_hard": "HART",
		"v_very_low": "SEHR NIEDRIG",
		"v_low": "NIEDRIG",
		"v_medium": "MITTEL",
		"v_high": "HOCH",
		"v_ultra": "ULTRA",
		"v_adaptive": "ADAPTIV",
		"v_fast": "SCHNELL",
		"v_top_left": "OBEN LINKS",
		"v_top_center": "OBEN MITTE",
		"v_top_right": "OBEN RECHTS",
		"v_bottom_left": "UNTEN LINKS",
		"v_bottom_center": "UNTEN MITTE",
		"v_bottom_right": "UNTEN RECHTS",
	},
	"TR": {
		"poem": "NEON VIZILDIYOR. KAPI ARKANDAN KAPANDI.\nMASADA KRUPİYE. KARŞISINDA SEN, OYUN BAŞLADI.\nKIRMIZI ÖLÜMDÜR, MAVİ İSE ŞANS -\nNAMLUDAKİ GERİ DÖNMEZ. BU, ÖLÜMLE DANS.",
		"question": "OYUNUNA NASIL BİRAZ\nHEYECAN KATMAK İSTERSİN?",
		"click": "[ TIKLA ]",
		"title": "MOD MENÜSÜ",
		"unofficial": "RESMİ OLMAYAN HAYRAN MODU - OYUNUN GELİŞTİRİCİSİNDEN DEĞİL",
		"credit": "MODU YAPAN: RHEINWOLF - OYUNU YAPAN: MIKE KLUBNIKA",
		"memory_aid": "HAFIZA YARDIMI",
		"memory_aid_desc": "KAÇ GERÇEK FİŞEK VE KURUSIKI KALDIĞINI GÖSTERİR.\nTELEFON VEYA BÜYÜTEÇLE GÖRÜLEN FİŞEKLER RENKLİ.\nSADECE KENDİN DE AKLINDA TUTABİLECEĞİN BİLGİ.",
		"cheat": "FİŞEK SIRASI",
		"cheat_desc": "TÜM FİŞEKLERİN TAM SIRASINI SÜREKLİ GÖSTERİR.\n{magnifier} VE {phone} ARTIK SANA ÇIKMAZ:\nDİĞER EŞYALARIN DAHA SIK ÇIKAR. KRUPİYE ONLARI YİNE ÇEKER.",
		"duel": "KRUPİYE HER ŞEYİ BİLİR",
		"duel_desc": "KRUPİYE HER FİŞEĞİ BİLİR. TEK BAŞINA = HARDCORE.\nFİŞEK SIRASI İLE = EŞİT ŞARTLARDA DÜELLO.\n{magnifier} VE {phone} ARTIK KRUPİYEYE ÇIKMAZ.",
		"size": "BÜYÜK GÖSTERGE",
		"size_desc": "FİŞEK GÖSTERGESİNİ İKİ KATINA ÇIKARIR.",
		"debug_log": "HATA AYIKLAMA KAYDI",
		"debug_log_desc": "MODUN YAPTIKLARINI, FPS'İ VE HATALARI ANINDA MODS\nKLASÖRÜNDEKİ BUCKSHOT_MODMENU.LOG'A YAZAR. EN FAZLA 128 MB.",
		"cheats": "HİLELER",
		"cheats_desc": "FİŞEK SIRASI, CANLAR, EŞYALAR, POMPALI TÜFEK.",
		"mods": "MODLAR",
		"mods_desc": "KRUPİYE HER ŞEYİ BİLİR, CANLAR, DOLUM BAŞINA FİŞEK VE EŞYA,\nEŞYA HAVUZU, ÖZEL EŞYA.",
		"n_on": "%d AÇIK",
		"eff_open": "SKOR TABLOSU AÇIK KALIR",
		"eff_confirm": "ONAYLAMAK İÇİN TEKRAR TIKLA",
		"this_ok": "BU OYUN: SKOR TABLOSU MÜMKÜN",
		"this_no": "BU OYUN: SKOR TABLOSU YOK - %s",
		"this_void": "BU OYUN: HİLELER ETKİSİZ (SKOR KORUMASI YOK)",
		"next_ok": "SONRAKİ OYUN: SKOR TABLOSU MÜMKÜN",
		"next_no": "SONRAKİ OYUN: SKOR TABLOSU YOK - %s",
		"was_cheat": "BİR HİLE AÇIKTI",
		"was_mod": "BİR MOD AÇIKTI",
		"on_cheat": "BİR HİLE AÇIK",
		"on_mod": "BİR MOD AÇIK",
		"cm_note": "HİLELER VE MODLAR TÜM OYUN İÇİN GEÇERLİ:\nSKOR TABLOSU YOK, STEAM BAŞARIMLARI YOK.",
		"tab_know": "BİLGİ",
		"tab_health": "CANLAR",
		"tab_items": "EŞYALAR",
		"tab_gun": "TÜFEK",
		"tab_rules": "KURALLAR",
		"tab_pool": "EŞYA HAVUZU",
		"tab_custom": "ÖZEL EŞYALAR",
		"ch_god": "ÖLÜMSÜZLÜK",
		"ch_god_desc": "ATIŞLAR VE SON KULLANMA TARİHİ GEÇMİŞ İLAÇ CANINI GÖTÜRMEZ.",
		"ch_refill": "CANLARI DOLDUR",
		"ch_refill_desc": "CANLARIN YENİDEN DOLU. SENİN SIRANDA.",
		"ch_dealer1": "KRUPİYE 1 CANA",
		"ch_dealer1_desc": "KRUPİYE 1 CANA DÜŞER. SENİN SIRANDA.",
		"ch_item": "EŞYA SEÇ",
		"ch_item_desc": "ÇANTADAN ÇEKTİĞİN HER EŞYA BU OLUR.\nEŞYA HAVUZUNDA OLMALI (BKZ. MODLAR).",
		"ch_items_n": "DOLUM BAŞINA EŞYALARIN",
		"ch_items_n_desc": "KAÇ EŞYA ÇEKECEĞİN. KRUPİYENİN SAYISI AYNI KALIR.",
		"ch_flip": "NAMLUDAKİ FİŞEĞİ ÇEVİR",
		"ch_flip_desc": "GERÇEK KURUSIKI OLUR, KURUSIKI GERÇEK OLUR. SENİN SIRANDA.",
		"ch_double": "ÇİFT HASAR",
		"ch_double_desc": "KRUPİYEYE ATIŞLARIN İKİ KAT CAN GÖTÜRÜR.",
		"ch_cuffed": "SONSUZ KELEPÇE",
		"ch_cuffed_desc": "KELEPÇELİ KRUPİYE SONRAKİ DOLUMA KADAR KELEPÇELİ KALIR.",
		"md_health": "CANLAR",
		"md_health_desc": "TURUN BAŞINDA İKİ TARAFIN CANLARI.\nDEĞİŞİKLİK SONRAKİ TURDAN İTİBAREN GEÇERLİ.",
		"md_shells": "DOLUM BAŞINA FİŞEK",
		"md_shells_desc": "GERÇEK VE KURUSIKI ORANI OYUNDAKİNE YAKIN KALIR.",
		"md_items": "DOLUM BAŞINA EŞYA",
		"md_items_desc": "SENİN VE KRUPİYE İÇİN, İLK TURDA DA.\n0 = EŞYA YOK.",
		"pool_desc": "ÇANTADAN HANGİ EŞYALARIN ÇIKABİLECEĞİ.\nAÇIK = O EŞYAYI İÇERMEYEN OYUN MODUNDA DA.",
		"pool_small": "EŞYA HAVUZU ÇOK KÜÇÜK: OYUNUN KENDİ HAVUZU KULLANILIYOR.",
		"md_back": "FİŞEK ARKAYA",
		"md_back_desc": "SADECE SANA ÖZEL BİR EŞYA: NAMLUDAKİ FİŞEK EN ARKAYA\nGİDER, SIRADAKİ ÖNE GELİR. DOLUM BAŞINA KAÇ KEZ.",
		"md_back_use": "FİŞEĞİ ARKAYA GÖNDER",
		"md_back_use_desc": "SENİN SIRANDA. OYUNDA F2 İLE DE.",
		"md_back_box": "ÇANTADA",
		"md_back_box_desc": "FİŞEK ARKAYA GERÇEK BİR EŞYA OLARAK: ÇANTADAN ÇIKAR,\nSADECE SANA. AYNI ANDA EN FAZLA BU KADAR.",
		"box_desc": "FİŞEK YATAĞINDAKİ MEVCUT\nFİŞEĞİ EN ARKAYA GÖNDERİR.",
		"back_done": "FİŞEK ARKAYA GÖNDERİLDİ",
		"scores_note": "OYUN SKORLARI SADECE YA HEP YA HİÇ MODUNDA YÜKLER.",
		"f1_close": "F1 = KAPAT",
		"close": "[ KAPAT ]",
		"live": "GERÇEK %d",
		"blank": "KURUSIKI %d",
		"hud_yellow": "SARI = NAMLUDA",
		"hud_gray": "GRİ = BİLİNMİYOR",
		"hud_flipped": "NAMLUDA: TERS ÇEVRİLDİ, BİLİNMİYOR",
		"hud_duel": "DÜELLO",
		"hud_hardcore": "HARDCORE",
		"hud_cheat": "HİLELER",
		"hud_mod": "MODLAR",
		"hud_no_protect": "HİLELER KAPALI: SKOR KORUMASI YOK",
		"hud_hint": "F1 = MOD MENÜSÜ",
		"hud_back": "F2 = FİŞEK ARKAYA (%d KALDI)",
		"board_yes": "SKOR TABLOSU: EVET",
		"board_no": "SKOR TABLOSU: HAYIR",
		"mp_off": "MOD MENÜSÜ ÇOK OYUNCULUDA KAPALI",
		"beta_crash": "İŞLEME SINIRI YİNE 2X: SON OYUN DÜZGÜN KAPANMADI",
		"log_fallback": "KAYIT: OYUN KLASÖRÜNE YAZILAMIYOR, AYARLAR KLASÖRÜNE KAYDEDİLDİ",
		"graphics": "GRAFİK",
		"graphics_desc": "ÇÖZÜNÜRLÜK, KENAR YUMUŞATMA, GÖLGELER, PARLAKLIK, VSYNC, FPS.",
		"gfx_hint": "TIKLA = SONRAKİ DEĞER - SAĞ TIK = ÖNCEKİ DEĞER",
		"tab_quality": "KALİTE",
		"tab_details": "AYRINTILAR",
		"tab_screen": "EKRAN",
		"gfx_res": "3D ÇÖZÜNÜRLÜK",
		"gfx_res_desc": "ORİJİNAL = 960X540, YEREL = EKRANIN. DAHA YÜKSEK = AĞIR.",
		"gfx_ss": "SÜPER ÖRNEKLEME",
		"gfx_ss_desc": "3D ÇÖZÜNÜRLÜĞÜ İŞLEME SINIRINA KADAR KATLAR. AĞIR.",
		"gfx_limit": "İŞLEME SINIRI",
		"gfx_limit_desc": "2X = MOTOR SINIRI: 3D HER KENARDA EKRANININ EN FAZLA 2 KATI.\n4X-16X = BETA: 4-16 KATINA KADAR, SONRA KÜÇÜLTÜLÜR. ÇOK AĞIR.\nÖNCE MSAA/TAA'YI KAPAT, YOKSA OYUN DONABİLİR.",
		"gfx_upscale": "ÖLÇEKLEME",
		"gfx_upscale_desc": "YALNIZCA YEREL ÇÖZÜNÜRLÜĞÜN ALTINDA. FSR 1.0 DAHA NET.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "3D KENARLARI YUMUŞATIR. ÇOK PERFORMANS İSTER.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "KENARLARI YUMUŞATIR. NEREDEYSE BEDAVA, BİRAZ DAHA YUMUŞAK.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "KENARLARI VE TİTREMEYİ YUMUŞATIR. HAREKETTE BULANIKLAŞABİLİR.",
		"gfx_filter": "DOKU FİLTRESİ",
		"gfx_filter_desc": "ORİJİNAL = PİKSEL GÖRÜNÜM. ANİZOTROPİK = AÇIDA DA NET.",
		"gfx_shadow_res": "GÖLGE ÇÖZÜNÜRLÜĞÜ",
		"gfx_shadow_res_desc": "ORİJİNAL = 4096. DÜŞÜK = KABA, YÜKSEK = NET.\nYÜKSEK DEĞER BELLEK VE FPS YER. (MAKS) = GPU SINIRI.",
		"gfx_shadow_filter": "GÖLGE FİLTRESİ",
		"gfx_shadow_filter_desc": "YUMUŞAK GÖLGE KENARLARI. ORİJİNAL = DÜŞÜK. YÜKSEK/ULTRA AĞIR.",
		"gfx_bloom": "PARILTI",
		"gfx_bloom_desc": "PARLAK IŞIKLARIN ÇEVRESİNDE YUMUŞAK IŞIMA. ORİJİNALDE YOK.",
		"gfx_retro": "RETRO FİLTRE",
		"gfx_retro_desc": "OYUNUN RENK AZALTMASI. KAPALI = YUMUŞAK RENKLER.",
		"gfx_bright": "PARLAKLIK",
		"gfx_bright_desc": "3D SAHNEYİ AYDINLATIR YA DA KARARTIR. MENÜLER VE YAZILAR AYNI.",
		"gfx_sharpen": "KESKİNLEŞTİRME",
		"gfx_sharpen_desc": "3D GÖRÜNTÜYÜ KESKİNLEŞTİRİR. NEREDEYSE BEDAVA.",
		"gfx_deband": "BANT GİDERME",
		"gfx_deband_desc": "KOYU GEÇİŞLERDEKİ RENK BANTLARINI YUMUŞATIR. RETROSUZ İYİ.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "AÇIK = YIRTILMA YOK. KAPALI = DAHA ÇOK FPS, YIRTILMA OLABİLİR.\nUYARLAMALI = YALNIZ YAVAŞKEN YIRTILIR. HIZLI = AZ GECİKME.",
		"gfx_fpslimit": "FPS SINIRI",
		"gfx_fpslimit_desc": "KARE HIZINI SINIRLAR: DAHA AZ ISI VE FAN SESİ.",
		"gfx_fps": "FPS GÖSTERGESİ",
		"gfx_fps_desc": "FPS VE 3D ÇÖZÜNÜRLÜĞÜ SEÇİLEN YERDE GÖSTERİR.",
		"gfx_hud_pos": "FİŞEK GÖSTERGESİ",
		"gfx_hud_pos_desc": "FİŞEKLERİN VE SKOR TABLOSU SATIRININ YERİ.",
		"gfx_reset": "[ SIFIRLA ]",
		"back": "[ GERİ ]",
		"v_original": "ORİJİNAL",
		"v_native": "YEREL",
		"v_max": "MAKS",
		"v_beta": "BETA",
		"v_custom": "ÖZEL",
		"v_on": "AÇIK",
		"v_off": "KAPALI",
		"v_random": "RASTGELE",
		"v_use": "KULLAN",
		"v_not_in_pool": "HAVUZDA YOK",
		"v_dealer_only": "SADECE KRUPİYE",
		"v_you_only": "SADECE SEN",
		"v_done": "TAMAM",
		"v_your_turn": "SADECE SENİN SIRANDA",
		"v_in_game": "SADECE OYUNDA",
		"v_not_now": "ŞU AN OLMAZ",
		"v_none_left": "BU DOLUMDA KALMADI",
		"v_no_protect": "KORUMA YOK",
		"v_bilinear": "BİLİNEER",
		"v_trilinear": "TRİLİNEER",
		"v_aniso": "ANİZOTROPİK %dX",
		"v_hard": "SERT",
		"v_very_low": "ÇOK DÜŞÜK",
		"v_low": "DÜŞÜK",
		"v_medium": "ORTA",
		"v_high": "YÜKSEK",
		"v_ultra": "ULTRA",
		"v_adaptive": "UYARLAMALI",
		"v_fast": "HIZLI",
		"v_top_left": "SOL ÜST",
		"v_top_center": "ÜST ORTA",
		"v_top_right": "SAĞ ÜST",
		"v_bottom_left": "SOL ALT",
		"v_bottom_center": "ALT ORTA",
		"v_bottom_right": "SAĞ ALT",
	},
	"UA": {
		"poem": "ГУДЕ НЕОН. ГРЮКНУЛИ ДВЕРІ НАРАЗ.\nЗА СТОЛОМ - КРУП'Є. НАВПРОТИ - ТИ. ЦЕ ТВІЙ ЧАС.\nЧЕРВОНИЙ - СМЕРТЬ, А СИНІЙ - ЦЕ ФАРТ.\nЩО В СТВОЛІ - ТОГО НЕ ВЕРНЕШ. ТАКИЙ АЗАРТ.",
		"question": "ЯК ТИ ХОЧЕШ ДОДАТИ\nГОСТРОТИ СВОЇЙ ГРІ?",
		"click": "[ НАТИСНИ ]",
		"title": "МОД-МЕНЮ",
		"unofficial": "НЕОФІЦІЙНИЙ ФАНАТСЬКИЙ МОД - НЕ ВІД РОЗРОБНИКА ГРИ",
		"credit": "АВТОР МОДУ: RHEINWOLF - АВТОР ГРИ: MIKE KLUBNIKA",
		"memory_aid": "ПІДКАЗКА",
		"memory_aid_desc": "ПОКАЗУЄ, СКІЛЬКИ ЛИШИЛОСЯ БОЙОВИХ І ХОЛОСТИХ.\nНАБОЇ, ПОКАЗАНІ ТЕЛЕФОНОМ АБО ЛУПОЮ, КОЛЬОРОВІ.\nЛИШЕ ТЕ, ЩО МОЖНА ЗАПАМ'ЯТАТИ САМОСТІЙНО.",
		"cheat": "ПОРЯДОК НАБОЇВ",
		"cheat_desc": "ЗАВЖДИ ПОКАЗУЄ ТОЧНИЙ ПОРЯДОК УСІХ НАБОЇВ.\n{magnifier} І {phone} ТОБІ БІЛЬШЕ НЕ ВИПАДАЮТЬ:\nІНШІ ПРЕДМЕТИ ЧАСТІШЕ. КРУП'Є ЇХ І ДАЛІ ОТРИМУЄ.",
		"duel": "КРУП'Є ЗНАЄ ВСЕ",
		"duel_desc": "КРУП'Є ЗНАЄ КОЖЕН ПАТРОН. ОКРЕМО = ХАРДКОР.\nІЗ ПОРЯДКОМ НАБОЇВ = ДУЕЛЬ НА РІВНИХ.\n{magnifier} І {phone} КРУП'Є БІЛЬШЕ НЕ ВИПАДАЮТЬ.",
		"size": "ВЕЛИКА ПАНЕЛЬ",
		"size_desc": "ЗБІЛЬШУЄ ПАНЕЛЬ ПАТРОНІВ ВДВІЧІ.",
		"debug_log": "ЖУРНАЛ НАЛАГОДЖЕННЯ",
		"debug_log_desc": "ЗАПИСУЄ ДІЇ МОДА, FPS І ПОМИЛКИ В РЕАЛЬНОМУ ЧАСІ\nУ BUCKSHOT_MODMENU.LOG У ТЕЦІ MODS. ДО 128 МБ.",
		"cheats": "ЧИТИ",
		"cheats_desc": "ПОРЯДОК НАБОЇВ, ЖИТТЯ, ПРЕДМЕТИ, ДРОБОВИК.",
		"mods": "МОДИ",
		"mods_desc": "КРУП'Є ЗНАЄ ВСЕ, ЖИТТЯ, НАБОЇ ТА ПРЕДМЕТИ ЗА ЗАРЯДЖАННЯ,\nНАБІР ПРЕДМЕТІВ, ВЛАСНИЙ ПРЕДМЕТ.",
		"n_on": "УВІМК: %d",
		"eff_open": "ТАБЛИЦЯ ЛІДЕРІВ ВІДКРИТА",
		"eff_confirm": "НАТИСНИ ЩЕ РАЗ, ЩОБ ПІДТВЕРДИТИ",
		"this_ok": "ЦЕЙ ЗАБІГ: ТАБЛИЦЯ ЛІДЕРІВ ДОСТУПНА",
		"this_no": "ЦЕЙ ЗАБІГ: БЕЗ ТАБЛИЦІ ЛІДЕРІВ - %s",
		"this_void": "ЦЕЙ ЗАБІГ: ЧИТИ НЕ ПРАЦЮЮТЬ (НЕМАЄ ЗАХИСТУ ТАБЛИЦІ)",
		"next_ok": "НАСТУПНИЙ ЗАБІГ: ТАБЛИЦЯ ЛІДЕРІВ ДОСТУПНА",
		"next_no": "НАСТУПНИЙ ЗАБІГ: БЕЗ ТАБЛИЦІ ЛІДЕРІВ - %s",
		"was_cheat": "БУВ УВІМКНЕНИЙ ЧИТ",
		"was_mod": "БУВ УВІМКНЕНИЙ МОД",
		"on_cheat": "УВІМКНЕНО ЧИТ",
		"on_mod": "УВІМКНЕНО МОД",
		"cm_note": "ЧИТИ ТА МОДИ ДІЮТЬ НА ВЕСЬ ЗАБІГ:\nБЕЗ ТАБЛИЦІ ЛІДЕРІВ І ДОСЯГНЕНЬ STEAM.",
		"tab_know": "ЗНАННЯ",
		"tab_health": "ЖИТТЯ",
		"tab_items": "ПРЕДМЕТИ",
		"tab_gun": "ДРОБОВИК",
		"tab_rules": "ПРАВИЛА",
		"tab_pool": "НАБІР ПРЕДМЕТІВ",
		"tab_custom": "ВЛАСНІ ПРЕДМЕТИ",
		"ch_god": "НЕВРАЗЛИВІСТЬ",
		"ch_god_desc": "ПОСТРІЛИ Й ПРОСТРОЧЕНІ ЛІКИ НЕ ЗАБИРАЮТЬ У ТЕБЕ ЖИТТЯ.",
		"ch_refill": "ВІДНОВИТИ ЖИТТЯ",
		"ch_refill_desc": "ТВОЇ ЖИТТЯ ЗНОВУ ПОВНІ. У СВІЙ ХІД.",
		"ch_dealer1": "КРУП'Є НА 1 ЖИТТЯ",
		"ch_dealer1_desc": "У КРУП'Є ЛИШАЄТЬСЯ 1 ЖИТТЯ. У СВІЙ ХІД.",
		"ch_item": "ОБРАТИ ПРЕДМЕТ",
		"ch_item_desc": "КОЖЕН ПРЕДМЕТ ІЗ ВАЛІЗИ БУДЕ ЦИМ.\nВІН МАЄ БУТИ В НАБОРІ ПРЕДМЕТІВ (ДИВ. МОДИ).",
		"ch_items_n": "ТВОЇ ПРЕДМЕТИ ЗА ЗАРЯДЖАННЯ",
		"ch_items_n_desc": "СКІЛЬКИ ПРЕДМЕТІВ ТИ БЕРЕШ. У КРУП'Є ЧИСЛО НЕ ЗМІНЮЄТЬСЯ.",
		"ch_flip": "ПЕРЕВЕРНУТИ НАБІЙ У СТВОЛІ",
		"ch_flip_desc": "БОЙОВИЙ СТАЄ ХОЛОСТИМ, ХОЛОСТИЙ - БОЙОВИМ. У СВІЙ ХІД.",
		"ch_double": "ПОДВІЙНА ШКОДА",
		"ch_double_desc": "ТВОЇ ПОСТРІЛИ В КРУП'Є ЗАБИРАЮТЬ ВДВІЧІ БІЛЬШЕ ЖИТТІВ.",
		"ch_cuffed": "ВІЧНІ НАРУЧНИКИ",
		"ch_cuffed_desc": "КРУП'Є В НАРУЧНИКАХ ЛИШАЄТЬСЯ В НИХ ДО НАСТУПНОГО ЗАРЯДЖАННЯ.",
		"md_health": "ЖИТТЯ",
		"md_health_desc": "ЖИТТЯ ОБОХ СТОРІН НА ПОЧАТКУ РАУНДУ.\nЗМІНА ДІЄ З НАСТУПНОГО РАУНДУ.",
		"md_shells": "НАБОЇВ ЗА ЗАРЯДЖАННЯ",
		"md_shells_desc": "БОЙОВІ Й ХОЛОСТІ ПРИБЛИЗНО У ПРОПОРЦІЇ ГРИ.",
		"md_items": "ПРЕДМЕТІВ ЗА ЗАРЯДЖАННЯ",
		"md_items_desc": "ДЛЯ ТЕБЕ Й КРУП'Є, ТАКОЖ У ПЕРШОМУ РАУНДІ.\n0 = БЕЗ ПРЕДМЕТІВ.",
		"pool_desc": "ЯКІ ПРЕДМЕТИ МОЖУТЬ ВИПАСТИ З ВАЛІЗИ.\nУВІМК = НАВІТЬ У РЕЖИМІ, ДЕ ЦЬОГО ПРЕДМЕТА НЕМАЄ.",
		"pool_small": "НАБІР ПРЕДМЕТІВ ЗАМАЛИЙ: ВИКОРИСТОВУЄТЬСЯ НАБІР ГРИ.",
		"md_back": "НАБІЙ НАЗАД",
		"md_back_desc": "ВЛАСНИЙ ПРЕДМЕТ ЛИШЕ ДЛЯ ТЕБЕ: НАБІЙ ЗІ СТВОЛА ЙДЕ\nВ КІНЕЦЬ, НА ЙОГО МІСЦЕ - НАСТУПНИЙ.\nСКІЛЬКИ РАЗІВ ЗА ЗАРЯДЖАННЯ.",
		"md_back_use": "ВІДПРАВИТИ НАБІЙ НАЗАД",
		"md_back_use_desc": "У СВІЙ ХІД. У ГРІ ТАКОЖ КЛАВІШЕЮ F2.",
		"md_back_box": "У ВАЛІЗІ",
		"md_back_box_desc": "НАБІЙ НАЗАД ЯК СПРАВЖНІЙ ПРЕДМЕТ: ВИПАДАЄ\nЗ ВАЛІЗИ, ЛИШЕ ТОБІ. НЕ БІЛЬШЕ СТІЛЬКОХ ВОДНОЧАС.",
		"box_desc": "ВІДПРАВЛЯЄ ПОТОЧНИЙ ПАТРОН\nІЗ НАБІЙНИКА В КІНЕЦЬ.",
		"back_done": "НАБІЙ ВІДПРАВЛЕНО НАЗАД",
		"scores_note": "ГРА ЗАВАНТАЖУЄ РАХУНОК ЛИШЕ В РЕЖИМІ\n«УДВІЧІ БІЛЬШЕ АБО НІЧОГО».",
		"f1_close": "F1 = ЗАКРИТИ",
		"close": "[ ЗАКРИТИ ]",
		"live": "БОЙОВИХ %d",
		"blank": "ХОЛОСТИХ %d",
		"hud_yellow": "ЖОВТИЙ = У СТВОЛІ",
		"hud_gray": "СІРИЙ = НЕВІДОМО",
		"hud_flipped": "У СТВОЛІ: ІНВЕРТОВАНО, НЕВІДОМО",
		"hud_duel": "ДУЕЛЬ",
		"hud_hardcore": "ХАРДКОР",
		"hud_cheat": "ЧИТИ",
		"hud_mod": "МОДИ",
		"hud_no_protect": "ЧИТИ ВИМК.: НЕМАЄ ЗАХИСТУ ТАБЛИЦІ",
		"hud_hint": "F1 = МОД-МЕНЮ",
		"hud_back": "F2 = НАБІЙ НАЗАД (ЗАЛИШИЛОСЬ %d)",
		"board_yes": "ТАБЛИЦЯ ЛІДЕРІВ: ТАК",
		"board_no": "ТАБЛИЦЯ ЛІДЕРІВ: НІ",
		"mp_off": "МОД-МЕНЮ ВИМКНЕНО В МУЛЬТИПЛЕЄРІ",
		"beta_crash": "МЕЖА РЕНДЕРИНГУ ЗНОВУ 2X: МИНУЛА ГРА ЗАВЕРШИЛАСЯ НЕКОРЕКТНО",
		"log_fallback": "ЖУРНАЛ: ТЕКА ГРИ ЗАКРИТА ДЛЯ ЗАПИСУ, ЗБЕРЕЖЕНО В ТЕЦІ НАЛАШТУВАНЬ",
		"graphics": "ГРАФІКА",
		"graphics_desc": "РОЗДІЛЬНІСТЬ, ЗГЛАДЖУВАННЯ, ТІНІ, ЯСКРАВІСТЬ, VSYNC, FPS.",
		"gfx_hint": "КЛІК = НАСТУПНЕ ЗНАЧЕННЯ - ПРАВИЙ КЛІК = ПОПЕРЕДНЄ",
		"tab_quality": "ЯКІСТЬ",
		"tab_details": "ДЕТАЛІ",
		"tab_screen": "ЕКРАН",
		"gfx_res": "3D-РОЗДІЛЬНІСТЬ",
		"gfx_res_desc": "ОРИГІНАЛ = 960X540, РІДНА = ВАШ ЕКРАН. ВИЩЕ = ВИМОГЛИВО.",
		"gfx_ss": "СУПЕРСЕМПЛІНГ",
		"gfx_ss_desc": "МНОЖИТЬ 3D-РОЗДІЛЬНІСТЬ ДО МЕЖІ РЕНДЕРИНГУ. ВИМОГЛИВО.",
		"gfx_limit": "МЕЖА РЕНДЕРИНГУ",
		"gfx_limit_desc": "2X = МЕЖА РУШІЯ: 3D ДО 2X ВАШОГО ЕКРАНА ЗА КОЖНОЮ СТОРОНОЮ.\n4X-16X = БЕТА: ДО 4-16 РАЗІВ, ПОТІМ ЗМЕНШУЄТЬСЯ. ДУЖЕ ВАЖКО.\nСПЕРШУ ВИМКНІТЬ MSAA/TAA: ГРА МОЖЕ ЗАВИСНУТИ.",
		"gfx_upscale": "МАСШТАБУВАННЯ",
		"gfx_upscale_desc": "ЛИШЕ НИЖЧЕ РІДНОЇ РОЗДІЛЬНОСТІ. FSR 1.0 ЧІТКІШЕ.",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "ЗГЛАДЖУЄ 3D-КРАЇ. СИЛЬНО НАВАНТАЖУЄ.",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "ЗГЛАДЖУЄ КРАЇ. МАЙЖЕ БЕЗКОШТОВНО, ТРОХИ М'ЯКШЕ.",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "ЗГЛАДЖУЄ КРАЇ ТА МЕРЕХТІННЯ. У РУСІ МОЖЕ РОЗМАЗУВАТИ.",
		"gfx_filter": "ФІЛЬТР ТЕКСТУР",
		"gfx_filter_desc": "ОРИГІНАЛ = ПІКСЕЛЬНИЙ ВИГЛЯД. АНІЗОТРОПНИЙ = ЧІТКО ПІД КУТОМ.",
		"gfx_shadow_res": "РОЗДІЛЬНІСТЬ ТІНЕЙ",
		"gfx_shadow_res_desc": "ОРИГІНАЛ = 4096. НИЖЧЕ = ГРУБІШЕ, ВИЩЕ = ЧІТКІШЕ.\nВИЩЕ = БІЛЬШЕ ПАМ'ЯТІ, МЕНШЕ FPS. (МАКС) = МЕЖА ВІДЕОКАРТИ.",
		"gfx_shadow_filter": "ФІЛЬТР ТІНЕЙ",
		"gfx_shadow_filter_desc": "М'ЯКІ КРАЇ ТІНЕЙ. ОРИГІНАЛ = НИЗЬКИЙ. ВИСОКИЙ/УЛЬТРА ВАЖКІ.",
		"gfx_bloom": "СЯЙВО",
		"gfx_bloom_desc": "М'ЯКИЙ ОРЕОЛ НАВКОЛО ЯСКРАВОГО СВІТЛА. НЕМАЄ В ОРИГІНАЛІ.",
		"gfx_retro": "РЕТРО-ФІЛЬТР",
		"gfx_retro_desc": "ЗМЕНШЕННЯ КОЛЬОРІВ У ГРІ. ВИМК = ПЛАВНІ КОЛЬОРИ.",
		"gfx_bright": "ЯСКРАВІСТЬ",
		"gfx_bright_desc": "СВІТЛІША АБО ТЕМНІША 3D-СЦЕНА. МЕНЮ Й ТЕКСТ НЕ ЗМІНЮЮТЬСЯ.",
		"gfx_sharpen": "РІЗКІСТЬ",
		"gfx_sharpen_desc": "ПІДВИЩУЄ РІЗКІСТЬ 3D-КАРТИНКИ. МАЙЖЕ БЕЗКОШТОВНО.",
		"gfx_deband": "ДЕБЕНДИНГ",
		"gfx_deband_desc": "ПРИБИРАЄ КОЛЬОРОВІ СМУГИ В ТЕМНИХ ГРАДІЄНТАХ. КРАЩЕ БЕЗ РЕТРО.",
		"gfx_vsync": "VSYNC",
		"gfx_vsync_desc": "УВІМК = БЕЗ РОЗРИВІВ. ВИМК = БІЛЬШЕ FPS, МОЖЛИВІ РОЗРИВИ.\nАДАПТИВНИЙ = РОЗРИВИ ПРИ ПРОСІДАННЯХ. ШВИДКИЙ = МЕНША ЗАТРИМКА.",
		"gfx_fpslimit": "ЛІМІТ FPS",
		"gfx_fpslimit_desc": "ОБМЕЖУЄ ЧАСТОТУ КАДРІВ: МЕНШЕ НАГРІВУ Й ШУМУ.",
		"gfx_fps": "ПОКАЗ FPS",
		"gfx_fps_desc": "ПОКАЗУЄ FPS І 3D-РОЗДІЛЬНІСТЬ У ВИБРАНОМУ МІСЦІ.",
		"gfx_hud_pos": "ПАНЕЛЬ ПАТРОНІВ",
		"gfx_hud_pos_desc": "ДЕ ПОКАЗАНО ПАТРОНИ Й РЯДОК ТАБЛИЦІ ЛІДЕРІВ.",
		"gfx_reset": "[ СКИНУТИ ]",
		"back": "[ НАЗАД ]",
		"v_original": "ОРИГІНАЛ",
		"v_native": "РІДНА",
		"v_max": "МАКС",
		"v_beta": "БЕТА",
		"v_custom": "СВОЄ",
		"v_on": "УВІМК",
		"v_off": "ВИМК",
		"v_random": "ВИПАДКОВО",
		"v_use": "ЗАСТОСУВАТИ",
		"v_not_in_pool": "НЕМАЄ В НАБОРІ",
		"v_dealer_only": "ЛИШЕ КРУП'Є",
		"v_you_only": "ЛИШЕ ТИ",
		"v_done": "ГОТОВО",
		"v_your_turn": "ЛИШЕ У СВІЙ ХІД",
		"v_in_game": "ЛИШЕ В ГРІ",
		"v_not_now": "ЗАРАЗ НЕМОЖЛИВО",
		"v_none_left": "У ЦЬОМУ ЗАРЯДЖАННІ БІЛЬШЕ НЕМАЄ",
		"v_no_protect": "НЕМАЄ ЗАХИСТУ",
		"v_bilinear": "БІЛІНІЙНИЙ",
		"v_trilinear": "ТРИЛІНІЙНИЙ",
		"v_aniso": "АНІЗОТРОПНИЙ %dX",
		"v_hard": "ЖОРСТКИЙ",
		"v_very_low": "ДУЖЕ НИЗЬКИЙ",
		"v_low": "НИЗЬКИЙ",
		"v_medium": "СЕРЕДНІЙ",
		"v_high": "ВИСОКИЙ",
		"v_ultra": "УЛЬТРА",
		"v_adaptive": "АДАПТИВНИЙ",
		"v_fast": "ШВИДКИЙ",
		"v_top_left": "ЗЛІВА ВГОРІ",
		"v_top_center": "ВГОРІ ПО ЦЕНТРУ",
		"v_top_right": "СПРАВА ВГОРІ",
		"v_bottom_left": "ЗЛІВА ВНИЗУ",
		"v_bottom_center": "ВНИЗУ ПО ЦЕНТРУ",
		"v_bottom_right": "СПРАВА ВНИЗУ",
	},
	"ZHS": {
		"poem": "霓虹嗡嗡作响，铁门紧闭。\n桌边是庄家，对面是你。\n红色是死亡，蓝色是运气——\n上了膛的那一发，谁也收不回去。",
		"question": "你想怎样给你的游戏\n来点刺激？",
		"click": "[ 点击 ]",
		"title": "模组菜单",
		"unofficial": "非官方粉丝模组 - 并非游戏开发者制作",
		"credit": "模组作者：RHEINWOLF - 游戏作者：MIKE KLUBNIKA",
		"memory_aid": "记忆辅助",
		"memory_aid_desc": "显示剩余的实弹和空包弹数量。\n用电话或放大镜看到的子弹会显示颜色。\n只显示你自己也能记住的信息。",
		"cheat": "子弹顺序",
		"cheat_desc": "始终显示所有子弹的确切顺序。\n你不会再抽到{magnifier}和{phone}，\n其他道具因此更常出现。庄家照常会抽到。",
		"duel": "庄家全知",
		"duel_desc": "庄家知道每一发子弹。单独开启 = 硬核模式。\n配合子弹顺序 = 势均力敌的决斗。\n庄家不会再抽到{magnifier}和{phone}。",
		"size": "放大显示",
		"size_desc": "将子弹显示放大一倍。",
		"debug_log": "调试日志",
		"debug_log_desc": "实时记录模组的操作、FPS 和错误，\n写入 MODS 文件夹中的 BUCKSHOT_MODMENU.LOG，最多 128 MB。",
		"cheats": "作弊",
		"cheats_desc": "子弹顺序、生命、道具、霰弹枪。",
		"mods": "模组",
		"mods_desc": "庄家全知、生命、每次装弹的子弹和道具数量、道具池、自制道具。",
		"n_on": "%d 项开启",
		"eff_open": "排行榜保持开放",
		"eff_confirm": "再次点击以确认",
		"this_ok": "本局：可上排行榜",
		"this_no": "本局：不计入排行榜 - %s",
		"this_void": "本局：作弊无效（缺少排行榜保护）",
		"next_ok": "下一局：可上排行榜",
		"next_no": "下一局：不计入排行榜 - %s",
		"was_cheat": "曾开启作弊",
		"was_mod": "曾开启模组",
		"on_cheat": "已开启作弊",
		"on_mod": "已开启模组",
		"cm_note": "作弊和模组对整局有效：\n不计入排行榜，没有 STEAM 成就。",
		"tab_know": "情报",
		"tab_health": "生命",
		"tab_items": "道具",
		"tab_gun": "霰弹枪",
		"tab_rules": "规则",
		"tab_pool": "道具池",
		"tab_custom": "自制道具",
		"ch_god": "无敌",
		"ch_god_desc": "射击和过期药品不会让你失去生命。",
		"ch_refill": "回满生命",
		"ch_refill_desc": "你的生命恢复至满。仅在你的回合。",
		"ch_dealer1": "庄家剩 1 条命",
		"ch_dealer1_desc": "庄家降至 1 条命。仅在你的回合。",
		"ch_item": "指定道具",
		"ch_item_desc": "你从手提箱抽到的每个道具都是它。\n它必须在道具池中（见模组）。",
		"ch_items_n": "每次装弹你的道具数",
		"ch_items_n_desc": "你抽取的道具数量。庄家的数量不变。",
		"ch_flip": "反转膛内子弹",
		"ch_flip_desc": "实弹变空包弹，空包弹变实弹。仅在你的回合。",
		"ch_double": "双倍伤害",
		"ch_double_desc": "你射向庄家的子弹造成双倍生命损失。",
		"ch_cuffed": "无尽手铐",
		"ch_cuffed_desc": "被铐住的庄家直到下次装弹都保持被铐。",
		"md_health": "生命",
		"md_health_desc": "每轮开始时双方的生命。\n更改从下一轮开始生效。",
		"md_shells": "每次装弹的子弹数",
		"md_shells_desc": "实弹和空包弹的比例与游戏大致相同。",
		"md_items": "每次装弹的道具数",
		"md_items_desc": "你和庄家都适用，第一轮也一样。\n0 = 没有道具。",
		"pool_desc": "哪些道具可以从手提箱里出现。\n开 = 在不含该道具的游戏模式中也会出现。",
		"pool_small": "道具池太小：使用游戏自带的道具池。",
		"md_back": "子弹移到最后",
		"md_back_desc": "只属于你的自制道具：把膛内子弹移到最后，\n下一发顶上。每次装弹可用的次数。",
		"md_back_use": "把子弹移到最后",
		"md_back_use_desc": "仅在你的回合。游戏中也可按 F2。",
		"md_back_box": "手提箱中出现",
		"md_back_box_desc": "子弹移到最后作为真正的道具：只为你\n从手提箱里出现。同时最多持有这么多。",
		"box_desc": "把弹膛中当前的子弹\n移到最后。",
		"back_done": "子弹已移到最后",
		"scores_note": "游戏仅在“加倍还是放弃”模式中上传分数。",
		"f1_close": "F1 = 关闭",
		"close": "[ 关闭 ]",
		"live": "实弹 %d",
		"blank": "空包弹 %d",
		"hud_yellow": "黄色 = 在膛内",
		"hud_gray": "灰色 = 未知",
		"hud_flipped": "膛内：已反转，未知",
		"hud_duel": "决斗",
		"hud_hardcore": "硬核",
		"hud_cheat": "作弊",
		"hud_mod": "模组",
		"hud_no_protect": "作弊已关闭：缺少排行榜保护",
		"hud_hint": "F1 = 模组菜单",
		"hud_back": "F2 = 子弹移到最后（剩余 %d 次）",
		"board_yes": "排行榜：是",
		"board_no": "排行榜：否",
		"mp_off": "多人模式下模组菜单已关闭",
		"beta_crash": "渲染上限已恢复为2X：上次游戏未正常退出",
		"log_fallback": "调试日志：游戏文件夹无法写入，已保存到设置文件夹",
		"graphics": "画面",
		"graphics_desc": "分辨率、抗锯齿、阴影、亮度、垂直同步、FPS。",
		"gfx_hint": "点击 = 下一个值 - 右键 = 上一个值",
		"tab_quality": "画质",
		"tab_details": "细节",
		"tab_screen": "显示",
		"gfx_res": "3D分辨率",
		"gfx_res_desc": "原版 = 960X540，原生 = 你的屏幕。越高负担越重。",
		"gfx_ss": "超采样",
		"gfx_ss_desc": "将3D分辨率倍增，直到渲染上限。负担很重。",
		"gfx_limit": "渲染上限",
		"gfx_limit_desc": "2X = 引擎上限：3D每边最多为屏幕的2倍。\n4X-16X = 测试版：最多4-16倍，再缩小显示。负担极重。\n请先关闭MSAA/TAA，否则游戏可能卡死。",
		"gfx_upscale": "放大方式",
		"gfx_upscale_desc": "仅在低于原生分辨率时生效。FSR 1.0 更清晰。",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "平滑3D边缘。非常吃性能。",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "平滑边缘。几乎不吃性能，稍微变软。",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "平滑边缘和闪烁。移动时可能拖影。",
		"gfx_filter": "纹理过滤",
		"gfx_filter_desc": "原版 = 保留像素风格。各向异性 = 斜看也清晰。",
		"gfx_shadow_res": "阴影分辨率",
		"gfx_shadow_res_desc": "原版 = 4096。越低越粗糙，越高越清晰。\n越高越占显存和FPS。(最大) = 显卡上限。",
		"gfx_shadow_filter": "阴影过滤",
		"gfx_shadow_filter_desc": "柔化阴影边缘。原版 = 低。高和极致非常吃性能。",
		"gfx_bloom": "泛光",
		"gfx_bloom_desc": "明亮灯光周围的柔和光晕。原版没有此效果。",
		"gfx_retro": "复古滤镜",
		"gfx_retro_desc": "游戏的减色效果。关 = 色彩平滑。",
		"gfx_bright": "亮度",
		"gfx_bright_desc": "让3D场景更亮或更暗。菜单和文字不变。",
		"gfx_sharpen": "锐化",
		"gfx_sharpen_desc": "锐化3D画面。几乎不吃性能。",
		"gfx_deband": "去色带",
		"gfx_deband_desc": "平滑暗部渐变中的色阶。关闭复古滤镜时效果最好。",
		"gfx_vsync": "垂直同步",
		"gfx_vsync_desc": "开 = 无画面撕裂。关 = FPS更高，但画面可能撕裂。\n自适应 = 仅在卡顿时撕裂。快速 = 无撕裂，延迟更低。",
		"gfx_fpslimit": "FPS上限",
		"gfx_fpslimit_desc": "限制帧率：减少发热和风扇噪音。",
		"gfx_fps": "FPS显示",
		"gfx_fps_desc": "在所选位置显示FPS和3D分辨率。",
		"gfx_hud_pos": "子弹显示",
		"gfx_hud_pos_desc": "子弹和排行榜一行显示的位置。",
		"gfx_reset": "[ 重置 ]",
		"back": "[ 返回 ]",
		"v_original": "原版",
		"v_native": "原生",
		"v_max": "最大",
		"v_beta": "测试版",
		"v_custom": "自定义",
		"v_on": "开",
		"v_off": "关",
		"v_random": "随机",
		"v_use": "使用",
		"v_not_in_pool": "不在池中",
		"v_dealer_only": "仅庄家",
		"v_you_only": "仅你",
		"v_done": "完成",
		"v_your_turn": "仅在你的回合",
		"v_in_game": "仅在游戏中",
		"v_not_now": "现在不可用",
		"v_none_left": "本次装弹已用完",
		"v_no_protect": "无保护",
		"v_bilinear": "双线性",
		"v_trilinear": "三线性",
		"v_aniso": "各向异性 %dX",
		"v_hard": "硬",
		"v_very_low": "极低",
		"v_low": "低",
		"v_medium": "中",
		"v_high": "高",
		"v_ultra": "极致",
		"v_adaptive": "自适应",
		"v_fast": "快速",
		"v_top_left": "左上",
		"v_top_center": "上方居中",
		"v_top_right": "右上",
		"v_bottom_left": "左下",
		"v_bottom_center": "下方居中",
		"v_bottom_right": "右下",
	},
	"ZHT": {
		"poem": "霓虹嗡嗡作響，鐵門緊閉。\n桌邊是莊家，對面是你。\n紅色是死亡，藍色是運氣——\n上了膛的那一發，誰也收不回去。",
		"question": "你想怎樣給你的遊戲\n來點刺激？",
		"click": "[ 點擊 ]",
		"title": "模組選單",
		"unofficial": "非官方粉絲模組 - 並非遊戲開發者製作",
		"credit": "模組作者：RHEINWOLF - 遊戲作者：MIKE KLUBNIKA",
		"memory_aid": "記憶輔助",
		"memory_aid_desc": "顯示剩餘的實彈和空包彈數量。\n用電話或放大鏡看到的子彈會顯示顏色。\n只顯示你自己也能記住的資訊。",
		"cheat": "子彈順序",
		"cheat_desc": "始終顯示所有子彈的確切順序。\n你不會再抽到{magnifier}和{phone}，\n其他道具因此更常出現。莊家照常會抽到。",
		"duel": "莊家全知",
		"duel_desc": "莊家知道每一發子彈。單獨開啟 = 硬核模式。\n配合子彈順序 = 勢均力敵的決鬥。\n莊家不會再抽到{magnifier}和{phone}。",
		"size": "放大顯示",
		"size_desc": "將子彈顯示放大一倍。",
		"debug_log": "除錯日誌",
		"debug_log_desc": "即時記錄模組的操作、FPS 和錯誤，\n寫入 MODS 資料夾中的 BUCKSHOT_MODMENU.LOG，最多 128 MB。",
		"cheats": "作弊",
		"cheats_desc": "子彈順序、生命、道具、霰彈槍。",
		"mods": "模組",
		"mods_desc": "莊家全知、生命、每次裝彈的子彈和道具數量、道具池、自製道具。",
		"n_on": "%d 項開啟",
		"eff_open": "排行榜保持開放",
		"eff_confirm": "再次點擊以確認",
		"this_ok": "本局：可上排行榜",
		"this_no": "本局：不計入排行榜 - %s",
		"this_void": "本局：作弊無效（缺少排行榜保護）",
		"next_ok": "下一局：可上排行榜",
		"next_no": "下一局：不計入排行榜 - %s",
		"was_cheat": "曾開啟作弊",
		"was_mod": "曾開啟模組",
		"on_cheat": "已開啟作弊",
		"on_mod": "已開啟模組",
		"cm_note": "作弊和模組對整局有效：\n不計入排行榜，沒有 STEAM 成就。",
		"tab_know": "情報",
		"tab_health": "生命",
		"tab_items": "道具",
		"tab_gun": "霰彈槍",
		"tab_rules": "規則",
		"tab_pool": "道具池",
		"tab_custom": "自製道具",
		"ch_god": "無敵",
		"ch_god_desc": "射擊和過期藥品不會讓你失去生命。",
		"ch_refill": "回滿生命",
		"ch_refill_desc": "你的生命恢復至滿。僅在你的回合。",
		"ch_dealer1": "莊家剩 1 條命",
		"ch_dealer1_desc": "莊家降至 1 條命。僅在你的回合。",
		"ch_item": "指定道具",
		"ch_item_desc": "你從手提箱抽到的每個道具都是它。\n它必須在道具池中（見模組）。",
		"ch_items_n": "每次裝彈你的道具數",
		"ch_items_n_desc": "你抽取的道具數量。莊家的數量不變。",
		"ch_flip": "反轉膛內子彈",
		"ch_flip_desc": "實彈變空包彈，空包彈變實彈。僅在你的回合。",
		"ch_double": "雙倍傷害",
		"ch_double_desc": "你射向莊家的子彈造成雙倍生命損失。",
		"ch_cuffed": "無盡手銬",
		"ch_cuffed_desc": "被銬住的莊家直到下次裝彈都保持被銬。",
		"md_health": "生命",
		"md_health_desc": "每輪開始時雙方的生命。\n更改從下一輪開始生效。",
		"md_shells": "每次裝彈的子彈數",
		"md_shells_desc": "實彈和空包彈的比例與遊戲大致相同。",
		"md_items": "每次裝彈的道具數",
		"md_items_desc": "你和莊家都適用，第一輪也一樣。\n0 = 沒有道具。",
		"pool_desc": "哪些道具可以從手提箱裡出現。\n開 = 在不含該道具的遊戲模式中也會出現。",
		"pool_small": "道具池太小：使用遊戲內建的道具池。",
		"md_back": "子彈移到最後",
		"md_back_desc": "只屬於你的自製道具：把膛內子彈移到最後，\n下一發頂上。每次裝彈可用的次數。",
		"md_back_use": "把子彈移到最後",
		"md_back_use_desc": "僅在你的回合。遊戲中也可按 F2。",
		"md_back_box": "手提箱中出現",
		"md_back_box_desc": "子彈移到最後作為真正的道具：只為你\n從手提箱裡出現。同時最多持有這麼多。",
		"box_desc": "把彈膛中當前的子彈\n移到最後。",
		"back_done": "子彈已移到最後",
		"scores_note": "遊戲僅在「加倍還是放棄」模式中上傳分數。",
		"f1_close": "F1 = 關閉",
		"close": "[ 關閉 ]",
		"live": "實彈 %d",
		"blank": "空包彈 %d",
		"hud_yellow": "黃色 = 在膛內",
		"hud_gray": "灰色 = 未知",
		"hud_flipped": "膛內：已反轉，未知",
		"hud_duel": "決鬥",
		"hud_hardcore": "硬核",
		"hud_cheat": "作弊",
		"hud_mod": "模組",
		"hud_no_protect": "作弊已關閉：缺少排行榜保護",
		"hud_hint": "F1 = 模組選單",
		"hud_back": "F2 = 子彈移到最後（剩餘 %d 次）",
		"board_yes": "排行榜：是",
		"board_no": "排行榜：否",
		"mp_off": "多人模式下模組選單已關閉",
		"beta_crash": "渲染上限已恢復為2X：上次遊戲未正常結束",
		"log_fallback": "除錯日誌：遊戲資料夾無法寫入，已儲存到設定資料夾",
		"graphics": "畫面",
		"graphics_desc": "解析度、反鋸齒、陰影、亮度、垂直同步、FPS。",
		"gfx_hint": "點擊 = 下一個值 - 右鍵 = 上一個值",
		"tab_quality": "畫質",
		"tab_details": "細節",
		"tab_screen": "顯示",
		"gfx_res": "3D解析度",
		"gfx_res_desc": "原版 = 960X540，原生 = 你的螢幕。越高負擔越重。",
		"gfx_ss": "超取樣",
		"gfx_ss_desc": "將3D解析度倍增，直到渲染上限。負擔很重。",
		"gfx_limit": "渲染上限",
		"gfx_limit_desc": "2X = 引擎上限：3D每邊最多為螢幕的2倍。\n4X-16X = 測試版：最多4-16倍，再縮小顯示。負擔極重。\n請先關閉MSAA/TAA，否則遊戲可能卡死。",
		"gfx_upscale": "放大方式",
		"gfx_upscale_desc": "僅在低於原生解析度時生效。FSR 1.0 更清晰。",
		"gfx_msaa": "MSAA",
		"gfx_msaa_desc": "平滑3D邊緣。非常吃效能。",
		"gfx_fxaa": "FXAA",
		"gfx_fxaa_desc": "平滑邊緣。幾乎不吃效能，稍微變柔。",
		"gfx_taa": "TAA",
		"gfx_taa_desc": "平滑邊緣和閃爍。移動時可能拖影。",
		"gfx_filter": "材質過濾",
		"gfx_filter_desc": "原版 = 保留像素風格。各向異性 = 斜看也清晰。",
		"gfx_shadow_res": "陰影解析度",
		"gfx_shadow_res_desc": "原版 = 4096。越低越粗糙，越高越清晰。\n越高越佔顯存和FPS。(最大) = 顯示卡上限。",
		"gfx_shadow_filter": "陰影過濾",
		"gfx_shadow_filter_desc": "柔化陰影邊緣。原版 = 低。高和極致非常吃效能。",
		"gfx_bloom": "泛光",
		"gfx_bloom_desc": "明亮燈光周圍的柔和光暈。原版沒有此效果。",
		"gfx_retro": "復古濾鏡",
		"gfx_retro_desc": "遊戲的減色效果。關 = 色彩平滑。",
		"gfx_bright": "亮度",
		"gfx_bright_desc": "讓3D場景更亮或更暗。選單和文字不變。",
		"gfx_sharpen": "銳化",
		"gfx_sharpen_desc": "銳化3D畫面。幾乎不吃效能。",
		"gfx_deband": "去色帶",
		"gfx_deband_desc": "平滑暗部漸層中的色階。關閉復古濾鏡時效果最好。",
		"gfx_vsync": "垂直同步",
		"gfx_vsync_desc": "開 = 無畫面撕裂。關 = FPS更高，但畫面可能撕裂。\n自適應 = 僅在卡頓時撕裂。快速 = 無撕裂，延遲更低。",
		"gfx_fpslimit": "FPS上限",
		"gfx_fpslimit_desc": "限制幀率：減少發熱和風扇噪音。",
		"gfx_fps": "FPS顯示",
		"gfx_fps_desc": "在所選位置顯示FPS和3D解析度。",
		"gfx_hud_pos": "子彈顯示",
		"gfx_hud_pos_desc": "子彈和排行榜一行顯示的位置。",
		"gfx_reset": "[ 重設 ]",
		"back": "[ 返回 ]",
		"v_original": "原版",
		"v_native": "原生",
		"v_max": "最大",
		"v_beta": "測試版",
		"v_custom": "自訂",
		"v_on": "開",
		"v_off": "關",
		"v_random": "隨機",
		"v_use": "使用",
		"v_not_in_pool": "不在池中",
		"v_dealer_only": "僅莊家",
		"v_you_only": "僅你",
		"v_done": "完成",
		"v_your_turn": "僅在你的回合",
		"v_in_game": "僅在遊戲中",
		"v_not_now": "現在不可用",
		"v_none_left": "本次裝彈已用完",
		"v_no_protect": "無保護",
		"v_bilinear": "雙線性",
		"v_trilinear": "三線性",
		"v_aniso": "各向異性 %dX",
		"v_hard": "硬",
		"v_very_low": "極低",
		"v_low": "低",
		"v_medium": "中",
		"v_high": "高",
		"v_ultra": "極致",
		"v_adaptive": "自適應",
		"v_fast": "快速",
		"v_top_left": "左上",
		"v_top_center": "上方置中",
		"v_top_right": "右上",
		"v_bottom_left": "左下",
		"v_bottom_center": "下方置中",
		"v_bottom_right": "右下",
	},
}
