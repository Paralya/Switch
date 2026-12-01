
#> switch:player/practice/check_inventory
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/practice/tick
#

# If the toggle item left the inventory, the player clicked it (it is on the cursor) or dropped it out: toggle the practice mode
# (unless the practice items were never given, e.g. inventories saved before this feature existed: just give them)
scoreboard players set #has_toggle switch.data 0
execute store success score #has_toggle switch.data if items entity @s container.* *[custom_data~{"switch":{"practice_toggle":true}}]
execute if items entity @s player.cursor *[custom_data~{"switch":{"practice_toggle":true}}] run item replace entity @s player.cursor with air
execute if score #has_toggle switch.data matches 0 if entity @s[tag=switch.practice_given] run return run function switch:player/practice/toggle
execute if score #has_toggle switch.data matches 0 run return run function switch:player/practice/give_items

# If practice mode is enabled and an action item is missing, re-give the practice items
execute unless entity @s[tag=switch.practice] run return 1
execute store result score #practice_count switch.data if items entity @s container.* *[custom_data~{"switch":{"practice_action":true}}]
execute if items entity @s player.cursor *[custom_data~{"switch":{"practice_action":true}}] run scoreboard players add #practice_count switch.data 1
execute unless score #practice_count switch.data matches 3 run function switch:player/practice/give_items

