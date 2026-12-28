
#> switch:competitive/squads/turns/tick
#
# @within	switch:competitive/squads/tick
#

# The flight that opens a game holds everyone
execute if entity @a[tag=!detached,tag=switch.in_map_intro] run return 0
execute as @a[tag=switch.absent] if predicate switch:presses_a_key run tag @s remove switch.absent
execute as @a[tag=!detached,tag=switch.watcher] run function switch:competitive/squads/turns/watch

