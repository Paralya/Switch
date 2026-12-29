
#> switch:modes/spleef/trap_kill
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/spleef/death
#

scoreboard players operation #player_id switch.id = @s switch.temp.trapper
execute unless score #test_mode switch.data matches 1 as @a[tag=!detached,predicate=switch:has_same_id] run advancement grant @s only switch:visible/102

