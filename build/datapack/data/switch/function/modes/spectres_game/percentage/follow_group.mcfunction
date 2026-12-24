
#> switch:modes/spectres_game/percentage/follow_group
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/spectres_game/percentage/select_roles [ as @a[tag=!detached] ]
#

function switch:modes/_common/next_role {deal:"small",roles:3}
execute if score #next_role switch.data matches 1 run team join switch.temp.spectre @s

