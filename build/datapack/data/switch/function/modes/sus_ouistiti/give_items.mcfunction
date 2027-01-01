
#> switch:modes/sus_ouistiti/give_items
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/sus_ouistiti/start [ as @a[tag=!detached] ]
#

function switch:player/layout/deactivate
loot replace entity @s hotbar.0 loot switch:i/sapphire_sword
item modify entity @s hotbar.0 {type:"minecraft:set_enchantments",enchantments:{"minecraft:knockback":2}}
item replace entity @s hotbar.1 with firework_rocket 2
item replace entity @s hotbar.8 with bread 64
loot replace entity @s armor.chest loot switch:i/ultimate_elytra
loot replace entity @s armor.feet loot switch:i/ruby_boots
item modify entity @s armor.feet {type:"minecraft:set_enchantments",enchantments:{"minecraft:feather_falling":2,"minecraft:protection":2}}

# Layout learned for this kit
scoreboard players set @s switch.layout.kit 26
execute if score @s switch.layout.095fbfd3 matches 0.. run function switch:modes/sus_ouistiti/give_items/layout/apply
tag @s add switch.layout.active

