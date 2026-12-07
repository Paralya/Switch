
#> switch:modes/fish_fight/fish_look
#
# @executed	as @a[tag=!detached] & at @s
#
# @within	switch:modes/fish_fight/give_items
#

execute unless score @s switch.fish_fight.fish matches 1.. run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:tropical_fish"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:tropical_fish"}}
execute if score @s switch.fish_fight.fish matches 1 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:tropical_fish"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:cod"}}
execute if score @s switch.fish_fight.fish matches 2 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:tropical_fish"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:salmon"}}
execute if score @s switch.fish_fight.fish matches 3 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:tropical_fish"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:cooked_cod"}}
execute if score @s switch.fish_fight.fish matches 4 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:tropical_fish"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:cooked_salmon"}}
execute if score @s switch.fish_fight.fish matches 5 run item modify entity @s {type:"filtered",slot_source:{type:"group",terms:[{type:"slot_range",slots:"container.*"},{type:"slot_range",slots:"weapon.offhand"}]},item_filter:{items:"minecraft:tropical_fish"}} {"type": "set_components", "components": {"minecraft:item_model": "minecraft:pufferfish"}}

