
#> switch:competitive/launch
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 1 run return fail
execute unless entity @a[tag=!detached] run return fail
function switch:competitive/group/complete
dialog clear @a[tag=!detached]

scoreboard players set #state switch.competitive 2
scoreboard players set #game switch.competitive 0
scoreboard players set #results switch.competitive 0
scoreboard players set #captured switch.competitive 1
scoreboard players set #last_game switch.competitive 0
data remove storage switch:competitive last
data modify storage switch:competitive seen set value {}
stopwatch create switch:competitive
stopwatch restart switch:competitive
execute as @a[tag=!detached] at @s run playsound minecraft:item.goat_horn.sound.0 ambient @s
function switch:competitive/intermission

