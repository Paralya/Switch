
#> switch:modes/race/classement/push_down_lower
#
# @executed	as @a[tag=!...,scores={switch.temp.checkpoint=0..}]
#
# @within	switch:modes/race/classement/main [ as @a[tag=!...,scores={switch.temp.checkpoint=0..}] ]
#

scoreboard players operation #checkpoint_below switch.data = @s switch.temp.checkpoint
scoreboard players remove #checkpoint_below switch.data 1
scoreboard players add @a[tag=!detached,tag=!switch.watcher,predicate=switch:has_lower_temp_checkpoint] switch.temp.classement 1

