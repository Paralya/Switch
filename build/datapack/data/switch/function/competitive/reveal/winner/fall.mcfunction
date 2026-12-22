
#> switch:competitive/reveal/winner/fall
#
# @within	switch:competitive/reveal/winner/step_0 with storage switch:competitive temp.winner
#
# @args		slot (unknown)
#

$tag @e[tag=switch.reveal.row_$(slot)] add switch.reveal.kept
execute as @e[tag=switch.reveal.row,tag=!switch.reveal.kept] run data merge entity @s {teleport_duration:12,start_interpolation:0,interpolation_duration:12,transformation:{left_rotation:[0f,0f,-0.12f,0.993f]}}
execute as @e[tag=switch.reveal.row,tag=!switch.reveal.kept] at @s run tp @s ~ ~-12 ~
$data merge entity @e[tag=switch.reveal.back_$(slot),limit=1] {block_state:"gold_block",brightness:{sky:15,block:15}}
$data merge entity @e[tag=switch.reveal.bar_$(slot),limit=1] {block_state:"gold_block"}
execute as @a[tag=!detached] at @s run playsound minecraft:block.beacon.deactivate ambient @s ~ ~ ~ 1 1.4
execute as @a[tag=!detached] at @s run playsound minecraft:block.trial_spawner.about_to_spawn_item ambient @s ~ ~ ~ 1 1.2

