""" Stage of the ceremony: the lobby itself, above which the hero climbs from the spawn with all they own, and the badge they earn.

Only commands placed at the spawn, or at the top of the climb from the impact on: the timeline of `ceremony.py` decides when each one runs.
The only blocks placed are lights, in the empty air of the climb.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import CONVERGE_TICK, IMPLODE_TICK, LIFT_PUSH, LIFT_RAMP
from .formation import APART_TICK, GROUPS

# Constants
RELIC_SLOTS: int = 24
""" Purchases shown around the hero, the first ones of a longer list. """

GEMS: int = 12
""" Sapphires flying with the purchases, then as many turning around the badge. """

BADGE_TILT: int = 24
""" Degrees the badge leans back, toward the last camera above it. """

BADGE_SPIN: int = 57
BADGE_BRAKE: int = 3
""" Degrees the badge turns at the tick of the impact, and how much less at each next one, until it faces the audience. """

CLIMB_AIR: tuple[str, ...] = tuple(f"~{x} ~6 ~ ~{x} ~22 ~" for x in (0, -10, -5, 5, 10))
""" Columns lit along the climb, from right above the roof of the spawn: a mannequin is drawn black where there is no light.
A hero alone only gets the first one. """

CROWD: tuple[tuple[int, int], ...] = (
	(0, 6), (6, 0), (-6, 0), (5, 3), (-5, 3), (2, 6), (6, -2), (-3, 6), (7, 1), (-7, 1), (5, -3), (0, 8),
	(8, -1), (-8, 0), (7, 6), (1, 7), (-5, 5), (9, 0), (-10, 0), (-1, 7), (10, -1), (5, 7), (-6, 2), (6, 2),
)
""" Offsets x and z of the viewers standing around the spawn, the first ones of a longer list, one block higher than it. """

ROCKETS: tuple[tuple[int, int, int], ...] = ((-14, 10, 14), (14, 10, 17), (-22, 24, 20), (22, 24, 12))
""" Offsets x and z of each firework, and how many ticks it flies. """


# Functions
def write_stage() -> None:
	""" Write the functions that set, animate and clear the stage. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:prestige/stage"
	write_set(path)
	write_downfall(path)
	write_rebirth(path)

	body, crowd, relics, badge, gems = (stage_entity(tag) for tag in ("body", "crowd", "relic", "badge", "gem"))
	write_function(f"{path}/tick", f"""
execute at @n[type=mannequin,tag={ns}.prestige.body,distance=..48] as {crowd} run rotate @s facing ~ ~1.5 ~
execute if score #lift_left {ns}.data matches 1.. run function {path}/lift
execute if score #ceremony_applied {ns}.data matches 0 run return run function {path}/spin with storage {ns}:prestige stage

execute if score #badge_spin {ns}.data matches 1.. store result storage {ns}:prestige stage.badge_spin int 1 run scoreboard players get #badge_spin {ns}.data
execute if score #badge_spin {ns}.data matches 1.. as {badge} at @s run function {path}/spin_badge with storage {ns}:prestige stage
scoreboard players remove #badge_spin {ns}.data {BADGE_BRAKE}
execute as {gems} at @s run rotate @s ~4 ~
""")
	write_function(f"{path}/spin", f"$execute as {relics} at @s run rotate @s ~$(spin) ~")
	write_function(f"{path}/spin_badge", "$rotate @s ~$(badge_spin) ~")

	# /lift (every tick of the climb, `lifted` in `definitions.py` gives its height at each one)
	write_function(f"{path}/lift", f"""
scoreboard players remove #lift_left {ns}.data 1
execute if score #lift_left {ns}.data matches {LIFT_RAMP}.. run scoreboard players add #lift_speed {ns}.data {LIFT_PUSH}
execute unless score #lift_left {ns}.data matches {LIFT_RAMP}.. run scoreboard players remove #lift_speed {ns}.data {LIFT_PUSH}
execute store result storage {ns}:prestige stage.lift double 0.00001 run scoreboard players get #lift_speed {ns}.data
execute if score #lift_left {ns}.data matches {2 * LIFT_RAMP - APART_TICK}.. run return run function {path}/climb with storage {ns}:prestige stage
{for_each_hero(f"{path}/climb_apart")}
""")
	write_function(f"{path}/climb", "\n".join(f"$execute as {riser} at @s run tp @s ~ ~$(lift) ~" for riser in (body, relics)))
	write_function(f"{path}/climb_apart", f"""
$data modify storage {ns}:prestige stage.slot set value $(slot)
$execute store result storage {ns}:prestige stage.x double $(slope_x) run scoreboard players get #lift_speed {ns}.data
$execute store result storage {ns}:prestige stage.z double $(slope_z) run scoreboard players get #lift_speed {ns}.data
function {path}/climb_beside with storage {ns}:prestige stage
""")
	write_function(f"{path}/climb_beside", "\n".join(
		f"$execute as {stage_entity(tag, slot='$(slot)')} at @s run tp @s ~$(x) ~$(lift) ~$(z)" for tag in ("body", "relic")
	))

	# /clear (a mannequin would fall on its side for a second before it disappears, so that happens in the void)
	unlit: str = "\n".join(f"fill {column} air replace light" for column in CLIMB_AIR)
	write_function(f"{path}/clear", f"""
execute as @e[type=mannequin,tag={ns}.prestige.stage,distance=..100] at @s run tp @s ~ ~-500 ~
kill @e[tag={ns}.prestige.stage]
{unlit}
data modify storage {ns}:prestige stage set value {{spin:3}}
scoreboard players set #lift_left {ns}.data 0
scoreboard players set #lift_speed {ns}.data 0
""")


