
#> switch:community/kills/tiers
#
# @within	switch:community/reach
#			switch:community/load
#

execute if score #tier_kills switch.community matches 0 run data modify storage switch:community stars.kills set value {text:"★",color:"#AAAAAA",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 0 run scoreboard players set #next_kills switch.community 250
execute if score #tier_kills switch.community matches 0 run scoreboard players set #warn_kills switch.community 238
execute if score #tier_kills switch.community matches 0 run data modify storage switch:community goal.kills set value {text:" / 250",color:"gray"}
execute if score #tier_kills switch.community matches 0 run bossbar set switch:community/kills/fr max 250
execute if score #tier_kills switch.community matches 0 run bossbar set switch:community/kills/en max 250
execute if score #tier_kills switch.community matches 1 run data modify storage switch:community stars.kills set value {text:"★",color:"#CD7F32",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 1 run scoreboard players set #next_kills switch.community 500
execute if score #tier_kills switch.community matches 1 run scoreboard players set #warn_kills switch.community 475
execute if score #tier_kills switch.community matches 1 run data modify storage switch:community goal.kills set value {text:" / 500",color:"gray"}
execute if score #tier_kills switch.community matches 1 run bossbar set switch:community/kills/fr max 500
execute if score #tier_kills switch.community matches 1 run bossbar set switch:community/kills/en max 500
execute if score #tier_kills switch.community matches 2 run data modify storage switch:community stars.kills set value {text:"★",color:"#D8D8D8",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 2 run scoreboard players set #next_kills switch.community 1000
execute if score #tier_kills switch.community matches 2 run scoreboard players set #warn_kills switch.community 950
execute if score #tier_kills switch.community matches 2 run data modify storage switch:community goal.kills set value {text:" / 1 000",color:"gray"}
execute if score #tier_kills switch.community matches 2 run bossbar set switch:community/kills/fr max 1000
execute if score #tier_kills switch.community matches 2 run bossbar set switch:community/kills/en max 1000
execute if score #tier_kills switch.community matches 3 run data modify storage switch:community stars.kills set value {text:"★",color:"#FFD700",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 3 run scoreboard players set #next_kills switch.community 2500
execute if score #tier_kills switch.community matches 3 run scoreboard players set #warn_kills switch.community 2375
execute if score #tier_kills switch.community matches 3 run data modify storage switch:community goal.kills set value {text:" / 2 500",color:"gray"}
execute if score #tier_kills switch.community matches 3 run bossbar set switch:community/kills/fr max 2500
execute if score #tier_kills switch.community matches 3 run bossbar set switch:community/kills/en max 2500
execute if score #tier_kills switch.community matches 4 run data modify storage switch:community stars.kills set value {text:"★",color:"#55FF55",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 4 run scoreboard players set #next_kills switch.community 5000
execute if score #tier_kills switch.community matches 4 run scoreboard players set #warn_kills switch.community 4750
execute if score #tier_kills switch.community matches 4 run data modify storage switch:community goal.kills set value {text:" / 5 000",color:"gray"}
execute if score #tier_kills switch.community matches 4 run bossbar set switch:community/kills/fr max 5000
execute if score #tier_kills switch.community matches 4 run bossbar set switch:community/kills/en max 5000
execute if score #tier_kills switch.community matches 5 run data modify storage switch:community stars.kills set value {text:"★",color:"#55FFFF",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 5 run scoreboard players set #next_kills switch.community 10000
execute if score #tier_kills switch.community matches 5 run scoreboard players set #warn_kills switch.community 9500
execute if score #tier_kills switch.community matches 5 run data modify storage switch:community goal.kills set value {text:" / 10 000",color:"gray"}
execute if score #tier_kills switch.community matches 5 run bossbar set switch:community/kills/fr max 10000
execute if score #tier_kills switch.community matches 5 run bossbar set switch:community/kills/en max 10000
execute if score #tier_kills switch.community matches 6 run data modify storage switch:community stars.kills set value {text:"★",color:"#5577FF",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 6 run scoreboard players set #next_kills switch.community 25000
execute if score #tier_kills switch.community matches 6 run scoreboard players set #warn_kills switch.community 23750
execute if score #tier_kills switch.community matches 6 run data modify storage switch:community goal.kills set value {text:" / 25 000",color:"gray"}
execute if score #tier_kills switch.community matches 6 run bossbar set switch:community/kills/fr max 25000
execute if score #tier_kills switch.community matches 6 run bossbar set switch:community/kills/en max 25000
execute if score #tier_kills switch.community matches 7 run data modify storage switch:community stars.kills set value {text:"★",color:"#C060FF",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 7 run scoreboard players set #next_kills switch.community 50000
execute if score #tier_kills switch.community matches 7 run scoreboard players set #warn_kills switch.community 47500
execute if score #tier_kills switch.community matches 7 run data modify storage switch:community goal.kills set value {text:" / 50 000",color:"gray"}
execute if score #tier_kills switch.community matches 7 run bossbar set switch:community/kills/fr max 50000
execute if score #tier_kills switch.community matches 7 run bossbar set switch:community/kills/en max 50000
execute if score #tier_kills switch.community matches 8 run data modify storage switch:community stars.kills set value {text:"★",color:"#FF5555",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 8 run scoreboard players set #next_kills switch.community 100000
execute if score #tier_kills switch.community matches 8 run scoreboard players set #warn_kills switch.community 95000
execute if score #tier_kills switch.community matches 8 run data modify storage switch:community goal.kills set value {text:" / 100 000",color:"gray"}
execute if score #tier_kills switch.community matches 8 run bossbar set switch:community/kills/fr max 100000
execute if score #tier_kills switch.community matches 8 run bossbar set switch:community/kills/en max 100000
execute if score #tier_kills switch.community matches 9.. run data modify storage switch:community stars.kills set value {text:"★",color:"#FF9900",extra:[{score:{name:"#tier_kills",objective:"switch.community"}}]}
execute if score #tier_kills switch.community matches 9.. run scoreboard players set #next_kills switch.community 2147483647
execute if score #tier_kills switch.community matches 9.. run scoreboard players set #warn_kills switch.community 2147483647
execute if score #tier_kills switch.community matches 9.. run data modify storage switch:community goal.kills set value {text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}

