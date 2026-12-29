""" A square wall that closes slowly on the center of the map, for the modes whose last players could hide from each other.

A mode calls `border/start` once its map is chosen, and `border/second` each second. The engine takes the wall down.
The wall is one item display in the middle of the map, whose scale is the width of the zone.
Distances are kept in hundredths of a block in the scores.
"""
# Imports
from beet import DamageType, DamageTypeTag
from stewbeet import Mem, set_json_encoder, write_function

from ...resource_pack.border import FADE_TICKS, SHOWN, write_border
from ..maps.generation.shared_memory import map_areas

# Constants
HEIGHT: int = 192
""" Blocks the wall is tall. """

SPEED: int = 25
""" Hundredths of a block each side advances by in a second, on every map it can cross in time. """

WIDEST: int = 180
""" Most blocks from the center to each side at first: a game shows the wall only to players whose render distance reaches the center. """

CLOSED_AT: int = 720
""" Second of the game by which the wall has stopped, which makes it faster on the largest maps. """

WARNING: int = 30
""" Seconds between the message to the players and the first move, when the wall shows up and starts to hurt.

A map wider than the first square shows it with the message, as players appear outside.
"""

DAMAGE: int = 2
""" Health points lost each second outside. """


# Functions
def main() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:border"
	write_border()
	write_damage_type()
	write_wall()

	# /start (macro: after = second of the first move, last = blocks from the center to each side once the wall stops)
	write_function(f"{path}/start", f"""
$scoreboard players set #border_wait {ns}.data $(after)
$scoreboard players set #border_last {ns}.data $(last)00
data modify storage {ns}:border areas set value {{{",".join(f"{name}:{area(name)}" for name in map_areas)}}}
function {path}/measure with storage {ns}:main

# Fast enough to stop in time, and never slower than the usual speed
$scoreboard players set #border_moves {ns}.data $(after)
scoreboard players remove #border_moves {ns}.data {CLOSED_AT}
scoreboard players operation #border_speed {ns}.data = #border_last {ns}.data
scoreboard players operation #border_speed {ns}.data -= #border_half {ns}.data
scoreboard players operation #border_speed {ns}.data /= #border_moves {ns}.data
execute if score #border_speed {ns}.data matches ..{SPEED} run scoreboard players set #border_speed {ns}.data {SPEED}
scoreboard players set #border {ns}.data 1
""")
	write_function(f"{path}/measure", f"""
$data modify storage {ns}:border area set from storage {ns}:border areas.$(map)
execute store result score #border_half {ns}.data run data get storage {ns}:border area.half 100
execute store result score #border_x {ns}.data run data get storage {ns}:border area.x 100
execute store result score #border_z {ns}.data run data get storage {ns}:border area.z 100
function {path}/resize
""")

	# /second
	write_function(f"{path}/second", f"""
execute unless score #border {ns}.data matches 1 run return 0
execute if score #process_end {ns}.data matches 1.. run return 0
scoreboard players remove #border_wait {ns}.data 1

execute if score #border_wait {ns}.data matches {WARNING} run function {path}/warn
execute if score #border_wait {ns}.data matches {WARNING} if score #border_half {ns}.data matches {WIDEST}00.. run function {path}/raise
execute if score #border_wait {ns}.data matches 0 unless score #border_half {ns}.data matches {WIDEST}00.. run function {path}/raise
execute if score #border_wait {ns}.data matches 0 run function {path}/closing
execute if score #border_wait {ns}.data matches -{FADE_TICKS // 20} run function {path}/appeared
execute if score #border_wait {ns}.data matches ..-1 if score #border_half {ns}.data > #border_last {ns}.data run function {path}/advance
execute if score #border_wait {ns}.data matches ..0 run function {path}/check with storage {ns}:border zone
""")

	# /check (macro: a zone)
	write_function(f"{path}/check", f"""
$execute in {ns}:game positioned $(west) -512 $(north) as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] unless entity @s[dx=$(size),dy=2048,dz=$(size)] run function {path}/outside
""")
	write_function(f"{path}/outside", f"""
damage @s {DAMAGE} {ns}:border
title @s times 0 25 5
title @s[scores={{{ns}.lang=0}}] subtitle {{"text":"Revenez dans la zone !","color":"red"}}
title @s[scores={{{ns}.lang=1}}] subtitle {{"text":"Get back in the zone!","color":"red"}}
title @s title ""
execute at @s run playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 1 0.6
""")


def write_damage_type() -> None:
	""" The damage of the border, which nothing reduces: the kings of two modes resist nearly everything else. """
	ns: str = Mem.ctx.project_id
	Mem.ctx.data[ns][DamageType]["border"] = set_json_encoder(DamageType({"message_id": "outsideBorder", "scaling": "never", "exhaustion": 0}))
	for tag in ("bypasses_armor", "bypasses_enchantments", "bypasses_resistance", "bypasses_effects", "no_knockback"):
		Mem.ctx.data["minecraft"].damage_type_tags.merge({tag: set_json_encoder(DamageTypeTag({"values": [f"{ns}:border"]}))})


