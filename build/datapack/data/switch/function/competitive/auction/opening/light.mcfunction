
#> switch:competitive/auction/opening/light
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/opening/step_94 {pitch:0.70}
#			switch:competitive/auction/opening/step_95 {pitch:0.78}
#			switch:competitive/auction/opening/step_96 {pitch:0.86}
#			switch:competitive/auction/opening/step_97 {pitch:0.94}
#			switch:competitive/auction/opening/step_98 {pitch:1.02}
#			switch:competitive/auction/opening/step_99 {pitch:1.10}
#			switch:competitive/auction/opening/step_100 {pitch:1.18}
#			switch:competitive/auction/opening/step_101 {pitch:1.26}
#			switch:competitive/auction/opening/step_102 {pitch:1.34}
#			switch:competitive/auction/opening/step_103 {pitch:1.42}
#			switch:competitive/auction/opening/step_104 {pitch:1.50}
#			switch:competitive/auction/opening/step_105 {pitch:1.58}
#
# @args		pitch (double)
#

scoreboard players add #light switch.competitive 1
scoreboard players operation #lit switch.competitive = #light switch.competitive
scoreboard players operation #lit switch.competitive %= #5 switch.data
execute as @e[tag=switch.auction.lot] run data merge entity @s {Glowing:0b,start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[2f,2f,2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #lit switch.competitive matches 0 run data merge entity @e[tag=switch.auction.lot_0,limit=1] {Glowing:1b,start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #lit switch.competitive matches 1 run data merge entity @e[tag=switch.auction.lot_1,limit=1] {Glowing:1b,start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #lit switch.competitive matches 2 run data merge entity @e[tag=switch.auction.lot_2,limit=1] {Glowing:1b,start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #lit switch.competitive matches 3 run data merge entity @e[tag=switch.auction.lot_3,limit=1] {Glowing:1b,start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
execute if score #lit switch.competitive matches 4 run data merge entity @e[tag=switch.auction.lot_4,limit=1] {Glowing:1b,start_interpolation:0,interpolation_duration:2,transformation:{translation:[0f,0f,0f],scale:[3.2f,3.2f,3.2f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.hat ambient @s ~ ~ ~ 1 $(pitch)
$execute as @a[tag=!detached] at @s run playsound minecraft:block.note_block.pling ambient @s ~ ~ ~ 0.5 $(pitch)

