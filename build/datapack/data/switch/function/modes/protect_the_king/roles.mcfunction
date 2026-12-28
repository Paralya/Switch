
#> switch:modes/protect_the_king/roles
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/protect_the_king/start with storage switch:temp king_game [ as @a[tag=!detached,sort=random] & at @s ]
#
# @args		teams (int)
#

# Role selection: the first player of a camp is its king
$function switch:modes/_common/next_role {deal:"equal",roles:$(teams)}
execute if score #next_role switch.data matches 1 run team join switch.temp.red @s
execute if score #next_role switch.data matches 2 run team join switch.temp.blue @s
execute if score #next_role switch.data matches 3 run team join switch.temp.green @s
execute if score #next_role switch.data matches 4 run team join switch.temp.yellow @s
execute if score #next_role switch.data matches 1 unless entity @a[team=switch.temp.red_king] run team join switch.temp.red_king @s
execute if score #next_role switch.data matches 2 unless entity @a[team=switch.temp.blue_king] run team join switch.temp.blue_king @s
execute if score #next_role switch.data matches 3 unless entity @a[team=switch.temp.green_king] run team join switch.temp.green_king @s
execute if score #next_role switch.data matches 4 unless entity @a[team=switch.temp.yellow_king] run team join switch.temp.yellow_king @s

