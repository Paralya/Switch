
#> switch:competitive/points/award
#
# @executed	as @a[tag=switch.competitive.player]
#
# @within	switch:competitive/points/capture [ as @a[tag=switch.competitive.player] ]
#

scoreboard players operation #kills switch.competitive = @s switch.stats.kills
scoreboard players operation #kills switch.competitive -= @s switch.competitive.kills
scoreboard players operation #kills switch.competitive < #5 switch.data
scoreboard players operation @s switch.competitive.kills = #kills switch.competitive
scoreboard players operation @s switch.competitive.earned += #kills switch.competitive

scoreboard players operation #group switch.competitive = @s switch.competitive.group
function switch:competitive/group/count
scoreboard players operation #full switch.competitive = #members switch.competitive
scoreboard players operation #full switch.competitive > #size switch.competitive

# Rounded to the nearest: earned * factor * full / (100 * members)
scoreboard players operation #factor switch.competitive = #multiplier switch.competitive
function switch:competitive/objects/multiply with storage switch:competitive temp
scoreboard players operation #divisor switch.competitive = #members switch.competitive
scoreboard players operation #divisor switch.competitive *= #100 switch.data
scoreboard players operation #half switch.competitive = #divisor switch.competitive
scoreboard players operation #half switch.competitive /= #2 switch.data
scoreboard players operation @s switch.competitive.earned *= #factor switch.competitive
scoreboard players operation @s switch.competitive.earned *= #full switch.competitive
scoreboard players operation @s switch.competitive.earned += #half switch.competitive
scoreboard players operation @s switch.competitive.earned /= #divisor switch.competitive

scoreboard players operation @s switch.competitive.points += @s switch.competitive.earned
function switch:competitive/points/add_to_group with storage switch:competitive temp

