
#> switch:community/advancements/tiers
#
# @within	switch:community/reach
#			switch:community/load
#

execute if score #tier_advancements switch.community matches 0 run data modify storage switch:community stars.advancements set value {text:"★",color:"#AAAAAA",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 0 run scoreboard players set #next_advancements switch.community 50
execute if score #tier_advancements switch.community matches 0 run scoreboard players set #warn_advancements switch.community 48
execute if score #tier_advancements switch.community matches 0 run data modify storage switch:community goal.advancements set value {text:" / 50",color:"gray"}
execute if score #tier_advancements switch.community matches 0 run bossbar set switch:community/advancements/fr max 50
execute if score #tier_advancements switch.community matches 0 run bossbar set switch:community/advancements/en max 50
execute if score #tier_advancements switch.community matches 1 run data modify storage switch:community stars.advancements set value {text:"★",color:"#CD7F32",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 1 run scoreboard players set #next_advancements switch.community 100
execute if score #tier_advancements switch.community matches 1 run scoreboard players set #warn_advancements switch.community 95
execute if score #tier_advancements switch.community matches 1 run data modify storage switch:community goal.advancements set value {text:" / 100",color:"gray"}
execute if score #tier_advancements switch.community matches 1 run bossbar set switch:community/advancements/fr max 100
execute if score #tier_advancements switch.community matches 1 run bossbar set switch:community/advancements/en max 100
execute if score #tier_advancements switch.community matches 2 run data modify storage switch:community stars.advancements set value {text:"★",color:"#D8D8D8",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 2 run scoreboard players set #next_advancements switch.community 250
execute if score #tier_advancements switch.community matches 2 run scoreboard players set #warn_advancements switch.community 238
execute if score #tier_advancements switch.community matches 2 run data modify storage switch:community goal.advancements set value {text:" / 250",color:"gray"}
execute if score #tier_advancements switch.community matches 2 run bossbar set switch:community/advancements/fr max 250
execute if score #tier_advancements switch.community matches 2 run bossbar set switch:community/advancements/en max 250
execute if score #tier_advancements switch.community matches 3 run data modify storage switch:community stars.advancements set value {text:"★",color:"#FFD700",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 3 run scoreboard players set #next_advancements switch.community 500
execute if score #tier_advancements switch.community matches 3 run scoreboard players set #warn_advancements switch.community 475
execute if score #tier_advancements switch.community matches 3 run data modify storage switch:community goal.advancements set value {text:" / 500",color:"gray"}
execute if score #tier_advancements switch.community matches 3 run bossbar set switch:community/advancements/fr max 500
execute if score #tier_advancements switch.community matches 3 run bossbar set switch:community/advancements/en max 500
execute if score #tier_advancements switch.community matches 4 run data modify storage switch:community stars.advancements set value {text:"★",color:"#55FF55",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 4 run scoreboard players set #next_advancements switch.community 1000
execute if score #tier_advancements switch.community matches 4 run scoreboard players set #warn_advancements switch.community 950
execute if score #tier_advancements switch.community matches 4 run data modify storage switch:community goal.advancements set value {text:" / 1 000",color:"gray"}
execute if score #tier_advancements switch.community matches 4 run bossbar set switch:community/advancements/fr max 1000
execute if score #tier_advancements switch.community matches 4 run bossbar set switch:community/advancements/en max 1000
execute if score #tier_advancements switch.community matches 5 run data modify storage switch:community stars.advancements set value {text:"★",color:"#55FFFF",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 5 run scoreboard players set #next_advancements switch.community 2500
execute if score #tier_advancements switch.community matches 5 run scoreboard players set #warn_advancements switch.community 2375
execute if score #tier_advancements switch.community matches 5 run data modify storage switch:community goal.advancements set value {text:" / 2 500",color:"gray"}
execute if score #tier_advancements switch.community matches 5 run bossbar set switch:community/advancements/fr max 2500
execute if score #tier_advancements switch.community matches 5 run bossbar set switch:community/advancements/en max 2500
execute if score #tier_advancements switch.community matches 6 run data modify storage switch:community stars.advancements set value {text:"★",color:"#5577FF",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 6 run scoreboard players set #next_advancements switch.community 5000
execute if score #tier_advancements switch.community matches 6 run scoreboard players set #warn_advancements switch.community 4750
execute if score #tier_advancements switch.community matches 6 run data modify storage switch:community goal.advancements set value {text:" / 5 000",color:"gray"}
execute if score #tier_advancements switch.community matches 6 run bossbar set switch:community/advancements/fr max 5000
execute if score #tier_advancements switch.community matches 6 run bossbar set switch:community/advancements/en max 5000
execute if score #tier_advancements switch.community matches 7 run data modify storage switch:community stars.advancements set value {text:"★",color:"#C060FF",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 7 run scoreboard players set #next_advancements switch.community 10000
execute if score #tier_advancements switch.community matches 7 run scoreboard players set #warn_advancements switch.community 9500
execute if score #tier_advancements switch.community matches 7 run data modify storage switch:community goal.advancements set value {text:" / 10 000",color:"gray"}
execute if score #tier_advancements switch.community matches 7 run bossbar set switch:community/advancements/fr max 10000
execute if score #tier_advancements switch.community matches 7 run bossbar set switch:community/advancements/en max 10000
execute if score #tier_advancements switch.community matches 8.. run data modify storage switch:community stars.advancements set value {text:"★",color:"#FF5555",extra:[{score:{name:"#tier_advancements",objective:"switch.community"}}]}
execute if score #tier_advancements switch.community matches 8.. run scoreboard players set #next_advancements switch.community 2147483647
execute if score #tier_advancements switch.community matches 8.. run scoreboard players set #warn_advancements switch.community 2147483647
execute if score #tier_advancements switch.community matches 8.. run data modify storage switch:community goal.advancements set value {text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}

