
#> switch:modes/laser_game/teleport_players
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/laser_game/joined
#			switch:modes/laser_game/start [ as @a[tag=!detached,sort=random] ]
#			string in switch:modes/laser_game/tick
#

tag @s remove global.ignore

gamemode adventure @s
effect give @s saturation infinite 255 true
effect give @s regeneration 5 255 true
effect give @s weakness infinite 255 true
xp set @s 130 levels
xp set @s 1000 points

function switch:modes/_common/next_role {deal:"equal",roles:2}
execute if score #next_role switch.data matches 1 if data storage switch:main {map:"laser_game"} in switch:game run tp @s 2050 110 -1998 45 0
execute if score #next_role switch.data matches 1 run team join switch.laser_game.blue @s
execute if score #next_role switch.data matches 1 run scoreboard players set @s switch.alive 10
execute if score #next_role switch.data matches 2 if data storage switch:main {map:"laser_game"} in switch:game run tp @s 2002 110 -1950 -135 0
execute if score #next_role switch.data matches 2 run team join switch.laser_game.red @s
execute if score #next_role switch.data matches 2 run scoreboard players set @s switch.alive 11

