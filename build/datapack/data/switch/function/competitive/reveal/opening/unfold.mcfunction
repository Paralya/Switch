
#> switch:competitive/reveal/opening/unfold
#
# @within	switch:competitive/reveal/opening/step_1 {slot:1,pitch:1.0}
#			switch:competitive/reveal/opening/step_2 {slot:2,pitch:1.1}
#			switch:competitive/reveal/opening/step_3 {slot:3,pitch:1.2}
#			switch:competitive/reveal/opening/step_4 {slot:4,pitch:1.3}
#			switch:competitive/reveal/opening/step_5 {slot:5,pitch:1.4}
#			switch:competitive/reveal/opening/step_6 {slot:6,pitch:1.5}
#			switch:competitive/reveal/opening/step_7 {slot:7,pitch:1.6}
#			switch:competitive/reveal/opening/step_8 {slot:8,pitch:1.7}
#
# @args		slot (int)
#			pitch (double)
#

$scoreboard players set #to_open_$(slot) switch.competitive 10000
$execute as @a[tag=!detached] at @s run playsound minecraft:block.iron_trapdoor.open ambient @s ~ ~ ~ 0.5 $(pitch)

