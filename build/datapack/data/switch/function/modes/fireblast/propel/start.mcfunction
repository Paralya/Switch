
#> switch:modes/fireblast/propel/start
#
# @executed	as @e[type=armor_stand,tag=switch.fireball,predicate=!switch:has_vehicle] & at @s
#
# @within	switch:modes/fireblast/explode_tnt
#

scoreboard players operation #player_id switch.id = @s switch.id
execute as @a[tag=!detached,gamemode=!spectator,distance=..4,predicate=switch:has_same_id] store result score @s switch.temp.propelled_from run data get entity @s Pos[1] 10
scoreboard players set @a[tag=!detached,gamemode=!spectator,distance=..4,predicate=switch:has_same_id] switch.temp.propelled 20

