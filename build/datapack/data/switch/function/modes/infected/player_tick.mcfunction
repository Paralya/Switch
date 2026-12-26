
#> switch:modes/infected/player_tick
#
# @executed	as @a[tag=!detached]
#
# @within	switch:modes/infected/tick [ as @a[tag=!detached] ]
#

# Give saturation not indefinitely
execute unless predicate switch:has_full_food run effect give @s saturation 1 0 true

# If zombie, make sure it has the zombie hands, and the armor
execute if entity @s[team=switch.temp.zombie] unless items entity @s weapon.mainhand * run loot replace entity @s weapon.mainhand loot switch:i/zombie_hands
execute if entity @s[team=switch.temp.zombie] unless items entity @s armor.chest * run loot replace entity @s armor.chest loot switch:i/zombie_chest
execute if entity @s[team=switch.temp.zombie] unless items entity @s armor.legs * run loot replace entity @s armor.legs loot switch:i/zombie_legs
execute if entity @s[team=switch.temp.zombie] unless items entity @s armor.feet * run loot replace entity @s armor.feet loot switch:i/zombie_feet

