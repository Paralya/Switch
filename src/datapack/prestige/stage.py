""" Stage of the ceremony: the lobby itself, above which the heroes climb from the spawn, side by side, with all they own, and the badge they earn.

Only commands placed at the spawn, or at the top of the climb from the impact on: the timeline of `ceremony.py` decides when each one runs.
The only blocks placed are lights and water, in the empty air of the climb.
"""
# Imports
from stewbeet import Mem, write_function

from .definitions import GROUPS, LIFT_PUSH, LIFT_RAMP, LOOK_TOP
from .props import at_each_place, cube, display_nbt, ease, hero_body, sapphire_dust, stage_entity, viewers
from .relics import GEMS, relic_lines, write_relics

# Constants
BADGE_PLACE: str = f"~ ~{LOOK_TOP} ~"
BADGE_SCALE: float = 7.4
BADGE_TILT: int = 24
""" Blocks the badge is wide once it has settled, and degrees it leans back, toward the last camera above it. """

BADGE_SPIN: int = 57
BADGE_BRAKE: int = 3
""" Degrees the badge turns at the tick of the impact, and how much less at each next one, until it faces the audience. """

LIT_AIR: str = "~ ~6 ~ ~ ~22 ~"
""" Blocks lit around the heroes as they climb from right above the roof of the spawn: a mannequin is drawn black where there is no light. """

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
	write_relics(path)
	write_climb(path)
	write_rebirth(path)

	crowd, relics, badge, gems = (stage_entity(tag) for tag in ("crowd", "relic", "badge", "gem"))
	write_function(f"{path}/tick", f"""
execute at {hero_body(1)} as {crowd} run rotate @s facing ~ ~1.5 ~
execute if score #lift_left {ns}.data matches 1.. run function {path}/lift
execute if score #ceremony_applied {ns}.data matches 0 run return run function {path}/spin with storage {ns}:prestige stage

execute if score #badge_spin {ns}.data matches 1.. store result storage {ns}:prestige stage.badge_spin int 1 run scoreboard players get #badge_spin {ns}.data
execute if score #badge_spin {ns}.data matches 1.. as {badge} at @s run function {path}/spin_badge with storage {ns}:prestige stage
scoreboard players remove #badge_spin {ns}.data {BADGE_BRAKE}
execute as {gems} at @s run rotate @s ~4 ~
""")
	write_function(f"{path}/spin", f"$execute as {relics} at @s run rotate @s ~$(spin) ~")
	write_function(f"{path}/spin_badge", "$rotate @s ~$(badge_spin) ~")

	# /clear (a mannequin would fall on its side for a second before it disappears, so that happens in the void)
	write_function(f"{path}/clear", f"""
execute as @e[type=mannequin,tag={ns}.prestige.stage,distance=..100] at @s run tp @s ~ ~-500 ~
kill @e[tag={ns}.prestige.stage]
function {path}/depths/drain
fill {LIT_AIR} air replace light
data modify storage {ns}:prestige stage set value {{spin:3}}
scoreboard players set #lift_left {ns}.data 0
scoreboard players set #lift_speed {ns}.data 0
""")


def write_set(path: str) -> None:
	""" Write what is there when the curtain rises. """
	ns: str = Mem.ctx.project_id
	slot: str = f"{ns}.prestige.slot"
	newest: str = "@n[type=mannequin,distance=..0.1]"

	# /prepare (before the viewers come: a client keeps the light its chunks had when it was sent them)
	write_function(f"{path}/prepare", f"""
function {path}/clear
fill {LIT_AIR} light[level=15] replace air
""")

	# /build: a quarter turn from one hero to the next keeps the relics of a group from flying in rows
	write_function(f"{path}/build", f"""
scoreboard players set #wealth {ns}.data 0
scoreboard players set #upgrades {ns}.data 0
data modify storage {ns}:prestige ceremony.heroes set value []
{at_each_place(lambda number, _: f"rotated {90 * number - 90} 0 as @a[tag={ns}.prestige.hero,scores={{{slot}={number}}},limit=1] run function {path}/set_down")}

{"\n".join(
	f"execute positioned ~{x} ~1 ~{z} as @a[tag={ns}.prestige.seated,tag=!{ns}.prestige.standing,limit=1] run function {path}/stand {{tag:\"crowd\"}}"
	for x, z in CROWD
)}
tag @a remove {ns}.prestige.standing
""")

	# /set_down (as a hero, at their place)
	write_function(f"{path}/set_down", f"""
function {path}/stand {{tag:"body"}}
scoreboard players operation {newest} {ns}.data = @s {slot}
data modify storage {ns}:prestige hero set value {{}}
execute store result storage {ns}:prestige hero.slot int 1 run scoreboard players get @s {slot}
data modify storage {ns}:prestige hero.name set from entity {newest} profile.name
data modify storage {ns}:prestige ceremony.heroes append from storage {ns}:prestige hero
scoreboard players operation #wealth {ns}.data += @s {ns}.money

# What they own, folded inside them until the relics function
function {ns}:prestige/take_stock
scoreboard players operation #upgrades {ns}.data += #owned {ns}.data
{relic_lines()}
""")

	# /stand (as a player, macro: tag): a mannequin with their skin, which a player head carries over
	write_function(f"{path}/stand", f"""
tag @s add {ns}.prestige.standing
$summon mannequin ~ ~ ~ {{Tags:["{ns}.prestige.stage","{ns}.prestige.$(tag)"],Rotation:[180f,0f],hide_description:true,immovable:true,NoGravity:true,Invulnerable:true,Silent:true}}
item replace entity {newest} weapon.mainhand with player_head
item modify entity {newest} weapon.mainhand {{type:"minecraft:fill_player_head",entity:"this"}}
execute as {newest} run data modify entity @s profile set from entity @s equipment.mainhand.components."minecraft:profile"
item replace entity {newest} weapon.mainhand with air
""")


