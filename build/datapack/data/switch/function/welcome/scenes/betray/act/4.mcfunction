
#> switch:welcome/scenes/betray/act/4
#
# @executed	at @s
#
# @within	switch:welcome/scenes/betray/act
#

execute if score @s switch.data matches 486..486 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 498..498 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 555..557 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 561..567 run particle block{block_state:"minecraft:spruce_planks"} ~ ~0.1 ~ 0 1.5 0 1 0
execute if score @s switch.data matches 486..486 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 498..498 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 511..511 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 561..561 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 566..566 run playsound minecraft:block.wood.step ambient @a[distance=..16] ~ ~ ~ 0.3
execute if score @s switch.data matches 572..572 run data modify entity @s pose set value "crouching"
execute if score @s switch.data matches 575..575 run data modify entity @s pose set value "standing"
execute if score @s switch.data matches 505 run item replace entity @s weapon.mainhand with iron_spear[item_model="air"]
execute if score @s switch.data matches 505 run swing @s mainhand whack 72
execute if score @s switch.data matches 521 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_1"]
execute if score @s switch.data matches 522 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_2"]
execute if score @s switch.data matches 523 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_3"]
execute if score @s switch.data matches 524 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_4"]
execute if score @s switch.data matches 526 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_6"]
execute if score @s switch.data matches 527 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_7"]
execute if score @s switch.data matches 528 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_8"]
execute if score @s switch.data matches 529 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_9"]
execute if score @s switch.data matches 568 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_6"]
execute if score @s switch.data matches 569 run item replace entity @s armor.head with stone[item_model="switch:welcome/horns_3"]
execute if score @s switch.data matches 570 run item replace entity @s armor.head with air
execute if score @s switch.data matches 550 run item replace entity @s weapon.mainhand with diamond_sword[enchantments={sharpness:1}]
execute if score @s switch.data matches 550 run swing @s mainhand whack 30
execute if score @s switch.data matches 570 run item replace entity @s weapon.mainhand with apple

