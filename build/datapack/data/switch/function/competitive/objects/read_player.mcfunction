
#> switch:competitive/objects/read_player
#
# @executed	as @a[tag=switch.competitive.victim]
#
# @within	switch:competitive/objects/use_curse [ as @a[tag=switch.competitive.victim] ]
#

# As a player: storage temp.aimed
function switch:competitive/name
execute store result storage switch:competitive temp.aimed_group int 1 run scoreboard players get @s switch.competitive.group
data modify storage switch:competitive temp.aimed set value {}
data modify storage switch:competitive temp.aimed.fr set from storage switch:competitive temp.name
data modify storage switch:competitive temp.aimed.en set from storage switch:competitive temp.name
function switch:competitive/objects/read_player_color with storage switch:competitive temp