def write_wall() -> None:
	""" Write what shows the wall, scales it and takes it down.

	Its width and height only size the culling box, too big for Sodium to ever cull.
	Its mannequin has the longest tracking range of the game, which it shares with its vehicle: a display alone is sent within 160 blocks.
	"""
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:border"
	wall: str = f"@e[type=item_display,tag={ns}.border]"
	tint: str = 'item.components."minecraft:custom_model_data".colors[0]'

	write_function(f"{path}/raise", f"""
function {path}/summon with storage {ns}:border area
function {path}/scale with storage {ns}:border zone
execute store result score #border_born {ns}.data run time query gametime
scoreboard players set #border_day {ns}.data 24000
scoreboard players operation #border_born {ns}.data %= #border_day {ns}.data
execute as {wall} store result entity @s {tint} int 1 run scoreboard players get #border_born {ns}.data
""")
	write_function(f"{path}/appeared", f"""
execute as {wall} run data modify entity @s {tint} set value {SHOWN}
""")
	write_function(f"{path}/warn", f"""
tellraw @a[scores={{{ns}.lang=0}},tag=!detached] [{{"nbt":"ParalyaWarning","storage":"{ns}:main","interpret":true}},{{"text":" La zone se referme dans {WARNING} secondes, rapprochez-vous du centre !","color":"yellow"}}]
tellraw @a[scores={{{ns}.lang=1}},tag=!detached] [{{"nbt":"ParalyaWarning","storage":"{ns}:main","interpret":true}},{{"text":" The zone closes in {WARNING} seconds, head for the center!","color":"yellow"}}]
execute as @a[tag=!detached] at @s run playsound minecraft:block.beacon.activate ambient @s ~ ~ ~ 1 0.6
""")
	write_function(f"{path}/summon", f"""
$execute in {ns}:game positioned $(x) $(y) $(z) run forceload add ~ ~
$execute in {ns}:game run summon item_display $(x) $(y) $(z) {{Tags:["{ns}.border"],view_range:16f,width:600f,height:400f,brightness:{{sky:15,block:15}},item:{{id:"minecraft:stone",count:1,components:{{"minecraft:item_model":"{ns}:border","minecraft:custom_model_data":{{colors:[{SHOWN}]}}}}}},transformation:{{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]}},Passengers:[{{id:"minecraft:mannequin",Tags:["{ns}.border"],Invulnerable:true,Silent:true,NoGravity:true,immovable:true,hide_description:true,attributes:[{{id:"minecraft:scale",base:0.0625d}}],active_effects:[{{id:"minecraft:invisibility",duration:-1,show_particles:false}}]}}]}}
""")

	write_function(f"{path}/closing", f"""
title @a[tag=!detached] times 5 40 15
title @a[tag=!detached,scores={{{ns}.lang=0}}] subtitle {{"text":"La zone se referme !","color":"red"}}
title @a[tag=!detached,scores={{{ns}.lang=1}}] subtitle {{"text":"The zone is closing!","color":"red"}}
title @a[tag=!detached] title ""
execute as @a[tag=!detached] at @s run playsound minecraft:entity.wither.spawn ambient @s ~ ~ ~ 0.3 1.4
""")
	write_function(f"{path}/advance", f"""
scoreboard players operation #border_half {ns}.data -= #border_speed {ns}.data
scoreboard players operation #border_half {ns}.data > #border_last {ns}.data
function {path}/resize
function {path}/scale with storage {ns}:border zone
""")

	# /resize, which keeps for /check the square the players stay in, a block shorter as a selector adds one to its volume
	write_function(f"{path}/resize", f"""
scoreboard players operation #border_corner {ns}.data = #border_x {ns}.data
execute store result storage {ns}:border zone.west double 0.01 run scoreboard players operation #border_corner {ns}.data -= #border_half {ns}.data
scoreboard players operation #border_corner {ns}.data = #border_z {ns}.data
execute store result storage {ns}:border zone.north double 0.01 run scoreboard players operation #border_corner {ns}.data -= #border_half {ns}.data
execute store result storage {ns}:border zone.width double 0.02 run scoreboard players get #border_half {ns}.data
scoreboard players operation #border_corner {ns}.data = #border_half {ns}.data
execute store result storage {ns}:border zone.size double 0.02 run scoreboard players remove #border_corner {ns}.data 50
""")
	write_function(f"{path}/scale", f"""
$execute as {wall} run data merge entity @s {{start_interpolation:0,interpolation_duration:20,transformation:{{scale:[$(width)f,{HEIGHT}f,$(width)f]}}}}
""")

	# /stop, from engine/stop
	write_function(f"{path}/stop", f"""
scoreboard players set #border {ns}.data 0
execute at {wall} run forceload remove ~ ~
kill @e[tag={ns}.border]
""")


def area(name: str) -> str:
	""" SNBT of a map for the border: the middle of its ground, the foot of the wall, and half the side of the first square.

	The middle is the one of a block, since a macro writes 8.0 as 8, which the game reads as 8.5 in a position.
	"""
	(x1, y1, z1), (x2, _, z2) = map_areas[name]
	return f"{{x:{(x1 + x2) // 2 + 0.5}d,y:{y1 - 8}d,z:{(z1 + z2) // 2 + 0.5}d,half:{min(max(x2 - x1, z2 - z1) / 2 + 1, WIDEST)}d}}"

