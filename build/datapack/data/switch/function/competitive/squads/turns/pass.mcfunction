
#> switch:competitive/squads/turns/pass
#
# @within	string in switch:modes/minigolf/turn/give
#			string in switch:modes/race/turn/give
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute unless entity @a[tag=!detached,tag=switch.watcher,tag=!switch.absent,tag=!switch.turns_done,predicate=switch:competitive/same_group] run return fail

scoreboard players set #least switch.competitive 2147483647
scoreboard players operation #least switch.competitive < @a[tag=!detached,tag=switch.watcher,tag=!switch.absent,tag=!switch.turns_done,predicate=switch:competitive/same_group] switch.competitive.turns
execute as @a[tag=!detached,tag=switch.watcher,tag=!switch.absent,tag=!switch.turns_done,predicate=switch:competitive/same_group] if score @s switch.competitive.turns = #least switch.competitive run tag @s add switch.competitive.candidate
tag @a[tag=switch.competitive.candidate,sort=random,limit=1] add switch.next_turn
tag @a remove switch.competitive.candidate

scoreboard players add @a[tag=switch.next_turn] switch.competitive.turns 1
tag @a[tag=switch.next_turn] remove switch.watcher
tag @s add switch.watcher
title @s actionbar ""
execute if score @s switch.competitive.idle matches 200.. run function switch:competitive/squads/turns/leave_out
return 1

