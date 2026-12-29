""" The intro card of a game, played over the map's cinematic while the game launches behind it. """
# Imports
from stewbeet import Mem, write_advancement, write_function

from ....resource_pack.ambiance import AMBIANCES, ambiance_effect_path
from ....resource_pack.intro.bars import CLOSE_EFFECT
from ....resource_pack.intro.card import intro_effect_path
from ....resource_pack.intro.shader import INTRO_TICKS, LAUNCH_TICK, REVEAL_TICK, RULE_TICKS, TITLE_TICK
from ...modes.catalogue import DISABLED_MODES, MODES
from ...modes.definitions import LANG_PRETEXT
from ...utils.timeline import timeline_start, write_timeline

# Constants
INTRO_SOUNDS: dict[str, str] = {
	"title":  "minecraft:item.mace.smash_ground_heavy ambient @s ~ ~ ~ 0.8 1",
	"rule":   "minecraft:ui.button.click ambient @s ~ ~ ~ 0.5 1.4",
	"reveal": "minecraft:item.trident.riptide_1 ambient @s ~ ~ ~ 0.5 1.4",
}
""" What `playsound` takes for each sound of the card played while the map's cinematic holds the players.
Cinemalya keeps their body far from the camera they hear from, where a function can find them: these sounds wait for the player's own tick.
"""


def write_intro() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:engine"

	# /launch_game/intro/start (the card times itself on the client, so the server follows the wall clock to stay with it under lag)
	card_adds: str = "\n".join(
		f"$posteffect add @a[tag=!detached,scores={{{ns}.lang={score}}}] {ns}:{intro_effect_path('$(current_game)', lang)}"
		for score, lang in enumerate(LANG_PRETEXT)
	)
	rule_counts: str = "\n".join(
		f'execute if data storage {ns}:main {{current_game:"{mode.id}"}} run scoreboard players set #intro_rules {ns}.data {len(mode.rules.fr)}'
		for mode in MODES if mode.rules.fr
	)
	write_function(f"{path}/launch_game/intro/start", f"""
{card_adds}
# Build Battle has no camera flight, which is what opens the bars
execute unless data storage {ns}:main {{current_game:"build_battle"}} run posteffect add @a[tag=!detached] {ns}:{CLOSE_EFFECT}
execute as @a[tag=!detached] at @s run playsound minecraft:entity.ender_dragon.flap ambient @s ~ ~ ~ 1 0.6

scoreboard players set #intro_rules {ns}.data 0
{rule_counts}
scoreboard players set #intro_launch {ns}.data 0
{timeline_start("intro")}
stopwatch create {ns}:intro
stopwatch restart {ns}:intro
""")

	# /launch_game/intro/sound (as a player in their own tick, when the server has just put them back on the camera they hear from)
	write_advancement(f"{ns}:engine/intro_sound", {
		"criteria": {"requirement": {
			"trigger": "minecraft:tick",
			"conditions": {"player": {
				"type": "minecraft:entity_scores",
				"entity": "this",
				"scores": {f"{ns}.intro_sound": {"min": 1}},
			}},
		}},
		"rewards": {"function": f"{path}/launch_game/intro/sound"},
	})
	write_function(f"{path}/launch_game/intro/sound", "\n".join((
		f"advancement revoke @s only {ns}:engine/intro_sound",
		*(f"execute if score @s {ns}.intro_sound matches {score} run playsound {sound}" for score, sound in enumerate(INTRO_SOUNDS.values(), 1)),
		f"scoreboard players reset @s {ns}.intro_sound",
	)))

	# /launch_game/intro/tick
	# A launch that lags runs several events in one tick: the first sound asked, the title's, is the one to hear
	ask_sound: dict[str, str] = {
		name: f"as @a[tag=!detached] unless score @s {ns}.intro_sound matches 1.. run scoreboard players set @s {ns}.intro_sound {score}"
		for score, name in enumerate(INTRO_SOUNDS, 1)
	}
	rule_events: list[tuple[int, str]] = [
		(tick, f"execute if score #intro_rules {ns}.data matches {index + 1}.. {ask_sound['rule']}")
		for index, tick in enumerate(RULE_TICKS)
	]
	write_timeline("intro", f"{path}/launch_game/intro", sorted([
		(LAUNCH_TICK, f"execute if score #intro_launch {ns}.data matches 1 run function {ns}:engine/launch_game/launch"),
		(TITLE_TICK, f"execute {ask_sound['title']}"),
		*rule_events,
		(REVEAL_TICK, f"execute {ask_sound['reveal']}"),
		(INTRO_TICKS + 20, "\n".join((
			f"execute as @a run function {ns}:engine/launch_game/intro/remove",
			f"scoreboard players set #intro_active {ns}.data 0",
			*(
				f'execute if score #engine_state {ns}.data matches 3 if data storage {ns}:main {{current_game:"{mode.id}"}} run posteffect add @a[tag=!detached] {ns}:{ambiance_effect_path(mode.ambiance)}'
				for mode in MODES if mode.ambiance
			),
		))),
	]), stopwatch=True)

	# /launch_game/intro/remove (as a player: `posteffect clear` would also take off the effects of other packs)
	write_function(f"{path}/launch_game/intro/remove", "\n".join(
		f"posteffect remove @s {ns}:{intro_effect_path(mode.id, lang)}" for mode in (*MODES, *DISABLED_MODES) for lang in LANG_PRETEXT
	))

	# /ambiance/remove (as a player who leaves the game or starts one, which can cut a map intro short)
	write_function(f"{ns}:engine/ambiance/remove", "\n".join((
		*(f"posteffect remove @s {ns}:{ambiance_effect_path(ambiance)}" for ambiance in AMBIANCES),
		f"function {ns}:maps/leave_intro",
	)))

