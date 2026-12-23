
#> switch:competitive/vote/weigh
#
# @within	switch:engine/launch_game/main
#

execute as @a[tag=!detached,scores={switch.competitive.cursed=1..}] run function switch:competitive/vote/weigh_curse
scoreboard players set #best switch.competitive -2147483648

scoreboard players operation #0_1 switch.competitive.tally = #vote_game_1 switch.data
scoreboard players operation #1_1 switch.competitive.tally = #0_1 switch.competitive.tally
scoreboard players operation #1_1 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-1}] switch.competitive.extra
scoreboard players operation #2_1 switch.competitive.tally = #1_1 switch.competitive.tally
scoreboard players operation #2_1 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-1}] switch.competitive.cursed
scoreboard players operation #3_1 switch.competitive.tally = #2_1 switch.competitive.tally
execute if score #boost_1 switch.competitive matches 1.. run scoreboard players operation #3_1 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_1 switch.competitive.tally = #3_1 switch.competitive.tally
execute if score #halve_1 switch.competitive matches 1.. run scoreboard players operation #4_1 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_1 switch.competitive.tally = #4_1 switch.competitive.tally
execute if score #immunity_1 switch.competitive matches 1.. run scoreboard players remove #5_1 switch.competitive.tally 1000000
scoreboard players operation #vote_game_1 switch.data = #5_1 switch.competitive.tally
execute if data storage switch:main selections[0] run scoreboard players operation #best switch.competitive > #5_1 switch.competitive.tally
scoreboard players operation #0_2 switch.competitive.tally = #vote_game_2 switch.data
scoreboard players operation #1_2 switch.competitive.tally = #0_2 switch.competitive.tally
scoreboard players operation #1_2 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-2}] switch.competitive.extra
scoreboard players operation #2_2 switch.competitive.tally = #1_2 switch.competitive.tally
scoreboard players operation #2_2 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-2}] switch.competitive.cursed
scoreboard players operation #3_2 switch.competitive.tally = #2_2 switch.competitive.tally
execute if score #boost_2 switch.competitive matches 1.. run scoreboard players operation #3_2 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_2 switch.competitive.tally = #3_2 switch.competitive.tally
execute if score #halve_2 switch.competitive matches 1.. run scoreboard players operation #4_2 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_2 switch.competitive.tally = #4_2 switch.competitive.tally
execute if score #immunity_2 switch.competitive matches 1.. run scoreboard players remove #5_2 switch.competitive.tally 1000000
scoreboard players operation #vote_game_2 switch.data = #5_2 switch.competitive.tally
execute if data storage switch:main selections[1] run scoreboard players operation #best switch.competitive > #5_2 switch.competitive.tally
scoreboard players operation #0_3 switch.competitive.tally = #vote_game_3 switch.data
scoreboard players operation #1_3 switch.competitive.tally = #0_3 switch.competitive.tally
scoreboard players operation #1_3 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-3}] switch.competitive.extra
scoreboard players operation #2_3 switch.competitive.tally = #1_3 switch.competitive.tally
scoreboard players operation #2_3 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-3}] switch.competitive.cursed
scoreboard players operation #3_3 switch.competitive.tally = #2_3 switch.competitive.tally
execute if score #boost_3 switch.competitive matches 1.. run scoreboard players operation #3_3 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_3 switch.competitive.tally = #3_3 switch.competitive.tally
execute if score #halve_3 switch.competitive matches 1.. run scoreboard players operation #4_3 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_3 switch.competitive.tally = #4_3 switch.competitive.tally
execute if score #immunity_3 switch.competitive matches 1.. run scoreboard players remove #5_3 switch.competitive.tally 1000000
scoreboard players operation #vote_game_3 switch.data = #5_3 switch.competitive.tally
execute if data storage switch:main selections[2] run scoreboard players operation #best switch.competitive > #5_3 switch.competitive.tally
scoreboard players operation #0_4 switch.competitive.tally = #vote_game_4 switch.data
scoreboard players operation #1_4 switch.competitive.tally = #0_4 switch.competitive.tally
scoreboard players operation #1_4 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-4}] switch.competitive.extra
scoreboard players operation #2_4 switch.competitive.tally = #1_4 switch.competitive.tally
scoreboard players operation #2_4 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-4}] switch.competitive.cursed
scoreboard players operation #3_4 switch.competitive.tally = #2_4 switch.competitive.tally
execute if score #boost_4 switch.competitive matches 1.. run scoreboard players operation #3_4 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_4 switch.competitive.tally = #3_4 switch.competitive.tally
execute if score #halve_4 switch.competitive matches 1.. run scoreboard players operation #4_4 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_4 switch.competitive.tally = #4_4 switch.competitive.tally
execute if score #immunity_4 switch.competitive matches 1.. run scoreboard players remove #5_4 switch.competitive.tally 1000000
scoreboard players operation #vote_game_4 switch.data = #5_4 switch.competitive.tally
execute if data storage switch:main selections[3] run scoreboard players operation #best switch.competitive > #5_4 switch.competitive.tally
scoreboard players operation #0_5 switch.competitive.tally = #vote_game_5 switch.data
scoreboard players operation #1_5 switch.competitive.tally = #0_5 switch.competitive.tally
scoreboard players operation #1_5 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-5}] switch.competitive.extra
scoreboard players operation #2_5 switch.competitive.tally = #1_5 switch.competitive.tally
scoreboard players operation #2_5 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-5}] switch.competitive.cursed
scoreboard players operation #3_5 switch.competitive.tally = #2_5 switch.competitive.tally
execute if score #boost_5 switch.competitive matches 1.. run scoreboard players operation #3_5 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_5 switch.competitive.tally = #3_5 switch.competitive.tally
execute if score #halve_5 switch.competitive matches 1.. run scoreboard players operation #4_5 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_5 switch.competitive.tally = #4_5 switch.competitive.tally
execute if score #immunity_5 switch.competitive matches 1.. run scoreboard players remove #5_5 switch.competitive.tally 1000000
scoreboard players operation #vote_game_5 switch.data = #5_5 switch.competitive.tally
execute if data storage switch:main selections[4] run scoreboard players operation #best switch.competitive > #5_5 switch.competitive.tally
scoreboard players operation #0_6 switch.competitive.tally = #vote_game_6 switch.data
scoreboard players operation #1_6 switch.competitive.tally = #0_6 switch.competitive.tally
scoreboard players operation #1_6 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-6}] switch.competitive.extra
scoreboard players operation #2_6 switch.competitive.tally = #1_6 switch.competitive.tally
scoreboard players operation #2_6 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-6}] switch.competitive.cursed
scoreboard players operation #3_6 switch.competitive.tally = #2_6 switch.competitive.tally
execute if score #boost_6 switch.competitive matches 1.. run scoreboard players operation #3_6 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_6 switch.competitive.tally = #3_6 switch.competitive.tally
execute if score #halve_6 switch.competitive matches 1.. run scoreboard players operation #4_6 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_6 switch.competitive.tally = #4_6 switch.competitive.tally
execute if score #immunity_6 switch.competitive matches 1.. run scoreboard players remove #5_6 switch.competitive.tally 1000000
scoreboard players operation #vote_game_6 switch.data = #5_6 switch.competitive.tally
execute if data storage switch:main selections[5] run scoreboard players operation #best switch.competitive > #5_6 switch.competitive.tally
scoreboard players operation #0_7 switch.competitive.tally = #vote_game_7 switch.data
scoreboard players operation #1_7 switch.competitive.tally = #0_7 switch.competitive.tally
scoreboard players operation #1_7 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-7}] switch.competitive.extra
scoreboard players operation #2_7 switch.competitive.tally = #1_7 switch.competitive.tally
scoreboard players operation #2_7 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-7}] switch.competitive.cursed
scoreboard players operation #3_7 switch.competitive.tally = #2_7 switch.competitive.tally
execute if score #boost_7 switch.competitive matches 1.. run scoreboard players operation #3_7 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_7 switch.competitive.tally = #3_7 switch.competitive.tally
execute if score #halve_7 switch.competitive matches 1.. run scoreboard players operation #4_7 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_7 switch.competitive.tally = #4_7 switch.competitive.tally
execute if score #immunity_7 switch.competitive matches 1.. run scoreboard players remove #5_7 switch.competitive.tally 1000000
scoreboard players operation #vote_game_7 switch.data = #5_7 switch.competitive.tally
execute if data storage switch:main selections[6] run scoreboard players operation #best switch.competitive > #5_7 switch.competitive.tally
scoreboard players operation #0_8 switch.competitive.tally = #vote_game_8 switch.data
scoreboard players operation #1_8 switch.competitive.tally = #0_8 switch.competitive.tally
scoreboard players operation #1_8 switch.competitive.tally += @a[tag=!detached,scores={switch.trigger.game_vote=-8}] switch.competitive.extra
scoreboard players operation #2_8 switch.competitive.tally = #1_8 switch.competitive.tally
scoreboard players operation #2_8 switch.competitive.tally -= @a[tag=!detached,scores={switch.trigger.game_vote=-8}] switch.competitive.cursed
scoreboard players operation #3_8 switch.competitive.tally = #2_8 switch.competitive.tally
execute if score #boost_8 switch.competitive matches 1.. run scoreboard players operation #3_8 switch.competitive.tally *= #2 switch.data
scoreboard players operation #4_8 switch.competitive.tally = #3_8 switch.competitive.tally
execute if score #halve_8 switch.competitive matches 1.. run scoreboard players operation #4_8 switch.competitive.tally /= #2 switch.data
scoreboard players operation #5_8 switch.competitive.tally = #4_8 switch.competitive.tally
execute if score #immunity_8 switch.competitive matches 1.. run scoreboard players remove #5_8 switch.competitive.tally 1000000
scoreboard players operation #vote_game_8 switch.data = #5_8 switch.competitive.tally
execute if data storage switch:main selections[7] run scoreboard players operation #best switch.competitive > #5_8 switch.competitive.tally

# The engine takes no winner below 0, so when every game is there the best one goes up to 0
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[0] run scoreboard players operation #vote_game_1 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[1] run scoreboard players operation #vote_game_2 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[2] run scoreboard players operation #vote_game_3 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[3] run scoreboard players operation #vote_game_4 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[4] run scoreboard players operation #vote_game_5 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[5] run scoreboard players operation #vote_game_6 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[6] run scoreboard players operation #vote_game_7 switch.data -= #best switch.competitive
execute if score #best switch.competitive matches ..-1 if data storage switch:main selections[7] run scoreboard players operation #vote_game_8 switch.data -= #best switch.competitive

