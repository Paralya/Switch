
#> switch:modes/fish_fight/teams_tp/teams
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:modes/fish_fight/start [ as @a[tag=!detached,sort=random] ]
#

# Répartition en équipes
function switch:modes/_common/next_role {deal:"equal",roles:2}
execute if score #next_role switch.data matches 1 run team join switch.temp.red @s
execute if score #next_role switch.data matches 2 run team join switch.temp.blue @s

