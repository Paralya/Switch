
#> switch:cosmetics/hats/wear
#
# @executed	as @a[gamemode=!spectator,scores={switch.lang=0..}]
#
# @within	switch:cosmetics/hats/second [ as @a[gamemode=!spectator,scores={switch.lang=0..}] ]
#			switch:cosmetics/hats/clear_inventory
#

execute unless score @s switch.cosmetics.hat matches 1.. if items entity @s armor.head * run return run item replace entity @s armor.head with air
execute if score @s switch.cosmetics.hat matches 1 run loot replace entity @s armor.head loot switch:i/horns
execute if score @s switch.cosmetics.hat matches 2 run loot replace entity @s armor.head loot switch:i/small_horns
execute if score @s switch.cosmetics.hat matches 3 run loot replace entity @s armor.head loot switch:i/sombrero
execute if score @s switch.cosmetics.hat matches 4 run loot replace entity @s armor.head loot switch:i/toque
execute if score @s switch.cosmetics.hat matches 5 run loot replace entity @s armor.head loot switch:i/visiere
execute if score @s switch.cosmetics.hat matches 6 run loot replace entity @s armor.head loot switch:i/mask_re2
execute if score @s switch.cosmetics.hat matches 7 run loot replace entity @s armor.head loot switch:i/abyssion_crown
execute if score @s switch.cosmetics.hat matches 8 run loot replace entity @s armor.head loot switch:i/rat
execute if score @s switch.cosmetics.hat matches 9 run loot replace entity @s armor.head loot switch:i/rat_chef

