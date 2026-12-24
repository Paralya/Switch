
#> switch:modes/glassrunner/start/team
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/glassrunner/start [ as @a[tag=!detached,sort=random] & at @s ]
#

function switch:modes/_common/next_role {deal:"equal",roles:2}
execute if score #next_role switch.data matches 1 run team join switch.glassrunner.red @s
execute if score #next_role switch.data matches 2 run team join switch.glassrunner.blue @s

function switch:modes/glassrunner/death/death

