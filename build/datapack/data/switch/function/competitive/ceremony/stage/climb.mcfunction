
#> switch:competitive/ceremony/stage/climb
#
# @executed	in switch:competitive
#
# @within	switch:competitive/ceremony/stage/tick
#

scoreboard players remove #finale_left switch.data 1
execute if score #finale_left switch.data >= #finale_braked switch.data run scoreboard players operation #finale_speed switch.data += #finale_push switch.data
execute unless score #finale_left switch.data matches 12.. run scoreboard players operation #finale_speed switch.data -= #finale_push switch.data
execute store result storage switch:competitive finale.lift double 0.00001 run scoreboard players get #finale_speed switch.data
function switch:competitive/ceremony/stage/lift with storage switch:competitive finale

# The points of a column are those of its group once it stops: from + gain * ticks climbed / ticks of the climb
scoreboard players operation #finale_count switch.data = #finale_climb switch.data
scoreboard players operation #finale_count switch.data -= #finale_left switch.data
scoreboard players operation #finale_count switch.data *= #finale_gain switch.data
scoreboard players operation #finale_count switch.data /= #finale_climb switch.data
scoreboard players operation #finale_count switch.data += #finale_from switch.data
execute as @e[type=text_display,tag=switch.finale.count,tag=switch.finale.climbing] run data modify entity @s text set value {score:{name:"#finale_count",objective:"switch.data"},bold:true}
execute at @e[type=text_display,tag=switch.finale.count,tag=switch.finale.climbing] run particle snowflake ~ ~-0.5 ~-1.5 1.7 0.4 1.7 0.02 5 force

