
#> switch:player/trigger/rating/average
#
# @within	switch:stats/create_stats_stuff {index:$(index)}
#			switch:player/trigger/rating/note {index:$(index)}
#
# @args		index (int)
#

$execute store result score #count switch.data run data get storage switch:ratings all[{index:$(index)}].players
execute if score #count switch.data matches 0 run return 0
$execute store result score #points switch.data run data get storage switch:ratings all[{index:$(index)}].points
scoreboard players operation #points switch.data *= #100 switch.data
scoreboard players operation #points switch.data /= #count switch.data
scoreboard players operation #digits switch.data = #points switch.data
scoreboard players operation #digits switch.data %= #100 switch.data
scoreboard players operation #points switch.data /= #100 switch.data
$execute store result storage switch:ratings all[{index:$(index)}].int int 1 run scoreboard players get #points switch.data
$execute store result storage switch:ratings all[{index:$(index)}].digits int 1 run scoreboard players get #digits switch.data

