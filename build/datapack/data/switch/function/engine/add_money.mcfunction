
#> switch:engine/add_money
#
# @executed	as @p[tag=switch.coupdetat]
#
# @within	switch:modes/_coupdetat/process_end [ as @p[tag=switch.coupdetat] ]
#			switch:modes/build_battle/add_money
#			switch:engine/add_win
#			switch:advancements/easy
#			switch:advancements/medium
#			switch:advancements/hard
#			switch:advancements/jumps/blue
#			switch:advancements/jumps/white
#			switch:advancements/jumps/red
#			switch:advancements/jumps/yellow
#			switch:advancements/jumps/green
#			switch:advancements/jumps/brown
#			switch:advancements/jumps/pink
#			switch:advancements/jumps/purple
#			switch:advancements/jumps/dripstone
#			switch:advancements/jumps/obsidian
#			switch:advancements/jumps/bricks
#			switch:advancements/jumps/duality
#			switch:advancements/jumps/graviglitch
#			switch:advancements/jumps/practice
#			switch:advancements/jumps/obsidian_practice
#			switch:advancements/community/50
#			switch:advancements/community/75
#			switch:advancements/community/100
#			switch:advancements/community/150
#			switch:advancements/community/200
#			switch:advancements/community/250
#			switch:advancements/community/350
#			switch:advancements/community/500
#			switch:advancements/community/750
#

# Money to add
scoreboard players set #add switch.money 10
execute if score #add_override switch.money matches 1.. run scoreboard players operation #add switch.money = #add_override switch.money
execute if score #add_override switch.money matches 1.. run scoreboard players reset #add_override switch.money

# Money bonus multiplier
scoreboard players operation #bonus switch.money = #add switch.money
scoreboard players operation #bonus switch.money *= @s switch.money_bonus
scoreboard players operation #bonus switch.money /= #100 switch.data
scoreboard players operation #add switch.money += #bonus switch.money

# Apply money
scoreboard players operation @s switch.money += #add switch.money

# Messages
execute store result score #random switch.data run random value 0..5
function switch:engine/translations/add_money

playsound entity.player.levelup ambient @s ^ ^ ^ .2

execute if score @s switch.money matches 400.. run advancement grant @s only switch:visible/3

