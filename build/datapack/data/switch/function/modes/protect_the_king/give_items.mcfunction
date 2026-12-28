
#> switch:modes/protect_the_king/give_items
#
# @executed	as @a[tag=!detached] & at @s
#
# @within	switch:modes/protect_the_king/start [ as @a[tag=!detached] & at @s ]
#

function switch:player/layout/deactivate
# Starter kit
loot replace entity @s armor.chest loot switch:i/steel_chestplate
item replace entity @s armor.legs with chainmail_leggings[enchantments={protection:2}]
item replace entity @s armor.feet with chainmail_boots[enchantments={projectile_protection:5}]
loot replace entity @s hotbar.0 loot switch:i/steel_sword
item modify entity @s hotbar.0 {type:"minecraft:set_enchantments",enchantments:{"minecraft:knockback":1}}
item replace entity @s hotbar.1 with bow
item replace entity @s hotbar.3 with stone_axe
item replace entity @s hotbar.6 with arrow 28
item replace entity @s hotbar.7 with water_bucket
item replace entity @s hotbar.8 with golden_apple 6
item replace entity @s hotbar.2 with oak_planks 64
item replace entity @s inventory.0 with oak_planks 36
item replace entity @s hotbar.4 with anvil
loot replace entity @s[team=!switch.temp.red,team=!switch.temp.blue,team=!switch.temp.green,team=!switch.temp.yellow] hotbar.0 loot switch:i/obsidian_sword
item modify entity @s[team=!switch.temp.red,team=!switch.temp.blue,team=!switch.temp.green,team=!switch.temp.yellow] hotbar.0 {type:"minecraft:set_enchantments",enchantments:{"minecraft:sharpness":1}}
effect give @s[team=!switch.temp.red,team=!switch.temp.blue,team=!switch.temp.green,team=!switch.temp.yellow] glowing infinite 255 true
attribute @s[team=!switch.temp.red,team=!switch.temp.blue,team=!switch.temp.green,team=!switch.temp.yellow] max_health base set 40.0

# Layout learned for this kit
scoreboard players set @s switch.layout.kit 16
execute if score @s switch.layout.853d1d63 matches 0.. run function switch:modes/protect_the_king/give_items/layout/apply
tag @s add switch.layout.active

# Helmet in the color of the team
item replace entity @s[team=switch.temp.red] armor.head with leather_helmet[dyed_color=16711680,unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.red_king] armor.head with diamond_helmet[item_model="switch:ruby_helmet",equippable={"slot":"head","asset_id":"switch:ruby"},unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.blue] armor.head with leather_helmet[dyed_color=255,unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.blue_king] armor.head with diamond_helmet[item_model="switch:sapphire_helmet",equippable={"slot":"head","asset_id":"switch:sapphire"},unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.green] armor.head with leather_helmet[dyed_color=65280,unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.green_king] armor.head with diamond_helmet[item_model="switch:emerald_helmet",equippable={"slot":"head","asset_id":"switch:emerald"},unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.yellow] armor.head with leather_helmet[dyed_color=16776960,unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]
item replace entity @s[team=switch.temp.yellow_king] armor.head with diamond_helmet[item_model="switch:topaz_helmet",equippable={"slot":"head","asset_id":"switch:topaz"},unbreakable={},enchantments={protection:2},attribute_modifiers=[{type:"armor",slot:"head",id:"switch.helmet.armor",amount:3,operation:"add_value"},{type:"armor_toughness",slot:"head",id:"switch.helmet.armor_toughness",amount:2,operation:"add_value"}]]

