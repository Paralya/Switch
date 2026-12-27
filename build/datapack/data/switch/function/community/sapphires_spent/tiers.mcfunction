
#> switch:community/sapphires_spent/tiers
#
# @within	switch:community/reach
#			switch:community/load
#

execute if score #tier_sapphires_spent switch.community matches 0 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#AAAAAA",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 0 run scoreboard players set #next_sapphires_spent switch.community 500
execute if score #tier_sapphires_spent switch.community matches 0 run scoreboard players set #warn_sapphires_spent switch.community 475
execute if score #tier_sapphires_spent switch.community matches 0 run data modify storage switch:community goal.sapphires_spent set value {text:" / 500",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 0 run bossbar set switch:community/sapphires_spent/fr max 500
execute if score #tier_sapphires_spent switch.community matches 0 run bossbar set switch:community/sapphires_spent/en max 500
execute if score #tier_sapphires_spent switch.community matches 1 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#CD7F32",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 1 run scoreboard players set #next_sapphires_spent switch.community 1000
execute if score #tier_sapphires_spent switch.community matches 1 run scoreboard players set #warn_sapphires_spent switch.community 950
execute if score #tier_sapphires_spent switch.community matches 1 run data modify storage switch:community goal.sapphires_spent set value {text:" / 1 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 1 run bossbar set switch:community/sapphires_spent/fr max 1000
execute if score #tier_sapphires_spent switch.community matches 1 run bossbar set switch:community/sapphires_spent/en max 1000
execute if score #tier_sapphires_spent switch.community matches 2 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#D8D8D8",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 2 run scoreboard players set #next_sapphires_spent switch.community 2500
execute if score #tier_sapphires_spent switch.community matches 2 run scoreboard players set #warn_sapphires_spent switch.community 2375
execute if score #tier_sapphires_spent switch.community matches 2 run data modify storage switch:community goal.sapphires_spent set value {text:" / 2 500",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 2 run bossbar set switch:community/sapphires_spent/fr max 2500
execute if score #tier_sapphires_spent switch.community matches 2 run bossbar set switch:community/sapphires_spent/en max 2500
execute if score #tier_sapphires_spent switch.community matches 3 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#FFD700",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 3 run scoreboard players set #next_sapphires_spent switch.community 5000
execute if score #tier_sapphires_spent switch.community matches 3 run scoreboard players set #warn_sapphires_spent switch.community 4750
execute if score #tier_sapphires_spent switch.community matches 3 run data modify storage switch:community goal.sapphires_spent set value {text:" / 5 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 3 run bossbar set switch:community/sapphires_spent/fr max 5000
execute if score #tier_sapphires_spent switch.community matches 3 run bossbar set switch:community/sapphires_spent/en max 5000
execute if score #tier_sapphires_spent switch.community matches 4 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#55FF55",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 4 run scoreboard players set #next_sapphires_spent switch.community 10000
execute if score #tier_sapphires_spent switch.community matches 4 run scoreboard players set #warn_sapphires_spent switch.community 9500
execute if score #tier_sapphires_spent switch.community matches 4 run data modify storage switch:community goal.sapphires_spent set value {text:" / 10 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 4 run bossbar set switch:community/sapphires_spent/fr max 10000
execute if score #tier_sapphires_spent switch.community matches 4 run bossbar set switch:community/sapphires_spent/en max 10000
execute if score #tier_sapphires_spent switch.community matches 5 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#55FFFF",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 5 run scoreboard players set #next_sapphires_spent switch.community 25000
execute if score #tier_sapphires_spent switch.community matches 5 run scoreboard players set #warn_sapphires_spent switch.community 23750
execute if score #tier_sapphires_spent switch.community matches 5 run data modify storage switch:community goal.sapphires_spent set value {text:" / 25 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 5 run bossbar set switch:community/sapphires_spent/fr max 25000
execute if score #tier_sapphires_spent switch.community matches 5 run bossbar set switch:community/sapphires_spent/en max 25000
execute if score #tier_sapphires_spent switch.community matches 6 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#5577FF",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 6 run scoreboard players set #next_sapphires_spent switch.community 50000
execute if score #tier_sapphires_spent switch.community matches 6 run scoreboard players set #warn_sapphires_spent switch.community 47500
execute if score #tier_sapphires_spent switch.community matches 6 run data modify storage switch:community goal.sapphires_spent set value {text:" / 50 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 6 run bossbar set switch:community/sapphires_spent/fr max 50000
execute if score #tier_sapphires_spent switch.community matches 6 run bossbar set switch:community/sapphires_spent/en max 50000
execute if score #tier_sapphires_spent switch.community matches 7 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#C060FF",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 7 run scoreboard players set #next_sapphires_spent switch.community 100000
execute if score #tier_sapphires_spent switch.community matches 7 run scoreboard players set #warn_sapphires_spent switch.community 95000
execute if score #tier_sapphires_spent switch.community matches 7 run data modify storage switch:community goal.sapphires_spent set value {text:" / 100 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 7 run bossbar set switch:community/sapphires_spent/fr max 100000
execute if score #tier_sapphires_spent switch.community matches 7 run bossbar set switch:community/sapphires_spent/en max 100000
execute if score #tier_sapphires_spent switch.community matches 8 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#FF5555",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 8 run scoreboard players set #next_sapphires_spent switch.community 200000
execute if score #tier_sapphires_spent switch.community matches 8 run scoreboard players set #warn_sapphires_spent switch.community 190000
execute if score #tier_sapphires_spent switch.community matches 8 run data modify storage switch:community goal.sapphires_spent set value {text:" / 200 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 8 run bossbar set switch:community/sapphires_spent/fr max 200000
execute if score #tier_sapphires_spent switch.community matches 8 run bossbar set switch:community/sapphires_spent/en max 200000
execute if score #tier_sapphires_spent switch.community matches 9 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#FF9900",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 9 run scoreboard players set #next_sapphires_spent switch.community 300000
execute if score #tier_sapphires_spent switch.community matches 9 run scoreboard players set #warn_sapphires_spent switch.community 285000
execute if score #tier_sapphires_spent switch.community matches 9 run data modify storage switch:community goal.sapphires_spent set value {text:" / 300 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 9 run bossbar set switch:community/sapphires_spent/fr max 300000
execute if score #tier_sapphires_spent switch.community matches 9 run bossbar set switch:community/sapphires_spent/en max 300000
execute if score #tier_sapphires_spent switch.community matches 10 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#FF77CC",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 10 run scoreboard players set #next_sapphires_spent switch.community 400000
execute if score #tier_sapphires_spent switch.community matches 10 run scoreboard players set #warn_sapphires_spent switch.community 380000
execute if score #tier_sapphires_spent switch.community matches 10 run data modify storage switch:community goal.sapphires_spent set value {text:" / 400 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 10 run bossbar set switch:community/sapphires_spent/fr max 400000
execute if score #tier_sapphires_spent switch.community matches 10 run bossbar set switch:community/sapphires_spent/en max 400000
execute if score #tier_sapphires_spent switch.community matches 11 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#B8FF3D",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 11 run scoreboard players set #next_sapphires_spent switch.community 500000
execute if score #tier_sapphires_spent switch.community matches 11 run scoreboard players set #warn_sapphires_spent switch.community 475000
execute if score #tier_sapphires_spent switch.community matches 11 run data modify storage switch:community goal.sapphires_spent set value {text:" / 500 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 11 run bossbar set switch:community/sapphires_spent/fr max 500000
execute if score #tier_sapphires_spent switch.community matches 11 run bossbar set switch:community/sapphires_spent/en max 500000
execute if score #tier_sapphires_spent switch.community matches 12 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#33E6C0",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 12 run scoreboard players set #next_sapphires_spent switch.community 750000
execute if score #tier_sapphires_spent switch.community matches 12 run scoreboard players set #warn_sapphires_spent switch.community 712500
execute if score #tier_sapphires_spent switch.community matches 12 run data modify storage switch:community goal.sapphires_spent set value {text:" / 750 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 12 run bossbar set switch:community/sapphires_spent/fr max 750000
execute if score #tier_sapphires_spent switch.community matches 12 run bossbar set switch:community/sapphires_spent/en max 750000
execute if score #tier_sapphires_spent switch.community matches 13 run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#8FD3FF",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 13 run scoreboard players set #next_sapphires_spent switch.community 1000000
execute if score #tier_sapphires_spent switch.community matches 13 run scoreboard players set #warn_sapphires_spent switch.community 950000
execute if score #tier_sapphires_spent switch.community matches 13 run data modify storage switch:community goal.sapphires_spent set value {text:" / 1 000 000",color:"gray"}
execute if score #tier_sapphires_spent switch.community matches 13 run bossbar set switch:community/sapphires_spent/fr max 1000000
execute if score #tier_sapphires_spent switch.community matches 13 run bossbar set switch:community/sapphires_spent/en max 1000000
execute if score #tier_sapphires_spent switch.community matches 14.. run data modify storage switch:community stars.sapphires_spent set value {text:"★",color:"#FFFFFF",extra:[{score:{name:"#tier_sapphires_spent",objective:"switch.community"}}]}
execute if score #tier_sapphires_spent switch.community matches 14.. run scoreboard players set #next_sapphires_spent switch.community 2147483647
execute if score #tier_sapphires_spent switch.community matches 14.. run scoreboard players set #warn_sapphires_spent switch.community 2147483647
execute if score #tier_sapphires_spent switch.community matches 14.. run data modify storage switch:community goal.sapphires_spent set value {text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}

