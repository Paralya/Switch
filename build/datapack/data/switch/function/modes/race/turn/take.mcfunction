
#> switch:modes/race/turn/take
#
# @executed	as @a[tag=switch.next_turn]
#
# @within	switch:modes/race/turn/give [ as @a[tag=switch.next_turn] ]
#

scoreboard players set @s switch.alive 1
gamemode adventure @s
tp @s @n[tag=switch.given]
ride @s mount @e[tag=switch.given,limit=1]
function switch:modes/race/advancements/inventory_changed_confirm
function switch:competitive/squads/turns/welcome {fr:"À vous de conduire !",en:"Your turn to drive!"}

