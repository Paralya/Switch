
#> switch:modes/rush_the_point/roles/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/rush_the_flag/joined
#			switch:modes/rush_the_point/joined
#			switch:modes/rush_the_point/start_common [ as @a[tag=!detached,sort=random] & at @s ]
#

tag @s add switch.temp

# Role selection
function switch:modes/_common/next_role {deal:"equal",roles:2}
execute if score #next_role switch.data matches 1 run team join switch.rush_the_point.red @s
execute if score #next_role switch.data matches 2 run team join switch.rush_the_point.blue @s

# Linked marker for offline players
setblock 0 8 0 yellow_shulker_box
loot insert 0 8 0 loot switch:get_username
summon marker 0 8 0 {Tags:["switch.temp.player","switch.new"]}
scoreboard players operation #player_id switch.id = @s switch.id
execute as @e[tag=switch.new] run function switch:modes/rush_the_point/roles/marker
setblock 0 8 0 air

tag @s remove switch.temp

function switch:modes/rush_the_point/teleport_to_spawn
execute at @s run playsound entity.player.levelup ambient @s

