
#> switch:competitive/config/show_maps
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/game_maps
#			switch:competitive/config/toggle_map
#

execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #value switch.competitive
function switch:competitive/config/read_entry with storage switch:competitive temp
data modify storage switch:competitive temp.label set from storage switch:competitive temp.entry.display_name_fr.text
execute if score @s switch.lang matches 1 run data modify storage switch:competitive temp.label set from storage switch:competitive temp.entry.display_name_en.text

# Map k of the entry answers to #base + k, from 1, and #base itself puts them all back
scoreboard players operation #base switch.competitive = #value switch.competitive
scoreboard players operation #base switch.competitive *= #1000 switch.data
execute store result storage switch:competitive temp.reset int 1 run scoreboard players add #base switch.competitive 1000
function switch:competitive/dialog/game_maps/main

