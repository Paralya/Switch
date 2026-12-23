
#> switch:competitive/stalls/look_away
#
# @executed	positioned 21.500 102.000 -2007.970
#
# @within	switch:competitive/stalls/add_hitbox {run:"function switch:competitive/stalls/look_away {trigger:$(trigger)}",executor:"source"}
#
# @args		trigger (unknown)
#

$execute if score @s switch.competitive.looked_at matches $(trigger) run scoreboard players set @s switch.competitive.looked_at 0

