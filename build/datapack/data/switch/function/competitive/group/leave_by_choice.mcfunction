
#> switch:competitive/group/leave_by_choice
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/group/move
#			switch:competitive/banners/leave
#

scoreboard players operation #kept switch.competitive = #group switch.competitive
scoreboard players operation #group switch.competitive = @s switch.competitive.group
function switch:competitive/group/leave
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " quitte votre groupe."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " leaves your group."]
scoreboard players operation #group switch.competitive = #kept switch.competitive

