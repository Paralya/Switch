
#> switch:lobby/npc/tick
#
# @executed	as 20180612-2024-2025-2026-300000000012 & at @s
#
# @within	switch:lobby/npc/ofchara/tick {facing:"@p[gamemode=!spectator,distance=..5]"} [ as 20180612-2024-2025-2026-300000000012 & at @s ]
#			switch:lobby/npc/fhara/tick {facing:"@p[gamemode=!spectator,distance=..5]"} [ as 20180612-2024-2025-2026-300000000022 & at @s ]
#
# @args		facing (string)
#

# If body is locked, set a score
execute store success score #body_locked switch.data if entity @s[tag=switch.npc.body_locked]

# Face the player
scoreboard players set #facing switch.data 0
$execute store result score #facing switch.data positioned ~ ~1.69 ~ facing entity $(facing) eyes run tp @s ~ ~ ~ ~ ~
execute if score #facing switch.data matches 0 run return 0

# Store head rotation (pitch)
execute store result entity @s Pose.Head[0] float 1 run data get entity @s Rotation[1]

# If body locked, store yaw rotation (current yaw - previous yaw), the previous yaw being read once the rotation is reset
execute if score #body_locked switch.data matches 1 store result score #new_yaw switch.data run data get entity @s Rotation[0] 1000
execute if entity @s[tag=switch.npc.body_locked] run tp @s ~ ~ ~ ~ ~
execute if score #body_locked switch.data matches 1 store result score #previous_yaw switch.data run data get entity @s Rotation[0] 1000
execute if score #body_locked switch.data matches 1 run scoreboard players operation #new_yaw switch.data -= #previous_yaw switch.data
execute if score #body_locked switch.data matches 1 store result entity @s Pose.Head[1] float 0.001 run scoreboard players get #new_yaw switch.data

# If body isn't locked, reset head yaw
execute if score #body_locked switch.data matches 0 run data modify entity @s Pose.Head[1] set value 0.0f

# Make sure the armor stand is riding the interaction entity
execute if entity @s[predicate=!switch:has_vehicle] run ride @s mount @n[type=interaction,tag=switch.npc,distance=..5]