def write_set(path: str) -> None:
	""" Write what is there when the curtain rises. """
	ns: str = Mem.ctx.project_id
	crowd_lines: str = "\n".join(
		f"execute positioned ~{x} ~1 ~{z} as @a[tag={ns}.prestige.seated,tag=!{ns}.prestige.standing,limit=1] run function {path}/stand {{tag:\"crowd\"}}"
		for x, z in CROWD
	)
	# /prepare (before the viewers come: a client keeps the light its chunks had when it was sent them)
	lit: str = "\n".join(
		f"{f'execute if score #heroes {ns}.data matches 2.. run ' if index else ''}fill {column} light[level=15] replace air"
		for index, column in enumerate(CLIMB_AIR)
	)
	write_function(f"{path}/prepare", f"""
function {path}/clear
{lit}
""")
	write_function(f"{path}/build", f"""
scoreboard players set #wealth {ns}.data 0
scoreboard players set #upgrades {ns}.data 0
{for_each_hero(f"{path}/place")}
{crowd_lines}
tag @a remove {ns}.prestige.standing
""")

	# /place (macro: a hero of the ceremony), then /set_down (as this hero, at their place)
	entry: str = f"storage {ns}:prestige ceremony.heroes[{{slot:$(slot)}}]"
	write_function(f"{path}/place", f"""
$execute positioned ~$(x) ~ ~$(z) as @a[tag={ns}.prestige.hero,scores={{{ns}.prestige.slot=$(slot)}},limit=1] run function {path}/set_down
$data modify {entry}.name set from entity {stage_entity("body", slot="$(slot)")} profile.name
$function {path}/word with {entry}
""")
	write_function(f"{path}/word", f"""
$data modify {entry}.reached set value {{text:"$(name) ",extra:[{{text:"$(rank)",color:"gold"}}]}}
""")
	write_function(f"{path}/set_down", f"""
function {path}/stand {{tag:"body"}}
scoreboard players operation #wealth {ns}.data += @s {ns}.money

# What the hero owns, folded inside them until the relics function
function {ns}:prestige/take_stock
scoreboard players operation #upgrades {ns}.data += #owned {ns}.data
{relic_lines()}

scoreboard players operation #slot {ns}.data = @s {ns}.prestige.slot
execute as @e[tag={ns}.prestige.stage,distance=..8] unless score @s {ns}.prestige.slot matches 1.. run scoreboard players operation @s {ns}.prestige.slot = #slot {ns}.data
""")
	# /stand (as a player, macro: tag): a mannequin with their skin, which a player head carries over
	newest: str = "@n[type=mannequin,distance=..0.1]"
	write_function(f"{path}/stand", f"""
tag @s add {ns}.prestige.standing
$summon mannequin ~ ~ ~ {{Tags:["{ns}.prestige.stage","{ns}.prestige.$(tag)"],Rotation:[180f,0f],hide_description:true,immovable:true,NoGravity:true,Invulnerable:true,Silent:true}}
item replace entity {newest} weapon.mainhand with player_head
item modify entity {newest} weapon.mainhand {{type:"minecraft:fill_player_head",entity:"this"}}
execute as {newest} run data modify entity @s profile set from entity @s equipment.mainhand.components."minecraft:profile"
item replace entity {newest} weapon.mainhand with air
""")
	write_function(f"{path}/relic", f"$summon item_display ~ ~$(height) ~ {display_nbt('relic', '$(icon)', scale=(0, 0, 0), rotation='$(yaw)f,0f')}")


