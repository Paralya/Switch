
#> switch:competitive/reveal/draw/light
#
# @within	switch:competitive/reveal/draw/step_0 {pitch:0.80}
#			switch:competitive/reveal/draw/step_1 {pitch:0.88}
#			switch:competitive/reveal/draw/step_2 {pitch:0.96}
#			switch:competitive/reveal/draw/step_3 {pitch:1.04}
#			switch:competitive/reveal/draw/step_4 {pitch:1.12}
#			switch:competitive/reveal/draw/step_5 {pitch:1.20}
#			switch:competitive/reveal/draw/step_6 {pitch:1.28}
#			switch:competitive/reveal/draw/step_7 {pitch:1.36}
#			switch:competitive/reveal/draw/step_8 {pitch:1.44}
#			switch:competitive/reveal/draw/step_9 {pitch:1.52}
#
# @args		pitch (double)
#

scoreboard players add #light switch.competitive 1
scoreboard players operation #lit switch.competitive = #light switch.competitive
scoreboard players operation #lit switch.competitive %= #tied switch.competitive
execute as @e[tag=switch.reveal.back] run data merge entity @s {block_state:"gray_concrete",brightness:{sky:7,block:7}}
execute if score #row_1 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_1,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_2 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_2,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_3 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_3,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_4 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_4,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_5 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_5,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_6 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_6,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_7 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_7,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
execute if score #row_8 switch.competitive = #lit switch.competitive run data merge entity @e[tag=switch.reveal.back_8,limit=1] {block_state:"yellow_concrete",brightness:{sky:15,block:15}}
$execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.hat ambient @s ~ ~ ~ 1 $(pitch)
$execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 0.6 $(pitch)

