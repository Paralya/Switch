
#> switch:competitive/force_launch
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/launch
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
scoreboard players set #since_auction switch.competitive 0
data remove storage switch:competitive last
data remove storage switch:competitive recap
data modify storage switch:competitive seen set value {}
data modify storage switch:competitive auction_bag set value []
data modify storage switch:competitive history set value []
data modify storage switch:competitive pending set value []
stopwatch create switch:competitive
stopwatch restart switch:competitive
execute as @a[tag=!detached] at @s run playsound minecraft:item.goat_horn.sound.0 ambient @s
function switch:competitive/intermission

