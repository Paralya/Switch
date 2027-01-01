
#> switch:modes/sus_ouistiti/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/sus_ouistiti/calls/start
#

# The trunk is restored before anyone lands in it, without the lava of the last game
execute if score #rg_sos_ouistiti switch.data matches 1.. run function switch:modes/_common/finish_regeneration {map:"sos_ouistiti"}
schedule clear switch:maps/survival/sos_ouistiti/regenerate

# Adventure, so nobody breaks the trunk
execute as @a[tag=!detached] run gamemode adventure @s
function switch:modes/_common/pvp_arena/start_common
# Resistance II for the whole game, and no knockback until the invincibility given by /second ends
effect give @a[tag=!detached] resistance infinite 1 true
execute as @a[tag=!detached] run attribute @s knockback_resistance base set 1
# The map's own spread would put most players near the top of the trunk
scoreboard players set #do_spreadplayers switch.data 0
function switch:maps/choose_map_for {id:"sus_ouistiti", maps:["sos_ouistiti"]}

gamerule minecraft:keep_inventory true
gamerule minecraft:natural_health_regeneration true
gamerule minecraft:fall_damage false

function switch:translations/common/pvp19_start

scoreboard players set #remaining_time switch.data 1083
scoreboard players set #sus_ouistiti_seconds switch.data -3
scoreboard players set #lava_y switch.data 101
scoreboard players set #lava_delay switch.data 5
scoreboard players set #firework_delay switch.data 30
scoreboard players set #process_end switch.data 0
scoreboard objectives setdisplay list switch.health

scoreboard objectives add switch.temp.kill playerKillCount
scoreboard objectives add switch.temp.fireworks_used minecraft.used:minecraft.firework_rocket
scoreboard objectives add switch.temp.fireworks_held dummy
scoreboard objectives add switch.temp.height dummy
scoreboard objectives add switch.temp.top_seconds dummy

execute as @a[tag=!detached] run function switch:modes/sus_ouistiti/give_items
execute in switch:game run spreadplayers 12021 -3978 0 17 under 128 false @a[tag=!detached]
# Second draw for those the lava would reach in the first seconds
execute as @a[tag=!detached] at @s if entity @s[y=101,dy=8] in switch:game run spreadplayers 12021 -3978 0 17 under 128 false @s
execute if score #squads switch.competitive matches 1 run function switch:competitive/squads/gather

