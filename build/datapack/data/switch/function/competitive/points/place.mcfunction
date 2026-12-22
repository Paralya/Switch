
#> switch:competitive/points/place
#
# @within	switch:competitive/points/rank_next
#

# #place_points of the place #rank among #players
execute if score #rank switch.competitive matches 1 run return run scoreboard players set #place_points switch.competitive 10
execute if score #rank switch.competitive matches 2 run return run scoreboard players set #place_points switch.competitive 8
execute if score #rank switch.competitive matches 3 run return run scoreboard players set #place_points switch.competitive 7
scoreboard players operation #others switch.competitive = #players switch.competitive
scoreboard players remove #others switch.competitive 3
scoreboard players operation #lost switch.competitive = #rank switch.competitive
scoreboard players remove #lost switch.competitive 4
scoreboard players operation #lost switch.competitive *= #6 switch.data
scoreboard players operation #lost switch.competitive /= #others switch.competitive
scoreboard players set #place_points switch.competitive 6
scoreboard players operation #place_points switch.competitive -= #lost switch.competitive

