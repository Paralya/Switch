
#> switch:competitive/request/welcome
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/request/accept [ as @a[tag=!detached] ]
#

scoreboard players set #found switch.competitive 1
function switch:competitive/group/move
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " rejoint votre groupe."]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"selector": "@s", "color": "#FFE60A"}, " joins your group."]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound entity.player.levelup ambient @s ~ ~ ~ 0.6 1.4
function switch:competitive/banners/refresh

