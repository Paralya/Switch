
# Imports
import glob
import itertools
import json
import os

import stouputils as stp
from beet import Sound, Structure
from stewbeet import JsonDict, Mem, write_advancement, write_function

from .de_a_coudre.shop import FIREWORK_COLORS, FIREWORK_SHAPES

ROOT: str = stp.get_root_path(__file__)


# Binary resource registration (the only non-.py files a mode may own)
def register_structures(mode: str) -> None:
	""" Register every .nbt under _modes/<mode>/structures/ as a switch structure, keyed by its
		path relative to that folder (which mirrors the switch:<...> template path). """
	ns: str = Mem.ctx.project_id
	root: str = f"{ROOT}/{mode}/structures"
	for path in sorted(glob.glob(f"{root}/**/*.nbt", recursive=True)):
		key: str = os.path.relpath(path, root).replace(os.sep, "/")[:-len(".nbt")]
		Mem.ctx.data[ns].structures[key] = Structure(source_path=path)


def register_sounds(mode: str, ns: str) -> None:
	""" Register every .ogg under _modes/<mode>/sounds/ as a sound in the given namespace, keyed by
		its path relative to that folder. """
	root: str = f"{ROOT}/{mode}/sounds"
	for path in sorted(glob.glob(f"{root}/**/*.ogg", recursive=True)):
		key: str = os.path.relpath(path, root).replace(os.sep, "/")[:-len(".ogg")]
		Mem.ctx.assets[ns].sounds[key] = Sound(source_path=path)


# Functions
def badge(badge_id: str) -> str:
	""" Text component of the TAB badge `assets/textures/switch_badges/<badge_id>.png`, which text_renders turns into a font glyph.
	Height 9 draws the texture 1:1, and ascent 7 centers its 5 px letters on the 7 px ones of the name. `#FFFFFF` (src/recolor.py rewrites `white`) and a transparent `shadow_color` keep the team color and the TAB text shadow off its baked colors.
	Text after it in a list inherits its glyph-only font and draws as missing boxes, so a list opens on a `""` root. """
	return f'{{"render":"switch_badges:{badge_id}","height":9,"ascent":7,"color":"#FFFFFF","shadow_color":0}}'


def skinned_weapons(bow_infinity: bool = True) -> tuple[tuple[str, ...], tuple[str, ...]]:
	""" The skinned pvp weapons shared by pitchout and pitch_creep: (4 diamond swords, 3 bows),
	one item string per skin, so a kit can roll a random one into a single Variants slot.

	Args:
		bow_infinity: Whether the bows keep their arrows, False makes the 64 given ones run out
	Returns:
		tuple[tuple[str, ...], tuple[str, ...]]: The sword skins, then the bow skins
	"""
	ns: str = Mem.ctx.project_id
	unbreakable: str = 'unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]}'
	enchantments: str = '{"punch":3, "infinity":1}' if bow_infinity else '{"punch":3}'
	swords: tuple[str, ...] = tuple(
		f'diamond_sword[item_model="{ns}:{model}",{unbreakable},enchantments={{"knockback":3}}]'
		for model in ("stardust_sword", "legendarium_sword", "solarium_sword", "darkium_sword"))
	bows: tuple[str, ...] = tuple(
		f'bow[item_model="{ns}:{model}",{unbreakable},enchantments={enchantments}]'
		for model in ("stardust_bow", "awakened_stardust_bow", "ultimate_bow"))
	return swords, bows


def write_modes_calls(
	mode: str,
	calls: tuple[str, ...] = ("joined", "second", "start", "stop", "tick"),
	context: str = "",
	force_start: bool = True,
	targets: dict[str, str] | None = None,
) -> None:
	""" Write the /calls/* dispatch functions (and the standard /_force_start) for a mode.

	Args:
		mode:        Mode id, e.g. "coin_chaser".
		calls:       Which call hooks to generate.
		context:     Optional execute sub-clause inserted before "run"
			(e.g. "in switch:build_battle " or "positioned -3750 128 -1750 ").
		force_start: Whether to also write the standard /_force_start function.
		targets:     Optional per-call dispatch override, mapping call -> function
			path (e.g. {"joined": "switch:utils/classic_death"}) so /calls/<call> dispatches straight
			to that function instead of switch:modes/<mode>/<call>, so pure-redirect hooks can be dropped.
	"""
	ns: str = Mem.ctx.project_id
	overrides: dict[str, str] = targets or {}
	for call in calls:
		target: str = overrides.get(call, f"{ns}:modes/{mode}/{call}")
		write_function(f"{ns}:modes/{mode}/calls/{call}", f"""
execute if data storage {ns}:main {{current_game:"{mode}"}} {context}run function {target}
""")

	if force_start:
		write_function(f"{ns}:modes/{mode}/_force_start", f"""
function {ns}:engine/force_start_macro {{id:"{mode}"}}
""")


