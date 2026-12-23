
#> switch:competitive/objects/outcomes
#
# @within	switch:competitive/points/capture
#

scoreboard players set @a[tag=switch.competitive.player] switch.competitive.outcome 0
scoreboard players operation #half_place switch.competitive = #players switch.competitive
scoreboard players add #half_place switch.competitive 1
scoreboard players operation #half_place switch.competitive /= #2 switch.data
execute as @a[tag=switch.competitive.player,scores={switch.competitive.rank=1..}] if score @s switch.competitive.rank <= #half_place switch.competitive run scoreboard players set @s switch.competitive.outcome 1
scoreboard players set @a[tag=switch.competitive.player,scores={switch.competitive.rank=1}] switch.competitive.outcome 2

# Without a ranking, only a winner has more than the losing side
scoreboard players set @a[tag=switch.competitive.player,scores={switch.competitive.rank=0,switch.competitive.earned=3..}] switch.competitive.outcome 2

scoreboard players set #hex_result_1 switch.competitive 0
scoreboard players set #hex_result_2 switch.competitive 0
scoreboard players set #hex_result_3 switch.competitive 0
scoreboard players set #hex_result_4 switch.competitive 0
scoreboard players set #hex_result_5 switch.competitive 0
scoreboard players set #hex_result_6 switch.competitive 0
scoreboard players set #hex_result_7 switch.competitive 0
scoreboard players set #hex_result_8 switch.competitive 0
scoreboard players set #hex_result_9 switch.competitive 0
scoreboard players set #hex_result_10 switch.competitive 0
scoreboard players set #hex_result_11 switch.competitive 0
scoreboard players set #hex_result_12 switch.competitive 0
scoreboard players set #hex_result_13 switch.competitive 0
scoreboard players set #hex_result_14 switch.competitive 0
scoreboard players set #hex_result_15 switch.competitive 0
scoreboard players set #hex_result_16 switch.competitive 0
scoreboard players set #hex_result_17 switch.competitive 0
scoreboard players set #hex_result_18 switch.competitive 0
scoreboard players set #hex_result_19 switch.competitive 0
scoreboard players set #hex_result_20 switch.competitive 0
scoreboard players set #hex_result_21 switch.competitive 0
scoreboard players set #hex_result_22 switch.competitive 0
scoreboard players set #hex_result_23 switch.competitive 0
scoreboard players set #hex_result_24 switch.competitive 0
scoreboard players set #bless_result_1 switch.competitive 0
scoreboard players set #bless_result_2 switch.competitive 0
scoreboard players set #bless_result_3 switch.competitive 0
scoreboard players set #bless_result_4 switch.competitive 0
scoreboard players set #bless_result_5 switch.competitive 0
scoreboard players set #bless_result_6 switch.competitive 0
scoreboard players set #bless_result_7 switch.competitive 0
scoreboard players set #bless_result_8 switch.competitive 0
scoreboard players set #bless_result_9 switch.competitive 0
scoreboard players set #bless_result_10 switch.competitive 0
scoreboard players set #bless_result_11 switch.competitive 0
scoreboard players set #bless_result_12 switch.competitive 0
scoreboard players set #bless_result_13 switch.competitive 0
scoreboard players set #bless_result_14 switch.competitive 0
scoreboard players set #bless_result_15 switch.competitive 0
scoreboard players set #bless_result_16 switch.competitive 0
scoreboard players set #bless_result_17 switch.competitive 0
scoreboard players set #bless_result_18 switch.competitive 0
scoreboard players set #bless_result_19 switch.competitive 0
scoreboard players set #bless_result_20 switch.competitive 0
scoreboard players set #bless_result_21 switch.competitive 0
scoreboard players set #bless_result_22 switch.competitive 0
scoreboard players set #bless_result_23 switch.competitive 0
scoreboard players set #bless_result_24 switch.competitive 0
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=1}] run function switch:competitive/objects/group_outcome {group:1}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=2}] run function switch:competitive/objects/group_outcome {group:2}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=3}] run function switch:competitive/objects/group_outcome {group:3}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=4}] run function switch:competitive/objects/group_outcome {group:4}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=5}] run function switch:competitive/objects/group_outcome {group:5}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=6}] run function switch:competitive/objects/group_outcome {group:6}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=7}] run function switch:competitive/objects/group_outcome {group:7}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=8}] run function switch:competitive/objects/group_outcome {group:8}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=9}] run function switch:competitive/objects/group_outcome {group:9}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=10}] run function switch:competitive/objects/group_outcome {group:10}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=11}] run function switch:competitive/objects/group_outcome {group:11}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=12}] run function switch:competitive/objects/group_outcome {group:12}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=13}] run function switch:competitive/objects/group_outcome {group:13}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=14}] run function switch:competitive/objects/group_outcome {group:14}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=15}] run function switch:competitive/objects/group_outcome {group:15}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=16}] run function switch:competitive/objects/group_outcome {group:16}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=17}] run function switch:competitive/objects/group_outcome {group:17}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=18}] run function switch:competitive/objects/group_outcome {group:18}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=19}] run function switch:competitive/objects/group_outcome {group:19}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=20}] run function switch:competitive/objects/group_outcome {group:20}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=21}] run function switch:competitive/objects/group_outcome {group:21}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=22}] run function switch:competitive/objects/group_outcome {group:22}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=23}] run function switch:competitive/objects/group_outcome {group:23}
execute if entity @a[tag=switch.competitive.player,scores={switch.competitive.group=24}] run function switch:competitive/objects/group_outcome {group:24}

