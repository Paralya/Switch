""" Stage of the ceremony: the lobby itself, above which the hero climbs from the spawn with all they own, and the badge they earn.

Only commands placed at the spawn, or at the top of the climb from the impact on: the timeline of `ceremony.py` decides when each one runs.
The only blocks placed are lights, in the empty air of the climb.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import CONVERGE_TICK, IMPLODE_TICK, LIFT_PUSH, LIFT_RAMP, LOOK_TOP

# Constants
RELIC_SLOTS: int = 24
""" Purchases shown around the hero, the first ones of a longer list. """

GEMS: int = 12
""" Sapphires flying with the purchases, then as many turning around the badge. """

BADGE_PLACE: str = f"~ ~{LOOK_TOP} ~"
BADGE_TILT: int = 24
""" Degrees the badge leans back, toward the last camera above it. """

BADGE_SPIN: int = 57
BADGE_BRAKE: int = 3
""" Degrees the badge turns at the tick of the impact, and how much less at each next one, until it faces the audience. """

CLIMB_AIR: str = "~ ~6 ~ ~ ~22 ~"
""" Blocks lit around the climbing hero, from right above the roof of the spawn: a mannequin is drawn black where there is no light. """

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
execute at {body} as {crowd} run rotate @s facing ~ ~1.5 ~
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
function {path}/climb with storage {ns}:prestige stage
""")
	write_function(f"{path}/climb", "\n".join(f"$execute as {riser} at @s run tp @s ~ ~$(lift) ~" for riser in (body, relics)))

	# /clear (a mannequin would fall on its side for a second before it disappears, so that happens in the void)
	write_function(f"{path}/clear", f"""
execute as @e[type=mannequin,tag={ns}.prestige.stage,distance=..100] at @s run tp @s ~ ~-500 ~
kill @e[tag={ns}.prestige.stage]
fill {CLIMB_AIR} air replace light
data modify storage {ns}:prestige stage set value {{spin:3}}
scoreboard players set #lift_left {ns}.data 0
scoreboard players set #lift_speed {ns}.data 0
""")


