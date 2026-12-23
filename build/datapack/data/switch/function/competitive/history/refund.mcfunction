
#> switch:competitive/history/refund
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/coup/start
#

data modify storage switch:competitive temp.left set value []
data modify storage switch:competitive temp.left append from storage switch:competitive pending[{refund:1b}]
data remove storage switch:competitive pending[{refund:1b}]
scoreboard players set #back_1 switch.competitive 0
scoreboard players set #back_2 switch.competitive 0
scoreboard players set #back_3 switch.competitive 0
scoreboard players set #back_4 switch.competitive 0
scoreboard players set #back_5 switch.competitive 0
scoreboard players set #back_6 switch.competitive 0
scoreboard players set #back_7 switch.competitive 0
scoreboard players set #back_8 switch.competitive 0
scoreboard players set #back_9 switch.competitive 0
scoreboard players set #back_10 switch.competitive 0
scoreboard players set #back_11 switch.competitive 0
scoreboard players set #back_12 switch.competitive 0
scoreboard players set #back_13 switch.competitive 0
scoreboard players set #back_14 switch.competitive 0
scoreboard players set #back_15 switch.competitive 0
scoreboard players set #back_16 switch.competitive 0
scoreboard players set #back_17 switch.competitive 0
scoreboard players set #back_18 switch.competitive 0
scoreboard players set #back_19 switch.competitive 0
scoreboard players set #back_20 switch.competitive 0
scoreboard players set #back_21 switch.competitive 0
scoreboard players set #back_22 switch.competitive 0
scoreboard players set #back_23 switch.competitive 0
scoreboard players set #back_24 switch.competitive 0
execute if data storage switch:competitive temp.left[0] run function switch:competitive/history/give_back with storage switch:competitive temp.left[0]
execute if score #back_1 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:1}
execute if score #back_2 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:2}
execute if score #back_3 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:3}
execute if score #back_4 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:4}
execute if score #back_5 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:5}
execute if score #back_6 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:6}
execute if score #back_7 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:7}
execute if score #back_8 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:8}
execute if score #back_9 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:9}
execute if score #back_10 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:10}
execute if score #back_11 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:11}
execute if score #back_12 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:12}
execute if score #back_13 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:13}
execute if score #back_14 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:14}
execute if score #back_15 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:15}
execute if score #back_16 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:16}
execute if score #back_17 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:17}
execute if score #back_18 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:18}
execute if score #back_19 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:19}
execute if score #back_20 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:20}
execute if score #back_21 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:21}
execute if score #back_22 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:22}
execute if score #back_23 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:23}
execute if score #back_24 switch.competitive matches 1 run function switch:competitive/history/tell_back {group:24}

