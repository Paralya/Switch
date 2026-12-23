
#> switch:competitive/spectate
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/make_join
#			switch:player/trigger/attach/real_attach
#

function switch:player/practice/disable
tag @s add detached
tag @s add switch.competitive.spectator
clear @s
gamemode spectator @s
execute in switch:game run tp @s 0.5 101 -1988.5 180 0
tp @s @r[tag=!detached]
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Une session compétitive est en cours\nVous la regardez en spectateur\nUn organisateur peut vous y ajouter"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "A competitive session is running\nYou are watching it as a spectator\nAn organizer can add you to it"]

