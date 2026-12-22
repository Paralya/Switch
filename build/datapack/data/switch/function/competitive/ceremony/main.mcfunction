
#> switch:competitive/ceremony/main
#
# @within	switch:competitive/tick
#

execute if score #finale_groups switch.data matches 1 run function switch:competitive/ceremony/show_1/tick
execute if score #finale_groups switch.data matches 2 run function switch:competitive/ceremony/show_2/tick
execute if score #finale_groups switch.data matches 3 run function switch:competitive/ceremony/show_3/tick
execute as @a[tag=switch.competitive.viewer,gamemode=spectator] run spectate @e[type=item_display,tag=switch.finale.camera,limit=1] @s
execute in switch:competitive run function switch:competitive/ceremony/stage/tick

scoreboard players operation #finale_dance switch.data = #finale_ticks switch.data
scoreboard players operation #finale_dance switch.data %= #10 switch.data
execute if score #finale_dance switch.data matches 0 as @e[type=mannequin,tag=switch.finale.dancing] run data modify entity @s pose set value "crouching"
execute if score #finale_dance switch.data matches 5 as @e[type=mannequin,tag=switch.finale.dancing] at @s run function switch:competitive/ceremony/stand_up

