
#> switch:competitive/reveal/flight/step
#
# @executed	as @e[type=item_display,tag=switch.reveal.thrown] & at @s
#
# @within	switch:competitive/reveal/flight/tick [ as @e[type=item_display,tag=switch.reveal.thrown] & at @s ]
#

scoreboard players add @s switch.competitive.orb_age 1
execute if score @s switch.competitive.orb_age matches 14.. run return run function switch:competitive/reveal/flight/land
execute store result storage switch:competitive temp.orb.age int 1 run scoreboard players get @s switch.competitive.orb_age
execute store result storage switch:competitive temp.orb.slot int 1 run scoreboard players get @s switch.competitive.orb_slot
execute store result storage switch:competitive temp.orb.lane int 1 run scoreboard players get @s switch.competitive.orb_lane
execute store result storage switch:competitive temp.orb.tip int 1 run scoreboard players get @s switch.competitive.orb_tip
execute if score @s switch.competitive.orb_slot matches 1 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_1 switch.competitive
execute if score @s switch.competitive.orb_slot matches 2 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_2 switch.competitive
execute if score @s switch.competitive.orb_slot matches 3 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_3 switch.competitive
execute if score @s switch.competitive.orb_slot matches 4 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_4 switch.competitive
execute if score @s switch.competitive.orb_slot matches 5 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_5 switch.competitive
execute if score @s switch.competitive.orb_slot matches 6 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_6 switch.competitive
execute if score @s switch.competitive.orb_slot matches 7 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_7 switch.competitive
execute if score @s switch.competitive.orb_slot matches 8 store result storage switch:competitive temp.orb.row int 1 run scoreboard players get #row_8 switch.competitive
execute if score #stage switch.competitive matches 0 run data modify storage switch:competitive temp.orb.spin set value 28
execute if score #stage switch.competitive matches 1 run data modify storage switch:competitive temp.orb.spin set value 28
execute if score #stage switch.competitive matches 2 run data modify storage switch:competitive temp.orb.spin set value 40
execute if score #stage switch.competitive matches 3 run data modify storage switch:competitive temp.orb.spin set value 0
execute if score #stage switch.competitive matches 4 run data modify storage switch:competitive temp.orb.spin set value 0
execute if score #stage switch.competitive matches 5 run data modify storage switch:competitive temp.orb.spin set value 0
function switch:competitive/reveal/flight/read with storage switch:competitive temp.orb
function switch:competitive/reveal/flight/place with storage switch:competitive temp.orb
execute if score #stage switch.competitive matches 0 at @s run particle dust{color:9422824,scale:0.8} ~ ~ ~ 0.05 0.05 0.05 0 2 force
execute if score #stage switch.competitive matches 1 at @s run particle dust{color:9236540,scale:0.8} ~ ~ ~ 0.05 0.05 0.05 0 2 force
execute if score #stage switch.competitive matches 2 at @s run particle dust{color:16731486,scale:0.8} ~ ~ ~ 0.05 0.05 0.05 0 2 force
execute if score #stage switch.competitive matches 3 at @s run particle dust{color:16751164,scale:0.8} ~ ~ ~ 0.05 0.05 0.05 0 2 force
execute if score #stage switch.competitive matches 4 at @s run particle dust{color:11889663,scale:0.8} ~ ~ ~ 0.05 0.05 0.05 0 2 force
execute if score #stage switch.competitive matches 5 at @s run particle dust{color:16049080,scale:0.8} ~ ~ ~ 0.05 0.05 0.05 0 2 force