def write_downfall(path: str) -> None:
	""" Write the first half of the show: what the heroes own flies out of the roof, climbs with them, and falls back into them. """
	ns: str = Mem.ctx.project_id
	body, relics = stage_entity("body"), stage_entity("relic")
	write_function(f"{path}/relics", f"""
execute as {relics} run data merge entity @s {ease(24, scale=(1.4, 1.4, 1.4), translation=(5, 8.5, 0))}
particle end_rod ~ ~2 ~ 0.3 1.5 0.3 0.12 60 force {viewers()}
""")
	# /take_off (macro: a formation)
	write_function(f"{path}/take_off", f"""
scoreboard players set #lift_left {ns}.data {2 * LIFT_RAMP}
data modify storage {ns}:prestige stage.spin set value 6
$execute as {relics} run data merge entity @s {ease(16, scale=("$(relic)",) * 3, translation=("$(relic_orbit)", 0, 0))}
particle end_rod ~ ~0.2 ~ 0.6 0.1 0.6 0.2 60 force {viewers()}
""")
	write_function(f"{path}/converge", f"""
execute as {relics} run data merge entity @s {ease(IMPLODE_TICK - CONVERGE_TICK, scale=(0.05, 0.05, 0.05))}
data modify storage {ns}:prestige stage.spin set value 17
""")
	write_function(f"{path}/implode", f"""
kill {relics}
execute at {body} run particle reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.4 120 force {viewers()}
""")


def write_rebirth(path: str) -> None:
	""" Write the second half: the impact, the badge of each new level, and the fireworks. """
	ns: str = Mem.ctx.project_id
	badge, gems = stage_entity("badge"), stage_entity("gem")
	badge_place: str = "~ ~$(badge_height) ~"

	# At yaw 0 an item display shows its back to the south, and the audience is in the north
	first_yaw: int = -sum(range(BADGE_SPIN, 0, -BADGE_BRAKE)) % 360
	gem_lines: str = "\n".join(
		f"$summon item_display {badge_place} {display_nbt('gem', f'{ns}:sapphire', scale=(0, 0, 0), rotation=f'{360 // GEMS * index}f,0f')}"
		for index in range(GEMS)
	)
	write_function(f"{path}/impact", f"""
scoreboard players set #badge_spin {ns}.data {BADGE_SPIN}
{for_each_hero(f"{path}/crown")}
""")
	at_body: str = f"$execute at {stage_entity('body', slot='$(slot)')} run"
	write_function(f"{path}/crown", f"""
$execute as {stage_entity("body", slot="$(slot)")} run function {path}/rise
{at_body} function {path}/show_badge {{rank:$(rank),badge_height:$(badge_height),shards:$(shards),sparks:$(sparks)}}
""")

	# /rise (as the body of a hero, whose name tells them apart in a group)
	write_function(f"{path}/rise", f"""
rotate @s 180 -30
attribute @s scale base set 1.3
execute if score #heroes {ns}.data matches 2.. run data modify entity @s CustomName set from entity @s profile.name
execute if score #heroes {ns}.data matches 2.. run data modify entity @s CustomNameVisible set value true
""")
	write_function(f"{path}/show_badge", f"""
$summon item_display {badge_place} {display_nbt("badge", f"{ns}:prestige/badge_$(rank)", scale=(0.1, 0.1, 0.1), rotation=f"{first_yaw}f,{BADGE_TILT}f")}
{gem_lines}
$particle item{{item:{{id:"stone",components:{{"minecraft:item_model":"{ns}:sapphire"}}}}}} ~ ~1.2 ~ 0.2 0.4 0.2 0.45 $(shards) force {viewers()}
$particle end_rod ~ ~1.2 ~ 0.3 0.5 0.3 0.35 $(sparks) force {viewers()}
""")

	# /unfold (macro: a formation; the tick after, as a display snaps to its first pose before it can ease to another)
	large, final, gem = (("$(badge_overshoot)",) * 3, ("$(badge)",) * 3, ("$(gem)",) * 3)
	write_function(f"{path}/unfold", f"""
$execute as {badge} run data merge entity @s {ease(9, scale=large)}
$execute as {gems} run data merge entity @s {ease(24, scale=gem, translation=("$(gem_orbit)", 0, 0))}
""")
	write_function(f"{path}/settle", f"$execute as {badge} run data merge entity @s {ease(12, scale=final)}")

	# /forfeit (macro: slot; at the impact, for a hero who left, whose upgrades and Sapphires are untouched)
	write_function(f"{path}/forfeit", f"""
$execute as {stage_entity("body", slot="$(slot)")} at @s run tp @s ~ ~-500 ~
$data remove storage {ns}:prestige ceremony.heroes[{{slot:$(slot)}}]
""")

	# /fireworks (macro: accent)
	write_function(f"{path}/fireworks", "\n".join(
		f'$summon firework_rocket ~{x} ~ ~{z} {{LifeTime:{life},FireworksItem:{{id:"firework_rocket",count:1,components:{{"minecraft:fireworks":{{'
		f'explosions:[{{shape:"large_ball",colors:[I;$(accent),16777215],has_twinkle:true}}]}}}}}}}}'
		for x, z, life in ROCKETS
	))


