
#> switch:modes/minigolf/turn/take
#
# @executed	at @s & as @a[tag=switch.next_turn]
#
# @within	switch:modes/minigolf/turn/give [ at @s & as @a[tag=switch.next_turn] ]
#

scoreboard players set @s switch.alive 1
scoreboard players set @s golf_ball.cooldown -1
gamemode adventure @s
attribute @s scale base set 0.5

execute as @e[tag=switch.given,limit=1] on passengers if entity @s[type=item_display] run tag @s add switch.given_display
data modify storage switch:temp last_spot set from entity @e[type=item_display,tag=switch.given_display,limit=1] item.components."minecraft:custom_data".Pos
loot replace entity @e[type=item_display,tag=switch.given_display,limit=1] container.0 loot golf_ball:player_head
data modify entity @e[type=item_display,tag=switch.given_display,limit=1] item.components."minecraft:custom_data".Pos set from storage switch:temp last_spot
tag @e[type=item_display,tag=switch.given_display,limit=1] remove switch.given_display

execute positioned as @e[tag=switch.given,limit=1] run tp @s ~ ~ ~ ~ ~
ride @s mount @e[tag=switch.given,limit=1]
function switch:competitive/squads/turns/welcome {fr:"À vous de jouer !",en:"Your turn to play!"}

