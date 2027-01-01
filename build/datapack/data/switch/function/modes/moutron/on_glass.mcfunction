
#> switch:modes/moutron/on_glass
#
# @executed	at @s & positioned ~ ~-0.1 ~
#
# @within	switch:modes/moutron/tick [ at @s & positioned ~ ~-0.1 ~ ]
#

# The glass of the map holds no trail marker, as a marker is only summoned inside a sheep
scoreboard players operation #player_id switch.id = @s switch.id
execute align xyz if entity @e[type=marker,tag=switch.moutron_marker,scores={switch.id=0..},predicate=!switch:has_same_id,dx=0,dy=0,dz=0] run advancement grant @s only switch:visible/106

