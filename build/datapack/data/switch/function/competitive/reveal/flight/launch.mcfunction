
#> switch:competitive/reveal/flight/launch
#
# @executed	in switch:game
#
# @within	switch:competitive/reveal/flight/tick
#

scoreboard players remove #until_wave switch.competitive 1
execute if score #until_wave switch.competitive matches 1.. run return 0
scoreboard players operation #until_wave switch.competitive = #pace switch.competitive
scoreboard players set #launching switch.competitive 0
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[0] unless score #0_1 switch.competitive.tally = #sent_1 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:1}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[1] unless score #0_2 switch.competitive.tally = #sent_2 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:2}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[2] unless score #0_3 switch.competitive.tally = #sent_3 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:3}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[3] unless score #0_4 switch.competitive.tally = #sent_4 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:4}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[4] unless score #0_5 switch.competitive.tally = #sent_5 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:5}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[5] unless score #0_6 switch.competitive.tally = #sent_6 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:6}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[6] unless score #0_7 switch.competitive.tally = #sent_7 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:7}
execute if score #stage switch.competitive matches 0 if data storage switch:main selections[7] unless score #0_8 switch.competitive.tally = #sent_8 switch.competitive run function switch:competitive/reveal/flight/throw_0 {slot:8}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[0] unless score #1_1 switch.competitive.tally = #sent_1 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:1}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[1] unless score #1_2 switch.competitive.tally = #sent_2 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:2}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[2] unless score #1_3 switch.competitive.tally = #sent_3 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:3}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[3] unless score #1_4 switch.competitive.tally = #sent_4 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:4}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[4] unless score #1_5 switch.competitive.tally = #sent_5 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:5}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[5] unless score #1_6 switch.competitive.tally = #sent_6 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:6}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[6] unless score #1_7 switch.competitive.tally = #sent_7 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:7}
execute if score #stage switch.competitive matches 1 if data storage switch:main selections[7] unless score #1_8 switch.competitive.tally = #sent_8 switch.competitive run function switch:competitive/reveal/flight/throw_1 {slot:8}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[0] unless score #2_1 switch.competitive.tally = #sent_1 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:1}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[1] unless score #2_2 switch.competitive.tally = #sent_2 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:2}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[2] unless score #2_3 switch.competitive.tally = #sent_3 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:3}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[3] unless score #2_4 switch.competitive.tally = #sent_4 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:4}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[4] unless score #2_5 switch.competitive.tally = #sent_5 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:5}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[5] unless score #2_6 switch.competitive.tally = #sent_6 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:6}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[6] unless score #2_7 switch.competitive.tally = #sent_7 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:7}
execute if score #stage switch.competitive matches 2 if data storage switch:main selections[7] unless score #2_8 switch.competitive.tally = #sent_8 switch.competitive run function switch:competitive/reveal/flight/throw_2 {slot:8}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[0] unless score #3_1 switch.competitive.tally = #sent_1 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:1}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[1] unless score #3_2 switch.competitive.tally = #sent_2 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:2}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[2] unless score #3_3 switch.competitive.tally = #sent_3 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:3}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[3] unless score #3_4 switch.competitive.tally = #sent_4 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:4}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[4] unless score #3_5 switch.competitive.tally = #sent_5 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:5}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[5] unless score #3_6 switch.competitive.tally = #sent_6 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:6}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[6] unless score #3_7 switch.competitive.tally = #sent_7 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:7}
execute if score #stage switch.competitive matches 3 if data storage switch:main selections[7] unless score #3_8 switch.competitive.tally = #sent_8 switch.competitive run function switch:competitive/reveal/flight/throw_3 {slot:8}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[0] unless score #4_1 switch.competitive.tally = #sent_1 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:1}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[1] unless score #4_2 switch.competitive.tally = #sent_2 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:2}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[2] unless score #4_3 switch.competitive.tally = #sent_3 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:3}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[3] unless score #4_4 switch.competitive.tally = #sent_4 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:4}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[4] unless score #4_5 switch.competitive.tally = #sent_5 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:5}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[5] unless score #4_6 switch.competitive.tally = #sent_6 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:6}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[6] unless score #4_7 switch.competitive.tally = #sent_7 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:7}
execute if score #stage switch.competitive matches 4 if data storage switch:main selections[7] unless score #4_8 switch.competitive.tally = #sent_8 switch.competitive run function switch:competitive/reveal/flight/throw_4 {slot:8}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[0] unless score #5_1 switch.competitive.tally = #sent_1 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:1}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[1] unless score #5_2 switch.competitive.tally = #sent_2 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:2}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[2] unless score #5_3 switch.competitive.tally = #sent_3 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:3}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[3] unless score #5_4 switch.competitive.tally = #sent_4 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:4}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[4] unless score #5_5 switch.competitive.tally = #sent_5 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:5}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[5] unless score #5_6 switch.competitive.tally = #sent_6 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:6}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[6] unless score #5_7 switch.competitive.tally = #sent_7 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:7}
execute if score #stage switch.competitive matches 5 if data storage switch:main selections[7] unless score #5_8 switch.competitive.tally = #sent_8 switch.competitive run function switch:competitive/reveal/flight/throw_5 {slot:8}
execute if score #launching switch.competitive matches 1 as @a[tag=!detached] at @s run playsound minecraft:entity.snowball.throw ambient @s ~ ~ ~ 0.4 0.8

