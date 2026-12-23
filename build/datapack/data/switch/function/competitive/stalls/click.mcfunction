
#> switch:competitive/stalls/click
#
# @executed	positioned 21.500 102.000 -2007.970
#
# @within	switch:competitive/stalls/add_hitbox {run:"function switch:competitive/stalls/click {trigger:$(trigger)}",executor:"source"}
#
# @args		trigger (unknown)
#

execute if score @s switch.competitive.hold matches 1.. run return run scoreboard players set @s switch.competitive.hold 6
scoreboard players set @s switch.competitive.hold 6

# The prices were seen while looking, unless the click comes first
$execute unless score @s switch.competitive.looked_at matches $(trigger) run function switch:competitive/shop/prices/see
data remove storage switch:competitive temp.notice
scoreboard players set @s switch.competitive.at_stall 1
$scoreboard players set @s switch.trigger.competitive $(trigger)
function switch:competitive/trigger

