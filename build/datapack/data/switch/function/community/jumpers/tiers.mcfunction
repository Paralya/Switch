
#> switch:community/jumpers/tiers
#
# @within	switch:community/reach
#			switch:community/load
#

execute if score #tier_jumpers switch.community matches 0 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#AAAAAA",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 0 run scoreboard players set #next_jumpers switch.community 1
execute if score #tier_jumpers switch.community matches 0 run scoreboard players set #warn_jumpers switch.community 1
execute if score #tier_jumpers switch.community matches 0 run data modify storage switch:community goal.jumpers set value {text:" / 1",color:"gray"}
execute if score #tier_jumpers switch.community matches 0 run bossbar set switch:community/jumpers/fr max 1
execute if score #tier_jumpers switch.community matches 0 run bossbar set switch:community/jumpers/en max 1
execute if score #tier_jumpers switch.community matches 1 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#CD7F32",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 1 run scoreboard players set #next_jumpers switch.community 3
execute if score #tier_jumpers switch.community matches 1 run scoreboard players set #warn_jumpers switch.community 3
execute if score #tier_jumpers switch.community matches 1 run data modify storage switch:community goal.jumpers set value {text:" / 3",color:"gray"}
execute if score #tier_jumpers switch.community matches 1 run bossbar set switch:community/jumpers/fr max 3
execute if score #tier_jumpers switch.community matches 1 run bossbar set switch:community/jumpers/en max 3
execute if score #tier_jumpers switch.community matches 2 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#D8D8D8",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 2 run scoreboard players set #next_jumpers switch.community 5
execute if score #tier_jumpers switch.community matches 2 run scoreboard players set #warn_jumpers switch.community 5
execute if score #tier_jumpers switch.community matches 2 run data modify storage switch:community goal.jumpers set value {text:" / 5",color:"gray"}
execute if score #tier_jumpers switch.community matches 2 run bossbar set switch:community/jumpers/fr max 5
execute if score #tier_jumpers switch.community matches 2 run bossbar set switch:community/jumpers/en max 5
execute if score #tier_jumpers switch.community matches 3 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#FFD700",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 3 run scoreboard players set #next_jumpers switch.community 10
execute if score #tier_jumpers switch.community matches 3 run scoreboard players set #warn_jumpers switch.community 10
execute if score #tier_jumpers switch.community matches 3 run data modify storage switch:community goal.jumpers set value {text:" / 10",color:"gray"}
execute if score #tier_jumpers switch.community matches 3 run bossbar set switch:community/jumpers/fr max 10
execute if score #tier_jumpers switch.community matches 3 run bossbar set switch:community/jumpers/en max 10
execute if score #tier_jumpers switch.community matches 4 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#55FF55",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 4 run scoreboard players set #next_jumpers switch.community 15
execute if score #tier_jumpers switch.community matches 4 run scoreboard players set #warn_jumpers switch.community 15
execute if score #tier_jumpers switch.community matches 4 run data modify storage switch:community goal.jumpers set value {text:" / 15",color:"gray"}
execute if score #tier_jumpers switch.community matches 4 run bossbar set switch:community/jumpers/fr max 15
execute if score #tier_jumpers switch.community matches 4 run bossbar set switch:community/jumpers/en max 15
execute if score #tier_jumpers switch.community matches 5 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#55FFFF",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 5 run scoreboard players set #next_jumpers switch.community 25
execute if score #tier_jumpers switch.community matches 5 run scoreboard players set #warn_jumpers switch.community 24
execute if score #tier_jumpers switch.community matches 5 run data modify storage switch:community goal.jumpers set value {text:" / 25",color:"gray"}
execute if score #tier_jumpers switch.community matches 5 run bossbar set switch:community/jumpers/fr max 25
execute if score #tier_jumpers switch.community matches 5 run bossbar set switch:community/jumpers/en max 25
execute if score #tier_jumpers switch.community matches 6 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#5577FF",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 6 run scoreboard players set #next_jumpers switch.community 40
execute if score #tier_jumpers switch.community matches 6 run scoreboard players set #warn_jumpers switch.community 38
execute if score #tier_jumpers switch.community matches 6 run data modify storage switch:community goal.jumpers set value {text:" / 40",color:"gray"}
execute if score #tier_jumpers switch.community matches 6 run bossbar set switch:community/jumpers/fr max 40
execute if score #tier_jumpers switch.community matches 6 run bossbar set switch:community/jumpers/en max 40
execute if score #tier_jumpers switch.community matches 7 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#C060FF",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 7 run scoreboard players set #next_jumpers switch.community 60
execute if score #tier_jumpers switch.community matches 7 run scoreboard players set #warn_jumpers switch.community 57
execute if score #tier_jumpers switch.community matches 7 run data modify storage switch:community goal.jumpers set value {text:" / 60",color:"gray"}
execute if score #tier_jumpers switch.community matches 7 run bossbar set switch:community/jumpers/fr max 60
execute if score #tier_jumpers switch.community matches 7 run bossbar set switch:community/jumpers/en max 60
execute if score #tier_jumpers switch.community matches 8 run data modify storage switch:community stars.jumpers set value {text:"★",color:"#FF5555",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 8 run scoreboard players set #next_jumpers switch.community 100
execute if score #tier_jumpers switch.community matches 8 run scoreboard players set #warn_jumpers switch.community 95
execute if score #tier_jumpers switch.community matches 8 run data modify storage switch:community goal.jumpers set value {text:" / 100",color:"gray"}
execute if score #tier_jumpers switch.community matches 8 run bossbar set switch:community/jumpers/fr max 100
execute if score #tier_jumpers switch.community matches 8 run bossbar set switch:community/jumpers/en max 100
execute if score #tier_jumpers switch.community matches 9.. run data modify storage switch:community stars.jumpers set value {text:"★",color:"#FF9900",extra:[{score:{name:"#tier_jumpers",objective:"switch.community"}}]}
execute if score #tier_jumpers switch.community matches 9.. run scoreboard players set #next_jumpers switch.community 2147483647
execute if score #tier_jumpers switch.community matches 9.. run scoreboard players set #warn_jumpers switch.community 2147483647
execute if score #tier_jumpers switch.community matches 9.. run data modify storage switch:community goal.jumpers set value {text:" ✔",color:"green",bold:true,font:"minecraft:uniform"}