def write_climb(path: str) -> None:
	""" Write how the heroes move together. """
	ns: str = Mem.ctx.project_id
	body, relics = stage_entity("body"), stage_entity("relic")

	# /line_up (at the middle of their row): every hero back at their place, facing the audience
	write_function(f"{path}/line_up", at_each_place(lambda slot, _: f"run tp {hero_body(slot)} ~ ~ ~ 180 0"))

	# /leap (macro: height)
	write_function(f"{path}/leap", f"""
$execute positioned ~ ~$(height) ~ run function {path}/line_up
$execute as {relics} at @s run tp @s ~ ~$(height) ~
""")

	# /lift (every tick of the climb, `lifted` in `definitions.py` gives its height at each one)
	write_function(f"{path}/lift", f"""
scoreboard players remove #lift_left {ns}.data 1
execute if score #lift_left {ns}.data matches {LIFT_RAMP}.. run scoreboard players add #lift_speed {ns}.data {LIFT_PUSH}
execute unless score #lift_left {ns}.data matches {LIFT_RAMP}.. run scoreboard players remove #lift_speed {ns}.data {LIFT_PUSH}
execute store result storage {ns}:prestige stage.lift double 0.00001 run scoreboard players get #lift_speed {ns}.data
function {path}/climb with storage {ns}:prestige stage
""")
	risers: tuple[str, str] = (body, relics.replace("]", f",tag=!{ns}.prestige.anchored]"))
	write_function(f"{path}/climb", "\n".join(f"$execute as {riser} at @s run tp @s ~ ~$(lift) ~" for riser in risers))


def write_rebirth(path: str) -> None:
	""" Write the second half: the impact, the badge of the new level, and the fireworks. """
	ns: str = Mem.ctx.project_id
	body, badge, gems = (stage_entity(tag) for tag in ("body", "badge", "gem"))

	# /roll_call (right before the impact: a hero who left has lost nothing and gets no badge, and the others close ranks)
	write_function(f"{path}/roll_call", f"""
{"\n".join(
	f"execute unless entity @a[tag={ns}.prestige.hero,scores={{{ns}.prestige.slot={slot}}}] run function {path}/forfeit {{slot:{slot}}}" for slot in GROUPS
)}
scoreboard players set #heroes {ns}.data 0
execute as {body} store result score @s {ns}.data run scoreboard players add #heroes {ns}.data 1
""")
	write_function(f"{path}/forfeit", f"""
$execute as {hero_body("$(slot)")} at @s run tp @s ~ ~-500 ~
$data remove storage {ns}:prestige ceremony.heroes[{{slot:$(slot)}}]
""")

	# At yaw 0 an item display shows its back to the south, and the audience is in the north
	first_yaw: int = -sum(range(BADGE_SPIN, 0, -BADGE_BRAKE)) % 360
	gem_lines: str = "\n".join(
		f"summon item_display {BADGE_PLACE} {display_nbt('gem', f'{ns}:sapphire', scale=(0, 0, 0), rotation=f'{360 // GEMS * index}f,0f')}"
		for index in range(GEMS)
	)
	write_function(f"{path}/impact", f"""
function {path}/line_up
execute as {body} at @s run function {path}/rise

$summon item_display {BADGE_PLACE} {display_nbt("badge", f"{ns}:prestige/badge_$(rank)", scale=(0.1, 0.1, 0.1), rotation=f"{first_yaw}f,{BADGE_TILT}f")}
{gem_lines}
scoreboard players set #badge_spin {ns}.data {BADGE_SPIN}
""")

	# /rise (as the body of a hero, at them): in a group, a name tells each one apart, and long ones would overlap at the same height
	write_function(f"{path}/rise", f"""
{"\n".join(f"execute if score @s {ns}.data matches {slot} run tp @s ~ ~0.3 ~" for slot in GROUPS[1::2])}
rotate @s 180 -30
attribute @s scale base set 1.3
execute if score #heroes {ns}.data matches 2.. run data modify entity @s CustomName set from entity @s profile.name
execute if score #heroes {ns}.data matches 2.. run data modify entity @s CustomNameVisible set value true
particle {sapphire_dust()} ~ ~1.2 ~ 0.2 0.4 0.2 0.45 260 force {viewers()}
particle end_rod ~ ~1.2 ~ 0.3 0.5 0.3 0.35 160 force {viewers()}
""")

	# /unfold (the tick after: a display snaps to its first pose before it can ease to another)
	write_function(f"{path}/unfold", f"""
execute as {badge} run data merge entity @s {ease(9, scale=(8.4, 8.4, 8.4))}
execute as {gems} run data merge entity @s {ease(24, scale=(0.6, 0.6, 0.6), translation=(4.4, 0, 0))}
""")
	write_function(f"{path}/settle", f"execute as {badge} run data merge entity @s {ease(12, scale=cube(BADGE_SCALE))}")

	# /fireworks (macro: accent)
	write_function(f"{path}/fireworks", "\n".join(
		f'$summon firework_rocket ~{x} ~ ~{z} {{LifeTime:{life},FireworksItem:{{id:"firework_rocket",count:1,components:{{"minecraft:fireworks":{{'
		f'explosions:[{{shape:"large_ball",colors:[I;$(accent),16777215],has_twinkle:true}}]}}}}}}}}'
		for x, z, life in ROCKETS
	))

