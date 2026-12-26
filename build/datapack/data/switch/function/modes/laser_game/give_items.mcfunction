
#> switch:modes/laser_game/give_items
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/laser_game/tick [ as @a[tag=!detached] ]
#

## TO ADVANCEMENT

execute unless items entity @s hotbar.0 * run clear @s warped_fungus_on_a_stick
execute unless items entity @s armor.chest * run clear @s leather_chestplate
execute unless items entity @s armor.head * run clear @s leather_helmet

item replace entity @s[team=switch.laser_game.blue] hotbar.0 with warped_fungus_on_a_stick[item_model="switch:stardust_sniper",unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},item_name={"text":"Laser-Gun","italic":false},lore=[{"text":"[One bullet per second]","color":"#AEBBD0","italic":false}]]
item replace entity @s[team=switch.laser_game.red] hotbar.0 with warped_fungus_on_a_stick[item_model="switch:awakened_stardust_sniper",unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},item_name={"text":"Laser-Gun","italic":false},lore=[{"text":"[One bullet per second]","color":"#AEBBD0","italic":false}]]

execute if entity @s[team=switch.laser_game.blue,tag=!global.ignore] unless items entity @s armor.chest *[dyed_color=262399] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=262399]

execute if entity @s[team=switch.laser_game.blue,tag=!global.ignore] unless items entity @s armor.head *[dyed_color=262399] run item replace entity @s armor.head with leather_helmet[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=262399]

execute if entity @s[team=switch.laser_game.red,tag=!global.ignore] unless items entity @s armor.chest *[dyed_color=16711680] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=16711680]

execute if entity @s[team=switch.laser_game.red,tag=!global.ignore] unless items entity @s armor.head *[dyed_color=16711680] run item replace entity @s armor.head with leather_helmet[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=16711680]

execute if entity @s[team=switch.laser_game.blue,tag=global.ignore] unless items entity @s armor.chest *[dyed_color=65617] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=65617]

execute if entity @s[team=switch.laser_game.blue,tag=global.ignore] unless items entity @s armor.head *[dyed_color=65617] run item replace entity @s armor.head with leather_helmet[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=65617]

execute if entity @s[team=switch.laser_game.red,tag=global.ignore] unless items entity @s armor.chest *[dyed_color=4128768] run item replace entity @s armor.chest with leather_chestplate[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=4128768]

execute if entity @s[team=switch.laser_game.red,tag=global.ignore] unless items entity @s armor.head *[dyed_color=4128768] run item replace entity @s armor.head with leather_helmet[unbreakable={},tooltip_display={"hidden_components":["minecraft:unbreakable"]},dyed_color=4128768]

