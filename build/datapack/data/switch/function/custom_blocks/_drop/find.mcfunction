
#> switch:custom_blocks/_drop/find
#
# @executed	as @e[type=item_display,tag=...,predicate=!switch:check_vanilla_blocks] & at @s
#
# @within	switch:custom_blocks/adamantium_block/destroy {host:"minecraft:netherite_block"}
#			switch:custom_blocks/sapphire_block/destroy {host:"minecraft:diamond_block"}
#			switch:custom_blocks/ruby_block/destroy {host:"minecraft:diamond_block"}
#			switch:custom_blocks/topaz_block/destroy {host:"minecraft:diamond_block"}
#			switch:custom_blocks/steel_block/destroy {host:"minecraft:iron_block"}
#			switch:custom_blocks/raw_steel_block/destroy {host:"minecraft:raw_iron_block"}
#			switch:custom_blocks/stardust_block/destroy {host:"minecraft:diamond_block"}
#			switch:custom_blocks/awakened_stardust_block/destroy {host:"minecraft:stone"}
#			switch:custom_blocks/legendarium_block/destroy {host:"minecraft:lime_concrete"}
#			switch:custom_blocks/solarium_block/destroy {host:"minecraft:orange_concrete"}
#			switch:custom_blocks/darkium_block/destroy {host:"minecraft:black_concrete"}
#			switch:custom_blocks/californium_block/destroy {host:"minecraft:iron_block"}
#			switch:custom_blocks/uranium_block/destroy {host:"minecraft:iron_block"}
#			switch:custom_blocks/radioactive_waste_barrel/destroy {host:"minecraft:emerald_block"}
#
# @args		host (string)
#

# The nearest item of the host, else the stack of an explosion since the last check, 2 ticks ago
$execute as @n[type=item,nbt={Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..1] run return run function switch:custom_blocks/_drop/take_one
$execute as @n[type=item,nbt={Age:0s,Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..16] run return run function switch:custom_blocks/_drop/take_one
$execute as @n[type=item,nbt={Age:1s,Item:{id:"$(host)"}},nbt=!{Item:{components:{"minecraft:custom_data":{}}}},distance=..16] run return run function switch:custom_blocks/_drop/take_one

