
# Imports
from stewbeet import Mem, write_function

from .definitions import NPCS, Npc
from .talk import write_talks


def write_npc() -> None:
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:lobby/npc"
	write_talks()

	# /tick (generic body-locked NPC look-at logic, macro)
	write_function(f"{path}/tick", f"""
# If body is locked, set a score
execute store success score #body_locked {ns}.data if entity @s[tag={ns}.npc.body_locked]

# Face the player
scoreboard players set #facing {ns}.data 0
$execute store result score #facing {ns}.data positioned ~ ~1.69 ~ facing entity $(facing) eyes run tp @s ~ ~ ~ ~ ~
execute if score #facing {ns}.data matches 0 run return 0

# Store head rotation (pitch)
execute store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1]

# If body locked, store yaw rotation (current yaw - previous yaw), the previous yaw being read once the rotation is reset
execute if score #body_locked {ns}.data matches 1 store result score #new_yaw {ns}.data run data get entity @s Rotation[0] 1000
execute if entity @s[tag={ns}.npc.body_locked] run tp @s ~ ~ ~ ~ ~
execute if score #body_locked {ns}.data matches 1 store result score #previous_yaw {ns}.data run data get entity @s Rotation[0] 1000
execute if score #body_locked {ns}.data matches 1 run scoreboard players operation #new_yaw {ns}.data -= #previous_yaw {ns}.data
execute if score #body_locked {ns}.data matches 1 store result entity @s Pose.Head[1] float 0.001 run scoreboard players get #new_yaw {ns}.data

# If body isn't locked, reset head yaw
execute if score #body_locked {ns}.data matches 0 run data modify entity @s Pose.Head[1] set value 0.0f

# Make sure the armor stand is riding the interaction entity
execute if entity @s[predicate=!{ns}:has_vehicle] run ride @s mount @n[type=interaction,tag={ns}.npc,distance=..5]
""")

	for number, npc in enumerate(NPCS, start=1):
		write_body(npc, f"20180612-2024-2025-2026-3000000000{number}")


def write_body(npc: Npc, uuid: str) -> None:
	""" Write <npc>/summon and <npc>/tick, both run where the character stands. `uuid` lacks its last digit. """
	ns: str = Mem.ctx.project_id
	path: str = f"{ns}:lobby/npc/{npc.key}"
	dyed: str = f"count:1,components:{{dyed_color:{npc.color}}}"

	write_function(f"{path}/summon", f"""
# Summon
summon interaction ~ ~2.5 ~ {{UUID:uuid("{uuid}1"),Tags:["{ns}.npc","{ns}.npc.{npc.key}","detached"],height:-2.5f,response:0b,Passengers:[{{id:"minecraft:armor_stand",UUID:uuid("{uuid}2"),Tags:["{ns}.npc","{ns}.npc.{npc.key}","{ns}.npc.body_locked","detached"],Marker:true,Rotation:[{npc.yaw}f,0f],Invulnerable:true,PersistenceRequired:true,NoBasePlate:true,NoGravity:true,ShowArms:true,DisabledSlots:4144959,Pose:{{Head:[0f,0f,1f],{npc.pose}}},equipment:{{feet:{{id:"leather_boots",{dyed}}},legs:{{id:"leather_leggings",{dyed}}},chest:{{id:"leather_chestplate",{dyed}}},head:{{id:"player_head",count:1,components:{{profile:{{name:"{npc.name}"}}}}}},{npc.held}}}}}]}}

# Register the interaction entity right click event
execute as @n[type=interaction,tag={ns}.npc.{npc.key}] run function #bs.interaction:on_right_click {{ run: "function {path}/on_right_click", executor: "source" }}
""")

	write_function(f"{path}/tick", f"""
# No selector finds the interaction in a chunk still loading, and the clicks would never be registered
execute if loaded ~ ~ ~ unless entity {uuid}2 run function {path}/summon

# Tick function
execute as {uuid}2 at @s run function {ns}:lobby/npc/tick {{facing:"@p[gamemode=!spectator,distance=..5]"}}
""")