def relic_lines() -> str:
	""" Commands summoning every relic: the purchases, then the Sapphires, spread evenly around the hero over six heights. """
	ns: str = Mem.ctx.project_id
	lines: list[str] = []
	for slot in range(RELIC_SLOTS + GEMS):
		place: str = f'{{yaw:{round(slot * 137.5 % 360, 1)},height:{round(0.35 + slot % 6 * 0.42, 2)},icon:"{ns}:sapphire"}}'
		summon: str = f"function {ns}:prestige/stage/relic with storage {ns}:prestige relic"
		lines.append(f"data modify storage {ns}:prestige relic set value {place}")
		if slot < RELIC_SLOTS:
			lines.append(f"data modify storage {ns}:prestige relic.icon set from storage {ns}:prestige relics[{slot}]")
			lines.append(f"execute if data storage {ns}:prestige relics[{slot}] run {summon}")
		else:
			lines.append(summon)
	return "\n".join(lines)


def viewers() -> str:
	return f"@a[tag={Mem.ctx.project_id}.prestige.seated]"


def for_each_hero(function: str) -> str:
	""" Calls of a macro with what `ceremony.heroes` holds of each hero. A slot that nobody has gives no arguments, so nothing runs. """
	heroes: str = f"storage {Mem.ctx.project_id}:prestige ceremony.heroes"
	return "\n".join(f"function {function} with {heroes}[{{slot:{slot}}}]" for slot in GROUPS)


def stage_entity(tag: str, slot: str = "") -> str:
	""" Selector of the entities of the stage wearing a tag, from the spawn or the top of the climb.

	Args:
		slot: Hero they belong to, a body being then the only one selected. Those of every hero by default.
	"""
	ns: str = Mem.ctx.project_id
	mannequin: bool = tag in ("body", "crowd")
	owner: str = f",scores={{{ns}.prestige.slot={slot}}}{',limit=1' if mannequin else ''}" if slot else ""
	return f"@e[type={'mannequin' if mannequin else 'item_display'},tag={ns}.prestige.{tag},distance=..48{owner}]"


def display_nbt(tag: str, model: str, scale: tuple[float, float, float], rotation: str) -> str:
	""" NBT of an item display lit by itself. Its width and height keep a model larger than its entity from being culled. """
	ns: str = Mem.ctx.project_id
	return (
		f'{{Tags:["{ns}.prestige.stage","{ns}.prestige.{tag}"],Rotation:[{rotation}],teleport_duration:2,view_range:8f,width:40f,height:40f,'
		f'brightness:{{sky:15,block:15}},item:{{id:"stone",count:1,components:{{"minecraft:item_model":"{model}"}}}},transformation:{transformation(scale)}}}'
	)


def transformation(scale: tuple[float, float, float]) -> str:
	return f"{{translation:[0f,0f,0f],scale:{floats(scale)},left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}"


def ease(duration: int, scale: tuple[float | str, ...], translation: tuple[float | str, ...] = (0, 0, 0)) -> str:
	""" NBT moving a display from its current pose to another over `duration` ticks. """
	return f"{{start_interpolation:-1,interpolation_duration:{duration},transformation:{{scale:{floats(scale)},translation:{floats(translation)}}}}}"


def floats(values: tuple[float | str, ...]) -> str:
	""" An NBT list of floats, a string being a macro argument.

	>>> floats((1, 0.5, "$(size)"))
	'[1f,0.5f,$(size)f]'
	"""
	return f"[{','.join(f'{value}f' if isinstance(value, str) else f'{round(value, 4):g}f' for value in values)}]"

