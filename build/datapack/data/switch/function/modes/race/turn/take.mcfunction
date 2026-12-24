
#> switch:modes/race/turn/take
#
# @executed	at @s & as @a[tag=switch.next_turn]
#
# @within	switch:modes/race/turn/give [ at @s & as @a[tag=switch.next_turn] ]
#

scoreboard players set @s switch.alive 1
gamemode adventure @s
execute positioned as @n[tag=switch.given] run tp @s ~ ~ ~ ~ ~
ride @s mount @e[tag=switch.given,limit=1]
function switch:modes/race/advancements/inventory_changed_confirm
function switch:competitive/squads/turns/welcome {fr:"À vous de conduire !",en:"Your turn to drive!"}

