
#> switch:modes/build_battle/joined
#
# @executed	in switch:build_battle
#
# @within	switch:modes/build_battle/calls/joined [ in switch:build_battle ]
#

# A plot is given once a game, so a player who left or detached comes back to theirs, and a new one only comes before the ratings
execute unless score @s switch.temp.id matches 0.. if score #build_battle_state switch.data matches ..1 run scoreboard players set @s switch.temp.id -1
execute if score @s switch.temp.id matches -1 summon marker run function switch:modes/build_battle/preparation/summon_marker
execute if score @s switch.temp.id matches 0.. run function switch:modes/build_battle/back_to_plot
execute unless score @s switch.temp.id matches 0.. run gamemode spectator @s

# Join the others at the build they rate
execute if score #build_battle_state switch.data matches 2 at @e[type=marker,tag=switch.marker_temp] run spreadplayers ~24 ~24 0 10 under 128 false @s

