
#> switch:modes/infected/secrets/item_set_owner
#
# @executed	at @s
#
# @within	switch:modes/infected/secrets/ancienne_egypte/item_tick {item:"stick"}
#			switch:modes/infected/secrets/ancienne_egypte/item_tick {item:"redstone"}
#			switch:modes/infected/secrets/area_51/item_tick {item:"stick"}
#			switch:modes/infected/secrets/area_51/item_tick {item:"redstone"}
#			switch:modes/infected/secrets/area_51/item_tick {item:"glass_bottle"}
#			switch:modes/infected/secrets/lost_graveyard/item_tick {item:"stone_shovel"}
#			switch:modes/infected/secrets/lost_graveyard/item_tick {item:"iron_ingot"}
#			switch:modes/infected/secrets/old_japan_apocalypse/item_tick {item:"diamond_pickaxe"}
#			switch:modes/infected/secrets/old_japan_apocalypse/item_tick {item:"nether_star"}
#			switch:modes/infected/secrets/old_japan_apocalypse/item_tick {item:"glass"}
#
# @args		item (string)
#

data modify entity @s Owner set value [I;1,1,1,1]
$execute as @a[team=switch.temp.human] unless items entity @s container.* $(item) run tag @s add switch.missing_item
data modify entity @s Owner set from entity @p[tag=switch.missing_item] UUID
tag @a remove switch.missing_item

