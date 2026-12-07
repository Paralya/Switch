
#> switch:modes/murder_mystery/looks
#
# @executed	as @a[scores={switch.temp.role=2..3}]
#
# @within	switch:modes/murder_mystery/second [ as @a[scores={switch.temp.role=2..3}] ]
#			switch:modes/murder_mystery/tick_bow [ as @p[gamemode=!spectator,scores={switch.temp.role=1..2},distance=..1] ]
#			switch:modes/murder_mystery/tick_ingot
#

execute if score @s switch.murder_mystery.knife matches 1 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:iron_sword"}}
execute if score @s switch.murder_mystery.knife matches 2 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:diamond_sword"}}
execute if score @s switch.murder_mystery.knife matches 3 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:netherite_sword"}}
execute if score @s switch.murder_mystery.knife matches 4 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:emerald_sword"}}
execute if score @s switch.murder_mystery.knife matches 5 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:obsidian_sword"}}
execute if score @s switch.murder_mystery.knife matches 6 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:topaz_sword"}}
execute if score @s switch.murder_mystery.knife matches 7 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:ruby_sword"}}
execute if score @s switch.murder_mystery.knife matches 8 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:sapphire_sword"}}
execute if score @s switch.murder_mystery.knife matches 9 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:golden_sword"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:adamantium_sword"}}
execute if score @s switch.murder_mystery.bow matches 1 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:bow"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:stardust_bow"}}
execute if score @s switch.murder_mystery.bow matches 2 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:bow"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:awakened_stardust_bow"}}
execute if score @s switch.murder_mystery.bow matches 3 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:bow"}} {"type": "set_components", "components": {"minecraft:item_model": "switch:ultimate_bow"}}

