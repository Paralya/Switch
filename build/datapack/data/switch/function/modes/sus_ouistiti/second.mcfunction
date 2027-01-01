
#> switch:modes/sus_ouistiti/second
#
# @within	switch:modes/sus_ouistiti/calls/second
#

scoreboard players add #sus_ouistiti_seconds switch.data 1
scoreboard players remove #remaining_time switch.data 1
function switch:modes/sus_ouistiti/xp_bar
# The map intro holds /second back, so the 10 s of invincibility count from its first call, not from /start
execute if score #sus_ouistiti_seconds switch.data matches -2 run effect give @a[tag=!detached] resistance 10 255 true
execute if score #sus_ouistiti_seconds switch.data matches 8 as @a[tag=!detached] run attribute @s knockback_resistance base reset
execute if score #sus_ouistiti_seconds switch.data matches 15 run gamerule minecraft:fall_damage true

scoreboard players remove #lava_delay switch.data 1
execute if score #lava_delay switch.data matches ..0 if score #lava_y switch.data matches ..200 run function switch:modes/sus_ouistiti/rise_lava

# A rocket every 30 s for those who hold none
scoreboard players remove #firework_delay switch.data 1
execute if score #firework_delay switch.data matches ..0 as @a[tag=!detached,gamemode=adventure,scores={switch.temp.fireworks_held=0}] run give @s firework_rocket
execute if score #firework_delay switch.data matches ..0 run scoreboard players set #firework_delay switch.data 30

execute if score #remaining_players switch.data matches 2.. run function switch:modes/sus_ouistiti/highest_player

# Actionbar
function switch:modes/_common/compute_mins_secs
function switch:translations/common/actionbar_time_pvp19

