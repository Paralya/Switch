
#> switch:community/count_jumper
#
# @executed	as the player & at current position
#
# @within	switch:advancements/jumps/blue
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
#

scoreboard players set #jumps switch.community 0
execute if entity @s[advancements={switch:visible/jump_green=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_white=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_blue=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_yellow=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_red=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_brown=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_purple=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_dripstone=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_bricks=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_pink=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_obsidian=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_duality=true}] run scoreboard players add #jumps switch.community 1
execute if entity @s[advancements={switch:visible/jump_graviglitch=true}] run scoreboard players add #jumps switch.community 1
execute if score #jumps switch.community matches 5 run scoreboard players add #jumpers switch.community 1

