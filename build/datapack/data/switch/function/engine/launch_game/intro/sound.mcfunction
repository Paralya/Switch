
#> switch:engine/launch_game/intro/sound
#
# @executed	as the player & at current position
#
# @within	advancement switch:engine/intro_sound
#

advancement revoke @s only switch:engine/intro_sound
execute if score @s switch.intro_sound matches 1 run playsound minecraft:item.mace.smash_ground_heavy ambient @s ~ ~ ~ 0.8 1
execute if score @s switch.intro_sound matches 2 run playsound minecraft:ui.button.click ambient @s ~ ~ ~ 0.5 1.4
execute if score @s switch.intro_sound matches 3 run playsound minecraft:item.trident.riptide_1 ambient @s ~ ~ ~ 0.5 1.4
scoreboard players reset @s switch.intro_sound

