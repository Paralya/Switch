
#> switch:community/online_record/tiers
#
# @within	switch:community/reach
#			switch:community/load
#

execute if score #tier_online_record switch.community matches 0 run data modify storage switch:community stars.online_record set value {text:"★",color:"#AAAAAA",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 0 run scoreboard players set #next_online_record switch.community 5
execute if score #tier_online_record switch.community matches 0 run scoreboard players set #warn_online_record switch.community 5
execute if score #tier_online_record switch.community matches 0 run data modify storage switch:community goal.online_record set value {text:" / 5",color:"gray"}
execute if score #tier_online_record switch.community matches 0 run bossbar set switch:community/online_record/fr max 5
execute if score #tier_online_record switch.community matches 0 run bossbar set switch:community/online_record/en max 5
execute if score #tier_online_record switch.community matches 1 run data modify storage switch:community stars.online_record set value {text:"★",color:"#CD7F32",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 1 run scoreboard players set #next_online_record switch.community 10
execute if score #tier_online_record switch.community matches 1 run scoreboard players set #warn_online_record switch.community 10
execute if score #tier_online_record switch.community matches 1 run data modify storage switch:community goal.online_record set value {text:" / 10",color:"gray"}
execute if score #tier_online_record switch.community matches 1 run bossbar set switch:community/online_record/fr max 10
execute if score #tier_online_record switch.community matches 1 run bossbar set switch:community/online_record/en max 10
execute if score #tier_online_record switch.community matches 2 run data modify storage switch:community stars.online_record set value {text:"★",color:"#D8D8D8",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 2 run scoreboard players set #next_online_record switch.community 15
execute if score #tier_online_record switch.community matches 2 run scoreboard players set #warn_online_record switch.community 15
execute if score #tier_online_record switch.community matches 2 run data modify storage switch:community goal.online_record set value {text:" / 15",color:"gray"}
execute if score #tier_online_record switch.community matches 2 run bossbar set switch:community/online_record/fr max 15
execute if score #tier_online_record switch.community matches 2 run bossbar set switch:community/online_record/en max 15
execute if score #tier_online_record switch.community matches 3 run data modify storage switch:community stars.online_record set value {text:"★",color:"#FFD700",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 3 run scoreboard players set #next_online_record switch.community 20
execute if score #tier_online_record switch.community matches 3 run scoreboard players set #warn_online_record switch.community 19
execute if score #tier_online_record switch.community matches 3 run data modify storage switch:community goal.online_record set value {text:" / 20",color:"gray"}
execute if score #tier_online_record switch.community matches 3 run bossbar set switch:community/online_record/fr max 20
execute if score #tier_online_record switch.community matches 3 run bossbar set switch:community/online_record/en max 20
execute if score #tier_online_record switch.community matches 4 run data modify storage switch:community stars.online_record set value {text:"★",color:"#55FF55",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 4 run scoreboard players set #next_online_record switch.community 30
execute if score #tier_online_record switch.community matches 4 run scoreboard players set #warn_online_record switch.community 29
execute if score #tier_online_record switch.community matches 4 run data modify storage switch:community goal.online_record set value {text:" / 30",color:"gray"}
execute if score #tier_online_record switch.community matches 4 run bossbar set switch:community/online_record/fr max 30
execute if score #tier_online_record switch.community matches 4 run bossbar set switch:community/online_record/en max 30
execute if score #tier_online_record switch.community matches 5 run data modify storage switch:community stars.online_record set value {text:"★",color:"#55FFFF",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 5 run scoreboard players set #next_online_record switch.community 40
execute if score #tier_online_record switch.community matches 5 run scoreboard players set #warn_online_record switch.community 38
execute if score #tier_online_record switch.community matches 5 run data modify storage switch:community goal.online_record set value {text:" / 40",color:"gray"}
execute if score #tier_online_record switch.community matches 5 run bossbar set switch:community/online_record/fr max 40
execute if score #tier_online_record switch.community matches 5 run bossbar set switch:community/online_record/en max 40
execute if score #tier_online_record switch.community matches 6 run data modify storage switch:community stars.online_record set value {text:"★",color:"#5577FF",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 6 run scoreboard players set #next_online_record switch.community 50
execute if score #tier_online_record switch.community matches 6 run scoreboard players set #warn_online_record switch.community 48
execute if score #tier_online_record switch.community matches 6 run data modify storage switch:community goal.online_record set value {text:" / 50",color:"gray"}
execute if score #tier_online_record switch.community matches 6 run bossbar set switch:community/online_record/fr max 50
execute if score #tier_online_record switch.community matches 6 run bossbar set switch:community/online_record/en max 50
execute if score #tier_online_record switch.community matches 7 run data modify storage switch:community stars.online_record set value {text:"★",color:"#C060FF",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 7 run scoreboard players set #next_online_record switch.community 75
execute if score #tier_online_record switch.community matches 7 run scoreboard players set #warn_online_record switch.community 72
execute if score #tier_online_record switch.community matches 7 run data modify storage switch:community goal.online_record set value {text:" / 75",color:"gray"}
execute if score #tier_online_record switch.community matches 7 run bossbar set switch:community/online_record/fr max 75
execute if score #tier_online_record switch.community matches 7 run bossbar set switch:community/online_record/en max 75
execute if score #tier_online_record switch.community matches 8 run data modify storage switch:community stars.online_record set value {text:"★",color:"#FF5555",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 8 run scoreboard players set #next_online_record switch.community 100
execute if score #tier_online_record switch.community matches 8 run scoreboard players set #warn_online_record switch.community 95
execute if score #tier_online_record switch.community matches 8 run data modify storage switch:community goal.online_record set value {text:" / 100",color:"gray"}
execute if score #tier_online_record switch.community matches 8 run bossbar set switch:community/online_record/fr max 100
execute if score #tier_online_record switch.community matches 8 run bossbar set switch:community/online_record/en max 100
execute if score #tier_online_record switch.community matches 9.. run data modify storage switch:community stars.online_record set value {text:"★",color:"#FF9900",extra:[{score:{name:"#tier_online_record",objective:"switch.community"}}]}
execute if score #tier_online_record switch.community matches 9.. run scoreboard players set #next_online_record switch.community 2147483647
execute if score #tier_online_record switch.community matches 9.. run scoreboard players set #warn_online_record switch.community 2147483647
execute if score #tier_online_record switch.community matches 9.. run data modify storage switch:community goal.online_record set value {text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}

