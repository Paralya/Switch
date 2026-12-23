
#> switch:custom_blocks/radioactive_waste_barrel/replace_item
#
# @executed	as @e[type=item,tag=switch.drop,distance=..16]
#
# @within	switch:custom_blocks/radioactive_waste_barrel/destroy [ as @e[type=item,tag=switch.drop,distance=..16] ]
#

# The item destroy found or summoned for this block
tag @s remove switch.drop

# Replace the item with the custom one
data modify entity @s Item.id set from storage switch:items all.radioactive_waste_barrel.id
data modify entity @s Item.components set from storage switch:items all.radioactive_waste_barrel.components

