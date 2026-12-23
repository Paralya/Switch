
#> switch:competitive/stalls/look
#
# @executed	positioned 21.500 102.000 -2007.970
#
# @within	switch:competitive/stalls/add_hitbox {run:"function switch:competitive/stalls/look {trigger:$(trigger)}",executor:"source"}
#
# @args		trigger (unknown)
#

$scoreboard players set @s switch.competitive.looked_at $(trigger)
playsound minecraft:block.amethyst_cluster.step ambient @s ~ ~ ~ 0.3 1.7
scoreboard players set @s switch.competitive.note 0
function switch:competitive/stalls/line/main

