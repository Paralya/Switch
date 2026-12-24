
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
function switch:utils/read_profile
scoreboard players operation #player_id switch.id = @s switch.id
tag @s add switch.temp
execute summon marker run function switch:modes/beat_the_kings/roles/marker
tag @s remove switch.temp

