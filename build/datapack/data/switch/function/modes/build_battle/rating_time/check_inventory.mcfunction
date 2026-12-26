
#> switch:modes/build_battle/rating_time/check_inventory
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/build_battle/rating_time/second [ as @a[tag=!detached] ]
#

execute store result score #count switch.data if items entity @s hotbar.* *
execute if score #count switch.data matches 6 unless items entity @s inventory.* * run return 0
function switch:modes/build_battle/rating_time/set_inventory

