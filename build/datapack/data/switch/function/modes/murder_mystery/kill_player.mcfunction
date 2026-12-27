
#> switch:modes/murder_mystery/kill_player
#
# @executed	as the player & at current position
#
# @within	switch:modes/murder_mystery/entity_hurt_player
#			switch:modes/murder_mystery/entity_hurt_player [ at @s ]
#			switch:modes/murder_mystery/throw/loop [ at @s & as @a[tag=!detached,gamemode=adventure,distance=..1] & at @s ]
#

# Playsound & Spectator
execute as @a[tag=!detached] at @s run playsound entity.player.hurt ambient @s
execute if entity @s[gamemode=!spectator] run scoreboard players add @s switch.stats.deaths 1
gamemode spectator @s

# Summon dead body with username
function switch:utils/read_profile
data modify storage switch:main Rotation set from entity @s Rotation
execute summon mannequin run function switch:modes/murder_mystery/apply_properties_to_mannequin

# Lay the body on the ground below a player killed in the air (an immovable mannequin never falls)
execute if entity @s[nbt={OnGround:false}] rotated ~ 90 run function #bs.raycast:run {with:{blocks:true,entities:false,max_distance:128,on_entry_point:"tp @e[type=mannequin,tag=switch.new_body] ~ ~ ~"}}

# Drop bow over the body if detective
execute if data entity @s Inventory[].components."minecraft:custom_data".switch.detective_bow at @e[type=mannequin,tag=switch.new_body] run summon item_display ~ ~1 ~ {item:{id:"bow",count:1},Tags:["switch.detective_bow"],Glowing:true}
execute if data entity @s equipment.offhand.components."minecraft:custom_data".switch.detective_bow at @e[type=mannequin,tag=switch.new_body] run summon item_display ~ ~1 ~ {item:{id:"bow",count:1},Tags:["switch.detective_bow"],Glowing:true}
tag @e[type=mannequin,tag=switch.new_body] remove switch.new_body

# Title & clear
function switch:modes/murder_mystery/translations/kill_player
clear @s

# Killed by murderer as murderer?
scoreboard players set #murderer_killer switch.data 0
execute on attacker if score @s switch.temp.role matches 3 run scoreboard players set #murderer_killer switch.data 1
execute unless score #test_mode switch.data matches 1 if score #murderer_killer switch.data matches 1 if score @s switch.temp.role matches 3 run advancement grant @s only switch:visible/80

