
#> switch:modes/fireblast/got_power_up
#
# @executed	as @a[tag=!detached,gamemode=!spectator] & at @s
#
# @within	switch:modes/fireblast/tick [ as @a[tag=!detached,gamemode=!spectator] & at @s ]
#

# Sugar: Speed 2 for 20s
execute if items entity @s container.* sugar[custom_data~{switch:{power_up:true}}] run effect give @s speed 20 1
execute if items entity @s container.* sugar[custom_data~{switch:{power_up:true}}] run playsound minecraft:entity.generic.drink player @s ~ ~ ~ 0.8 1.2

# Blaze Powder: faster reload for 20s (reduce cooldown by half)
execute if items entity @s container.* blaze_powder[custom_data~{switch:{power_up:true}}] run scoreboard players set @s switch.temp.reload_boost 400
execute if items entity @s container.* blaze_powder[custom_data~{switch:{power_up:true}}] run playsound minecraft:entity.blaze.ambient player @s ~ ~ ~ 0.8 1.2

# Rabbit Foot: Jump Boost 4 for 20s
execute if items entity @s container.* rabbit_foot[custom_data~{switch:{power_up:true}}] run effect give @s jump_boost 20 3
execute if items entity @s container.* rabbit_foot[custom_data~{switch:{power_up:true}}] run playsound minecraft:entity.rabbit.ambient player @s ~ ~ ~ 0.8 1.2

# Tellraw messages
function switch:modes/fireblast/translations/got_power_up

# Advancement for the three power-ups in one game
execute if items entity @s container.* sugar[custom_data~{switch:{power_up:true}}] run scoreboard players set @s switch.temp.sugar 1
execute if items entity @s container.* blaze_powder[custom_data~{switch:{power_up:true}}] run scoreboard players set @s switch.temp.blaze_powder 1
execute if items entity @s container.* rabbit_foot[custom_data~{switch:{power_up:true}}] run scoreboard players set @s switch.temp.rabbit_foot 1
execute unless score #test_mode switch.data matches 1 run advancement grant @s[scores={switch.temp.sugar=1,switch.temp.blaze_powder=1,switch.temp.rabbit_foot=1}] only switch:visible/87

# Remove the power-up item from inventory after applying effects
clear @s *[custom_data~{switch:{power_up:true}}]

