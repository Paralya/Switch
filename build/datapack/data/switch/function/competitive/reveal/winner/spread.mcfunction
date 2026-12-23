
#> switch:competitive/reveal/winner/spread
#
# @within	switch:competitive/reveal/winner/step_11 with storage switch:competitive temp.winner
#
# @args		slot (unknown)
#

execute in switch:game run summon block_display 0.5 110.5 -2035.92 {Tags:["switch.competitive.board","global.ignore.kill","switch.reveal.gold"],brightness:{sky:15,block:15},block_state:"gold_block",transformation:{translation:[-9f,-0.655f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],scale:[18f,1.31f,0.24f]}}
$scoreboard players set #to_open_$(slot) switch.competitive 0
execute as @a[tag=!detached] at @s run playsound minecraft:block.trial_spawner.open_shutter ambient @s ~ ~ ~ 1 0.8

