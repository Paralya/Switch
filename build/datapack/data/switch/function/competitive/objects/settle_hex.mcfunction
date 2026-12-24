
#> switch:competitive/objects/settle_hex
#
# @within	switch:competitive/objects/settle_group {group:$(group)}
#
# @args		group (int)
#

$scoreboard players remove #group_$(group) switch.competitive.hexed 1
$execute if score #group_$(group) switch.competitive.outcome matches 2 run scoreboard players set #group_$(group) switch.competitive.hexed 0
$execute if score #group_$(group) switch.competitive.outcome matches 2 run return run scoreboard players set #hex_result_$(group) switch.competitive 2
$execute if score #group_$(group) switch.competitive.outcome matches 1 run return run scoreboard players set #hex_result_$(group) switch.competitive 3

# The board has no room below 0
$scoreboard players set #hex_result_$(group) switch.competitive 1
$scoreboard players operation #group_$(group) switch.competitive.lost += #group_$(group) switch.competitive.points
$scoreboard players remove #group_$(group) switch.competitive.points 2
$execute if score #group_$(group) switch.competitive.points matches ..-1 run scoreboard players set #group_$(group) switch.competitive.points 0
$scoreboard players operation #group_$(group) switch.competitive.lost -= #group_$(group) switch.competitive.points

