
#> switch:competitive/reveal/winner/gild
#
# @within	switch:competitive/reveal/winner/step_1 with storage switch:competitive temp.winner
#
# @args		slot (unknown)
#

$scoreboard players set #to_bar_$(slot) switch.competitive 10000
$data modify entity @e[tag=switch.reveal.bar_$(slot),limit=1] block_state set value "minecraft:gold_block"
execute as @a[tag=!detached] at @s run playsound minecraft:block.beacon.power_select ambient @s ~ ~ ~ 0.7 1.4
execute as @a[tag=!detached] at @s run playsound minecraft:block.trial_spawner.about_to_spawn_item ambient @s ~ ~ ~ 1 1.1

