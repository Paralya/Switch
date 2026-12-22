
#> switch:community/world_tour/tiers
#
# @within	switch:community/reach
#			switch:community/load
#

execute if score #tier_world_tour switch.community matches 0 run data modify storage switch:community stars.world_tour set value {text:"★",color:"#AAAAAA",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 0 run scoreboard players set #next_world_tour switch.community 1
execute if score #tier_world_tour switch.community matches 0 run scoreboard players set #warn_world_tour switch.community 1
execute if score #tier_world_tour switch.community matches 0 run data modify storage switch:community goal.world_tour set value {text:" / 1",color:"gray"}
execute if score #tier_world_tour switch.community matches 0 run bossbar set switch:community/world_tour/fr max 1
execute if score #tier_world_tour switch.community matches 0 run bossbar set switch:community/world_tour/en max 1
execute if score #tier_world_tour switch.community matches 1 run data modify storage switch:community stars.world_tour set value {text:"★",color:"#CD7F32",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 1 run scoreboard players set #next_world_tour switch.community 3
execute if score #tier_world_tour switch.community matches 1 run scoreboard players set #warn_world_tour switch.community 3
execute if score #tier_world_tour switch.community matches 1 run data modify storage switch:community goal.world_tour set value {text:" / 3",color:"gray"}
execute if score #tier_world_tour switch.community matches 1 run bossbar set switch:community/world_tour/fr max 3
execute if score #tier_world_tour switch.community matches 1 run bossbar set switch:community/world_tour/en max 3
execute if score #tier_world_tour switch.community matches 2 run data modify storage switch:community stars.world_tour set value {text:"★",color:"#D8D8D8",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 2 run scoreboard players set #next_world_tour switch.community 5
execute if score #tier_world_tour switch.community matches 2 run scoreboard players set #warn_world_tour switch.community 5
execute if score #tier_world_tour switch.community matches 2 run data modify storage switch:community goal.world_tour set value {text:" / 5",color:"gray"}
execute if score #tier_world_tour switch.community matches 2 run bossbar set switch:community/world_tour/fr max 5
execute if score #tier_world_tour switch.community matches 2 run bossbar set switch:community/world_tour/en max 5
execute if score #tier_world_tour switch.community matches 3 run data modify storage switch:community stars.world_tour set value {text:"★",color:"#FFD700",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 3 run scoreboard players set #next_world_tour switch.community 10
execute if score #tier_world_tour switch.community matches 3 run scoreboard players set #warn_world_tour switch.community 10
execute if score #tier_world_tour switch.community matches 3 run data modify storage switch:community goal.world_tour set value {text:" / 10",color:"gray"}
execute if score #tier_world_tour switch.community matches 3 run bossbar set switch:community/world_tour/fr max 10
execute if score #tier_world_tour switch.community matches 3 run bossbar set switch:community/world_tour/en max 10
execute if score #tier_world_tour switch.community matches 4 run data modify storage switch:community stars.world_tour set value {text:"★",color:"#55FF55",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 4 run scoreboard players set #next_world_tour switch.community 25
execute if score #tier_world_tour switch.community matches 4 run scoreboard players set #warn_world_tour switch.community 24
execute if score #tier_world_tour switch.community matches 4 run data modify storage switch:community goal.world_tour set value {text:" / 25",color:"gray"}
execute if score #tier_world_tour switch.community matches 4 run bossbar set switch:community/world_tour/fr max 25
execute if score #tier_world_tour switch.community matches 4 run bossbar set switch:community/world_tour/en max 25
execute if score #tier_world_tour switch.community matches 5 run data modify storage switch:community stars.world_tour set value {text:"★",color:"#55FFFF",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 5 run scoreboard players set #next_world_tour switch.community 50
execute if score #tier_world_tour switch.community matches 5 run scoreboard players set #warn_world_tour switch.community 48
execute if score #tier_world_tour switch.community matches 5 run data modify storage switch:community goal.world_tour set value {text:" / 50",color:"gray"}
execute if score #tier_world_tour switch.community matches 5 run bossbar set switch:community/world_tour/fr max 50
execute if score #tier_world_tour switch.community matches 5 run bossbar set switch:community/world_tour/en max 50
execute if score #tier_world_tour switch.community matches 6.. run data modify storage switch:community stars.world_tour set value {text:"★",color:"#5577FF",extra:[{score:{name:"#tier_world_tour",objective:"switch.community"}}]}
execute if score #tier_world_tour switch.community matches 6.. run scoreboard players set #next_world_tour switch.community 2147483647
execute if score #tier_world_tour switch.community matches 6.. run scoreboard players set #warn_world_tour switch.community 2147483647
execute if score #tier_world_tour switch.community matches 6.. run data modify storage switch:community goal.world_tour set value {text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}

