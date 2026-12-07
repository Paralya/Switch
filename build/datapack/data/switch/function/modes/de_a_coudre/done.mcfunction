
#> switch:modes/de_a_coudre/done
#
# @executed	at @s
#
# @within	switch:modes/de_a_coudre/tick [ at @s ]
#

function switch:modes/_common/place_wool_count_sides

execute if score #points switch.data matches 5 run setblock ~ ~ ~ emerald_block
function switch:modes/_common/firework

execute if score #points switch.data matches 5 run scoreboard players set #points switch.data 6
execute if score #points switch.data matches 6 run scoreboard players add @s switch.temp.nb_de_a_coudre 1
execute unless score #test_mode switch.data matches 1 if score @s switch.temp.nb_de_a_coudre matches 3 run advancement grant @s only switch:visible/21
function switch:modes/de_a_coudre/translations/done
scoreboard players operation @s switch.temp.points += #points switch.data

execute as @a[tag=!detached] at @s run playsound entity.player.levelup ambient @s
gamemode spectator @s

