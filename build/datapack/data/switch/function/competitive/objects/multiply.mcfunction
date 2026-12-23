
#> switch:competitive/objects/multiply
#
# @executed	as @a[tag=switch.competitive.player]
#
# @within	switch:competitive/points/award with storage switch:competitive temp
#
# @args		group (unknown)
#

# #factor is the percents that a player of the group $(group) is paid at
$execute unless score #group_$(group) switch.competitive.blessed matches 1.. run return 0
scoreboard players operation #factor switch.competitive *= #150 switch.data
scoreboard players operation #factor switch.competitive /= #100 switch.data

