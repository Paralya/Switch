
#> switch:competitive/squads/turns/tick
#
# @within	switch:competitive/squads/tick
#

# The flight that opens a game holds everyone
execute if score #game_ticks switch.data matches ..264 if score #entities cinemalya.data matches 1.. in switch:game if entity @e[type=item_display,tag=cinemalya.cinematic,distance=0..] run return 0
execute as @a[tag=switch.absent] if predicate switch:presses_a_key run tag @s remove switch.absent
execute as @a[tag=!detached,tag=switch.watcher] run function switch:competitive/squads/turns/watch

