
#> switch:modes/build_battle/preparation/prepare_plot
#
# @executed	as @e[type=marker,tag=...] & at @s
#
# @within	switch:modes/build_battle/second [ as @e[type=marker,tag=...] & at @s ]
#

execute positioned ~5 ~7 ~5 run fill ~ ~ ~ ~38 ~13 ~38 air
execute positioned ~5 ~7 ~5 run fill ~ ~14 ~ ~38 ~27 ~38 air
setblock ~3 ~7 ~3 grass_block
function switch:modes/build_battle/building_time/change_ground
tag @s add switch.plot_ready

# Out of the ground, for a player who was falling while the plot loaded
scoreboard players operation #player_id switch.temp.id = @s switch.temp.id
execute if score #build_battle_state switch.data matches 1 run tp @a[tag=!detached,predicate=switch:has_same_temp_id] ~24 ~18.69 ~24

