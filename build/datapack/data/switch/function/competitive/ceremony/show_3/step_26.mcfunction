
#> switch:competitive/ceremony/show_3/step_26
#
# @within	switch:competitive/ceremony/show_3/tick
#

scoreboard players set #finale_climb switch.data 76
scoreboard players set #finale_left switch.data 76
scoreboard players set #finale_braked switch.data 64
scoreboard players set #finale_push switch.data 911
scoreboard players set #finale_speed switch.data 0
scoreboard players operation #finale_from switch.data = #finale_count switch.data
execute store result score #finale_gain switch.data run data get storage switch:competitive podium[2].points
scoreboard players operation #finale_gain switch.data -= #finale_from switch.data

scoreboard players add #finale_step switch.data 1

