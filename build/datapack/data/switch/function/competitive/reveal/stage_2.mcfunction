
#> switch:competitive/reveal/stage_2
#
# @within	switch:competitive/reveal/next
#

# The game with the most items to receive sets the pace
scoreboard players set #waves switch.competitive 0
scoreboard players operation #sent_1 switch.competitive = #shown_1 switch.competitive
scoreboard players operation #sent_2 switch.competitive = #shown_2 switch.competitive
scoreboard players operation #sent_3 switch.competitive = #shown_3 switch.competitive
scoreboard players operation #sent_4 switch.competitive = #shown_4 switch.competitive
scoreboard players operation #sent_5 switch.competitive = #shown_5 switch.competitive
scoreboard players operation #sent_6 switch.competitive = #shown_6 switch.competitive
scoreboard players operation #sent_7 switch.competitive = #shown_7 switch.competitive
scoreboard players operation #sent_8 switch.competitive = #shown_8 switch.competitive
execute if data storage switch:main selections[0] unless score #2_1 switch.competitive.tally = #shown_1 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:1,unit:2}
execute if data storage switch:main selections[1] unless score #2_2 switch.competitive.tally = #shown_2 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:2,unit:2}
execute if data storage switch:main selections[2] unless score #2_3 switch.competitive.tally = #shown_3 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:3,unit:2}
execute if data storage switch:main selections[3] unless score #2_4 switch.competitive.tally = #shown_4 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:4,unit:2}
execute if data storage switch:main selections[4] unless score #2_5 switch.competitive.tally = #shown_5 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:5,unit:2}
execute if data storage switch:main selections[5] unless score #2_6 switch.competitive.tally = #shown_6 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:6,unit:2}
execute if data storage switch:main selections[6] unless score #2_7 switch.competitive.tally = #shown_7 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:7,unit:2}
execute if data storage switch:main selections[7] unless score #2_8 switch.competitive.tally = #shown_8 switch.competitive run function switch:competitive/reveal/flight/count {stage:2,slot:8,unit:2}
execute if score #waves switch.competitive matches 0 run return run function switch:competitive/reveal/next

scoreboard players operation #load switch.competitive = #waves switch.competitive
scoreboard players add #load switch.competitive 35
scoreboard players operation #load switch.competitive /= #longest switch.competitive
execute if score #load switch.competitive matches 0 run scoreboard players set #load switch.competitive 1
scoreboard players operation #waves switch.competitive /= #load switch.competitive
scoreboard players set #unit switch.competitive 2
execute if score #load switch.competitive matches 2.. run scoreboard players operation #unit switch.competitive *= #load switch.competitive

# 4 ticks between two launches, 2 for a crowd
scoreboard players set #pace switch.competitive 4
execute if score #waves switch.competitive matches 9.. run scoreboard players set #pace switch.competitive 2
execute if score #waves switch.competitive matches 19.. run scoreboard players set #pace switch.competitive 1
scoreboard players set #until_wave switch.competitive 1
scoreboard players set #launching switch.competitive 1
scoreboard players set #landed switch.competitive 0
scoreboard players set #settle switch.competitive 20
tag @a remove switch.reveal.flown
execute as @a[tag=!detached] run function switch:competitive/reveal/label_2
execute as @a[tag=!detached,scores={switch.competitive.cursed=1..,switch.trigger.game_vote=..-1}] run function switch:competitive/reveal/tell_victim

