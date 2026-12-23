
#> switch:competitive/auction/circle/enter
#
# @executed	as @a[tag=!detached,scores={switch.competitive.group=1}]
#
# @within	switch:competitive/auction/circle/stand with storage switch:competitive temp
#			switch:competitive/auction/circle/join with storage switch:competitive temp
#
# @args		angle (unknown)
#			radius (unknown)
#

execute if entity @s[gamemode=spectator] run spectate
gamemode adventure @s
$execute in switch:game positioned -27.5 101 -1999.5 rotated $(angle) 0 positioned ^ ^ ^$(radius) run tp @s ~ ~ ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s if block ~ ~-1 ~ #minecraft:air run tp @s ~ ~-1 ~
execute at @s anchored eyes run tp @s ~ ~ ~ facing -27.5 102.65 -1999.5

