
#> switch:modes/glassrunner/tick_player
#
# @executed	as @a[tag=!detached] & at @s
#
# @within	switch:modes/glassrunner/tick [ as @a[tag=!detached] & at @s ]
#

execute if score @s switch.glassrunner.use_snowball matches 1.. run function switch:modes/glassrunner/snowball/use

execute if predicate switch:holding_destroying_crossbow run item modify entity @s weapon.mainhand switch:charged
execute if predicate switch:holding_destroying_crossbow run effect give @s slowness 1 3 true

execute unless items entity @s inventory.4 * run function switch:modes/glassrunner/shop/turtle
execute unless items entity @s inventory.10 * run function switch:modes/glassrunner/shop/snowball
execute unless items entity @s inventory.12 * run function switch:modes/glassrunner/shop/arrow
execute unless items entity @s inventory.14 * run function switch:modes/glassrunner/shop/igloo
execute unless items entity @s inventory.16 * run function switch:modes/glassrunner/shop/apocalypse
execute unless items entity @s inventory.22 * run function switch:modes/glassrunner/shop/elytra

execute if score @s switch.glassrunner.apocalypse matches 1.. run function switch:modes/glassrunner/shop/apocalypse_player

item replace entity @s[scores={switch.glassrunner.turtle_helmet=1..}] armor.head with turtle_helmet[enchantments={binding_curse:1,vanishing_curse:1},tooltip_display={"hidden_components":["minecraft:enchantments"]},attribute_modifiers=[{type:"knockback_resistance",id:"switch.knockback_resistance",amount:1,operation:"add_value"}]]
item replace entity @s[scores={switch.glassrunner.turtle_helmet=..1}] armor.head with air

scoreboard players remove @s[scores={switch.glassrunner.turtle_helmet=1..}] switch.glassrunner.turtle_helmet 1

execute if entity @s[team=switch.glassrunner.blue,predicate=switch:glassrunner/in_elytra,nbt={OnGround:true}] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},enchantments={binding_curse:1,vanishing_curse:1},tooltip_display={"hidden_components":["minecraft:enchantments"]},dyed_color=255]
execute if entity @s[team=switch.glassrunner.red,predicate=switch:glassrunner/in_elytra,nbt={OnGround:true}] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},enchantments={binding_curse:1,vanishing_curse:1},tooltip_display={"hidden_components":["minecraft:enchantments"]},dyed_color=16711680]

execute if score @s switch.glassrunner.elytra matches 2 run item replace entity @s armor.chest with elytra[unbreakable={}]
scoreboard players remove @s[scores={switch.glassrunner.elytra=1..}] switch.glassrunner.elytra 1

execute if entity @s[y=0,dy=70,gamemode=adventure] run kill @s

