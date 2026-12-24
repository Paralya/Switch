
#> switch:competitive/details/add_purchased
#
# @executed	as @e[type=text_display,tag=switch.details.number]
#
# @within	switch:competitive/details/part_2 [ as @e[type=text_display,tag=switch.details.number] ]
#

execute store result storage switch:competitive temp.group int 1 run scoreboard players get @s switch.competitive.group
function switch:competitive/details/read_purchased with storage switch:competitive temp
scoreboard players operation @s switch.competitive.key += #gain switch.competitive
execute if score #gain switch.competitive matches 1.. run return run data modify entity @s text set value ["", {"text": "", "bold": true, "extra": [{"text": "+", "color": "#FF9A3C", "extra": [{"score": {"name": "#gain", "objective": "switch.competitive"}}, "   "]}, {"score": {"name": "@s", "objective": "switch.competitive.key"}}, {"text": " pts"}]}, {"nbt": "temp.filler", "storage": "switch:competitive", "interpret": true}]
data modify entity @s text set value ["", {"text": "", "bold": true, "extra": [{"score": {"name": "@s", "objective": "switch.competitive.key"}}, {"text": " pts"}]}, {"nbt": "temp.filler", "storage": "switch:competitive", "interpret": true}]