def write_set(path: str) -> None:
	""" Write what is there when the curtain rises. """
	ns: str = Mem.ctx.project_id
	hero: str = f"@a[tag={ns}.prestige.hero,limit=1]"
	crowd_lines: str = "\n".join(
		f"execute positioned ~{x} ~1 ~{z} as @a[tag={ns}.prestige.seated,tag=!{ns}.prestige.standing,limit=1] run function {path}/stand {{tag:\"crowd\"}}"
		for x, z in CROWD
	)
	# /prepare (before the viewers come: a client keeps the light its chunks had when it was sent them)
	write_function(f"{path}/prepare", f"""
function {path}/clear
fill {CLIMB_AIR} light[level=15] replace air
""")
	write_function(f"{path}/build", f"""
execute as {hero} run function {path}/stand {{tag:"body"}}
data modify storage {ns}:prestige ceremony.name set from entity {stage_entity("body")} profile.name
{crowd_lines}
tag @a remove {ns}.prestige.standing

# What the hero owns, folded inside them until the relics function
execute as {hero} run function {ns}:prestige/take_stock
{relic_lines()}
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
	""" Write the first half of the show: what the hero owns flies out of the roof, climbs with them, and falls back into them. """
	ns: str = Mem.ctx.project_id
	relics: str = stage_entity("relic")
	write_function(f"{path}/relics", f"""
execute as {relics} run data merge entity @s {ease(24, scale=(1.4, 1.4, 1.4), translation=(5, 8.5, 0))}
particle end_rod ~ ~2 ~ 0.3 1.5 0.3 0.12 60 force {viewers()}
""")
	write_function(f"{path}/take_off", f"""
scoreboard players set #lift_left {ns}.data {2 * LIFT_RAMP}
data modify storage {ns}:prestige stage.spin set value 6
execute as {relics} run data merge entity @s {ease(16, scale=(0.5, 0.5, 0.5), translation=(2.4, 0, 0))}
particle end_rod ~ ~0.2 ~ 0.6 0.1 0.6 0.2 60 force {viewers()}
""")
	write_function(f"{path}/converge", f"""
execute as {relics} run data merge entity @s {ease(IMPLODE_TICK - CONVERGE_TICK, scale=(0.05, 0.05, 0.05))}
data modify storage {ns}:prestige stage.spin set value 17
""")
	write_function(f"{path}/implode", f"""
kill {relics}
particle reverse_portal ~ ~1 ~ 0.3 0.6 0.3 0.4 120 force {viewers()}
""")


def write_rebirth(path: str) -> None:
	""" Write the second half: the impact, the block and the badge of the new level, and the fireworks. """
	ns: str = Mem.ctx.project_id
	body, badge, gems = (stage_entity(tag) for tag in ("body", "badge", "gem"))

	# At yaw 0 an item display shows its back to the south, and the audience is in the north
	first_yaw: int = -sum(range(BADGE_SPIN, 0, -BADGE_BRAKE)) % 360
	gem_lines: str = "\n".join(
		f"summon item_display {BADGE_PLACE} {display_nbt('gem', f'{ns}:sapphire', scale=(0, 0, 0), rotation=f'{360 // GEMS * index}f,0f')}"
		for index in range(GEMS)
	)
	write_function(f"{path}/impact", f"""
tp {body} ~ ~ ~ 180 -30
attribute {body} scale base set 1.3
$summon block_display ~ ~ ~ {{Tags:["{ns}.prestige.stage"],view_range:8f,brightness:{{sky:15,block:15}},block_state:{{Name:"$(block)"}},transformation:{transformation((1.5, 1.5, 1.5), translation=(-0.75, -1.5, -0.75))}}}

$summon item_display {BADGE_PLACE} {display_nbt("badge", f"{ns}:prestige/badge_$(rank)", scale=(0.1, 0.1, 0.1), rotation=f"{first_yaw}f,{BADGE_TILT}f")}
{gem_lines}
scoreboard players set #badge_spin {ns}.data {BADGE_SPIN}

particle item{{item:{{id:"stone",components:{{"minecraft:item_model":"{ns}:sapphire"}}}}}} ~ ~1.2 ~ 0.2 0.4 0.2 0.45 260 force {viewers()}
particle end_rod ~ ~1.2 ~ 0.3 0.5 0.3 0.35 160 force {viewers()}
""")

	# /unfold (the tick after: a display snaps to its first pose before it can ease to another)
	write_function(f"{path}/unfold", f"""
execute as {badge} run data merge entity @s {ease(9, scale=(8.4, 8.4, 8.4))}
execute as {gems} run data merge entity @s {ease(24, scale=(0.6, 0.6, 0.6), translation=(4.4, 0, 0))}
""")
	write_function(f"{path}/settle", f"execute as {badge} run data merge entity @s {ease(12, scale=(7.4, 7.4, 7.4))}")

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


def stage_entity(tag: str) -> str:
	""" Selector of the entities of the stage wearing a tag, from the spawn or the top of the climb. The body is a single mannequin. """
	kind: str = {"body": "type=mannequin,limit=1", "crowd": "type=mannequin"}.get(tag, "type=item_display")
	return f"@e[{kind},tag={Mem.ctx.project_id}.prestige.{tag},distance=..48]"


def display_nbt(tag: str, model: str, scale: tuple[float, float, float], rotation: str) -> str:
	""" NBT of an item display lit by itself. Its width and height keep a model larger than its entity from being culled. """
	ns: str = Mem.ctx.project_id
	return (
		f'{{Tags:["{ns}.prestige.stage","{ns}.prestige.{tag}"],Rotation:[{rotation}],teleport_duration:2,view_range:8f,width:40f,height:40f,'
		f'brightness:{{sky:15,block:15}},item:{{id:"stone",count:1,components:{{"minecraft:item_model":"{model}"}}}},transformation:{transformation(scale)}}}'
	)


def transformation(scale: tuple[float, float, float], translation: tuple[float, float, float] = (0, 0, 0)) -> str:
	return f"{{translation:{floats(translation)},scale:{floats(scale)},left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}"


def ease(duration: int, scale: tuple[float, float, float], translation: tuple[float, float, float] = (0, 0, 0)) -> str:
	""" NBT moving a display from its current pose to another over `duration` ticks. """
	return f"{{start_interpolation:-1,interpolation_duration:{duration},transformation:{{scale:{floats(scale)},translation:{floats(translation)}}}}}"


def floats(values: tuple[float, ...]) -> str:
	""" An NBT list of floats.

	>>> floats((1, 0.5))
	'[1f,0.5f]'
	"""
	return f"[{','.join(f'{round(value, 4):g}f' for value in values)}]"

