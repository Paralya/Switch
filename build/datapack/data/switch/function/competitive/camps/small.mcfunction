
#> switch:competitive/camps/small
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#
# @args		roles (int)
#

$execute if score #dealt switch.competitive matches 0 run function switch:competitive/camps/deal_small {share:$(roles)}
execute if score @s switch.competitive.camp matches 1 run return run scoreboard players set #next_role switch.data 1
scoreboard players add #other_role switch.competitive 1
$execute unless score #other_role switch.competitive matches 2..$(roles) run scoreboard players set #other_role switch.competitive 2
scoreboard players operation #next_role switch.data = #other_role switch.competitive

