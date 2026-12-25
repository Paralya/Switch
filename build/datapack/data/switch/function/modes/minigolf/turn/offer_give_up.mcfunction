
#> switch:modes/minigolf/turn/offer_give_up
#
# @executed	as @a[tag=!...,scores={switch.alive=1}]
#
# @within	switch:modes/minigolf/turn/tick [ as @a[tag=!...,scores={switch.alive=1}] ]
#

scoreboard players operation #group switch.competitive = @s switch.competitive.group
execute if entity @a[tag=!detached,tag=switch.watcher,tag=!switch.turns_done,predicate=switch:competitive/same_group] run function switch:modes/minigolf/translations/give_up_item

