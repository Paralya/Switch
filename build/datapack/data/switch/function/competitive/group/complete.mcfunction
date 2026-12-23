
#> switch:competitive/group/complete
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/force_launch
#

tag @a remove switch.competitive.drawn
execute as @a[tag=!detached,sort=random] unless score @s switch.competitive.group matches 1.. run function switch:competitive/group/draw
execute if score #size switch.competitive matches 2.. as @a[tag=!detached,sort=random] run function switch:competitive/group/draw_if_alone

# Groups of three or more: the last player drawn may be alone, and takes a player from another drawn group
scoreboard players set #lone switch.competitive 0
execute if score #size switch.competitive matches 3.. as @a[tag=switch.competitive.drawn] run function switch:competitive/group/find_lone
execute if score #lone switch.competitive matches 1.. as @a[tag=switch.competitive.drawn] if score #lone switch.competitive matches 1.. run function switch:competitive/group/join_lone
tag @a remove switch.competitive.drawn
function switch:competitive/group/name_after_players