def register_break_obsidian_advancement(mode: str) -> None:
	""" Register the shared break_obsidian tick advancement for a mode (rush_the_flag / rush_the_point):
		grant once switch.temp.break_obsidian reaches 1, rewarding the mode's break_obsidian function. """
	ns: str = Mem.ctx.project_id
	write_advancement(f"{ns}:{mode}/break_obsidian", {
		"criteria": {"requirement": {
			"trigger": "minecraft:tick",
			"conditions": {"player": {
				"type": "minecraft:entity_scores",
				"entity": "this",
				"scores": {f"{ns}.temp.break_obsidian": {"min": 1}},
			}},
		}},
		"rewards": {"function": f"{ns}:modes/{mode}/advancements/break_obsidian"},
	})


def write_no_drop(path: str) -> None:
	""" Write the shared /no_drop body: keep a thrown item from being picked up or despawning. """
	ns: str = Mem.ctx.project_id
	write_function(path, f"""
tag @s add {ns}.checked
data modify entity @s Owner set from entity @s Thrower
data modify entity @s PickupDelay set value 0s
""")


def look_upgrades(looks: list[JsonDict], price_step: int) -> list[JsonDict]:
	""" Shop ladder levels climbing through `looks` (each with "fr" and "en" names), level k costing k times `price_step`.

	>>> look_upgrades([{"fr": "Bois", "en": "Wood"}, {"fr": "Fer", "en": "Iron"}], price_step=50)
	[{'price': 50, 'hover_text': {'fr': 'Bois -> Fer', 'en': 'Wood -> Iron'}}]
	"""
	return [
		{"price": price_step * level, "hover_text": {lang: f"{before[lang]} -> {after[lang]}" for lang in ("fr", "en")}}
		for level, (before, after) in enumerate(itertools.pairwise(looks), start=1)
	]


def write_cosmetic(path: str, objective: str, item: str, styles: list[JsonDict]) -> None:
	""" Restyle every `item` in the player's inventory or offhand with the components of the shop level or choice their score points at.

	Args:
		objective: Shop score, as `{ns}.<shop>.<upgrade>`.
		styles:    Components per score value, the first one also for an unset score. Empty components leave the item as the mode gives it.
	"""
	slots: str = f'{{type:"filtered",slot_source:{{type:"group",terms:[{{type:"slot_range",slots:"container.*"}},{{type:"slot_range",slots:"weapon.offhand"}}]}},item_filter:{{items:"{item}"}}}}'
	for value, components in enumerate(styles):
		if not components:
			continue
		condition: str = f"unless score @s {objective} matches 1.." if value == 0 else f"if score @s {objective} matches {value}"
		modifier: str = json.dumps({"type": "set_components", "components": components}, ensure_ascii=False)
		write_function(path, f"execute {condition} run item modify entity @s {slots} {modifier}")


def firework_style(objective: str) -> str:
	""" Commands that put in {ns}:temp firework the colour worn in `<objective>_color` and the shape reached in `<objective>_shape`, both bought in a shop. """
	ns: str = Mem.ctx.project_id
	colors: list[str] = [
		f"execute if score @s {objective}_color matches {k} run data modify storage {ns}:temp firework.colors set value [I;{','.join(map(str, choice['colors']))}]"
		for k, choice in enumerate(FIREWORK_COLORS)
	]
	shapes: list[str] = [
		f"execute if score @s {objective}_shape matches {level}{'..' if level == len(FIREWORK_SHAPES) - 1 else ''} "
		f"run data modify storage {ns}:temp firework merge value {{shape:\"{shape['shape']}\",fade:[I;{','.join(map(str, shape.get('fade', [])))}]}}"
		for level, shape in enumerate(FIREWORK_SHAPES)
	]
	return "\n".join(colors + shapes)


def write_time_xp_bar(path: str, seconds: int, points_score: str = "#remaining_time", levels_score: str = "#remaining_time") -> None:
	""" Write a time-based XP bar updater: full bar at `seconds`, empty at 0.

	Delegates the shared logic to the switch:modes/_common/xp_bar/time macro so every
	mode's xp_bar is a one-liner. Only the divide value and the two source scores vary.

	Args:
		path:         Full function path, e.g. f"{path}/xp_bar".
		seconds:      Full-bar value in seconds (the bar fills the #points score over seconds*1000).
		points_score: Score driving the progress bar (#points). Defaults to #remaining_time.
		levels_score: Score driving the XP level number. Defaults to #remaining_time.
	"""
	ns: str = Mem.ctx.project_id
	write_function(path, f"""
scoreboard players set #divide {ns}.data {seconds * 1000}
function {ns}:modes/_common/xp_bar/time {{points_score:"{points_score}",levels_score:"{levels_score}"}}
""")

