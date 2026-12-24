
#> switch:competitive/squads/turns/welcome
#
# @executed	at @s & as @a[tag=switch.next_turn]
#
# @within	switch:modes/minigolf/turn/take {fr:"À vous de jouer !",en:"Your turn to play!"}
#			switch:modes/minigolf/turn/take_over {fr:"À vous de jouer !",en:"Your turn to play!"}
#			switch:modes/race/turn/take {fr:"À vous de conduire !",en:"Your turn to drive!"}
#			switch:modes/race/turn/take_over {fr:"À vous de conduire !",en:"Your turn to drive!"}
#
# @args		fr (string)
#			en (string)
#

tag @s remove switch.next_turn
tag @s remove switch.in_head
scoreboard players set @s switch.competitive.idle 0
title @s times 0 25 5
title @s subtitle ""
$execute if score @s switch.lang matches 0 run title @s title {"text": "$(fr)", "color": "#FFE60A"}
$execute if score @s switch.lang matches 1 run title @s title {"text": "$(en)", "color": "#FFE60A"}
execute at @s run playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 1 2

