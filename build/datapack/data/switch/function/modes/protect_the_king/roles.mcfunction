
#> switch:modes/protect_the_king/roles
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/protect_the_king/start [ as @a[tag=!detached,sort=random] & at @s ]
#

# Role selection: the first player of a camp is its king
function switch:modes/_common/next_role {deal:"equal",roles:2}
execute if score #next_role switch.data matches 1 run team join switch.temp.red @s
execute if score #next_role switch.data matches 2 run team join switch.temp.blue @s
execute if score #next_role switch.data matches 1 unless entity @a[team=switch.temp.red_king] run team join switch.temp.red_king @s
execute if score #next_role switch.data matches 2 unless entity @a[team=switch.temp.blue_king] run team join switch.temp.blue_king @s

