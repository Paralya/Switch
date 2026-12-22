
#> switch:competitive/config/toggle_map
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 1000
scoreboard players operation #item switch.competitive = #value switch.competitive
scoreboard players operation #item switch.competitive %= #1000 switch.data
scoreboard players operation #value switch.competitive /= #1000 switch.data

execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #value switch.competitive
function switch:competitive/config/read_entry with storage switch:competitive temp
execute if score #item switch.competitive matches 0 run function switch:competitive/config/reset_pool with storage switch:competitive temp.entry.maps[0]
execute store result storage switch:competitive temp.rank int 1 run scoreboard players remove #item switch.competitive 1
execute if score #item switch.competitive matches 0.. run function switch:competitive/config/read_map with storage switch:competitive temp
execute if score #item switch.competitive matches 0.. run function switch:competitive/config/toggle_pool with storage switch:competitive temp.map
function switch:competitive/config/show_maps

