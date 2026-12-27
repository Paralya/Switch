
#> switch:modes/fish_fight/give_items
#
# @executed	as @a[tag=!detached] & at @s
#
# @within	switch:modes/fish_fight/second [ as @a[tag=!detached] & at @s ]
#			switch:modes/fish_fight/teams_tp/tp_give
#

function switch:player/layout/deactivate
# Clear old items
clear @s white_concrete
clear @s red_concrete
clear @s blue_concrete
clear @s ender_pearl
clear @s shears 1

# Effects
effect give @s instant_health 4 5 true
item replace entity @s hotbar.8 with ender_pearl 6
execute unless items entity @s container.* tropical_fish unless items entity @s weapon.offhand tropical_fish run give @s tropical_fish[enchantments={"minecraft:knockback":2,"minecraft:sharpness":2},item_name={"text":"Fishy Fish","color":"#00E5FF"}] 42
function switch:modes/fish_fight/fish_look
execute if score #TEAM_FISH switch.data matches 0 run give @s white_concrete 6
execute if score #TEAM_FISH switch.data matches 1 run give @s[team=switch.temp.blue] blue_concrete 6 
execute if score #TEAM_FISH switch.data matches 1 run give @s[team=switch.temp.red] red_concrete 6 
give @s shears 1

# Layout learned for this kit
scoreboard players set @s switch.layout.kit 12
execute if score @s switch.layout.46ad8ddf matches 0.. run function switch:modes/fish_fight/give_items/layout/apply
tag @s add switch.layout.active

