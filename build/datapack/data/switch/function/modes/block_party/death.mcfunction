
#> switch:modes/block_party/death
#
# @executed	as @a[tag=!detached,gamemode=!spectator,sort=random] & at @s
#
# @within	switch:modes/block_party/tick [ as @a[tag=!detached,gamemode=!spectator,sort=random] & at @s ]
#			string in switch:modes/block_party/tick
#			switch:modes/block_party/joined
#

function switch:modes/block_party/translations/death
execute if entity @s[gamemode=!spectator] run scoreboard players add @s switch.stats.deaths 1
execute if entity @s[gamemode=!spectator] run summon lightning_bolt ~ ~-5 ~
execute if entity @s[gamemode=!spectator] run tag @s add switch.temp
execute unless score #test_mode switch.data matches 1 if entity @s[gamemode=!spectator] on attacker if entity @s[type=ravager] run advancement grant @p[tag=switch.temp] only switch:visible/31
execute if entity @s[gamemode=!spectator] run tag @s remove switch.temp
execute unless score #test_mode switch.data matches 1 if entity @s[gamemode=!spectator] if score #block_party_round switch.data matches ..2 run advancement grant @s only switch:visible/35
execute if entity @s[gamemode=!spectator] run tag @s add switch.temp.eliminated

gamemode spectator @s
execute unless score #process_end switch.data matches 1.. run tp @s @r[tag=!detached,gamemode=!spectator]
effect clear @s
clear @s

# The wave that leaves a single player standing holds the runners up of the record
execute if entity @s[tag=switch.temp.eliminated] run function switch:modes/block_party/record_runner_up
tag @s remove switch.temp.eliminated

