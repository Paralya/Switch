
#> switch:competitive/camps/equal
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/_common/next_role {roles:$(roles)}
#
# @args		roles (int)
#

$execute if score #dealt switch.competitive matches 0 run function switch:competitive/camps/deal_equal {camps:$(roles)}
scoreboard players operation #next_role switch.data = @s switch.competitive.camp

