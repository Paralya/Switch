
#> switch:modes/beat_the_kings/roles/main
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/beat_the_kings/start [ as @a[tag=!detached,sort=random] & at @s ]
#

# Role selection (1/5 kings)
function switch:modes/_common/next_role {deal:"small",roles:5}
execute if score #next_role switch.data matches 1 run team join switch.temp.king @s
execute if score #next_role switch.data matches 2.. run team join switch.temp.civil @s

# Linked marker for offline players
setblock 0 3 0 yellow_shulker_box
loot insert 0 3 0 loot switch:get_username
scoreboard players operation #player_id switch.id = @s switch.id
tag @s add switch.temp
execute summon marker run function switch:modes/beat_the_kings/roles/marker
tag @s remove switch.temp
setblock 0 3 0 air

