
#> switch:competitive/reveal/draw/start
#
# @within	switch:competitive/reveal/next
#

execute if score #winner switch.competitive matches 1 run scoreboard players operation #light switch.competitive = #row_1 switch.competitive
execute if score #winner switch.competitive matches 2 run scoreboard players operation #light switch.competitive = #row_2 switch.competitive
execute if score #winner switch.competitive matches 3 run scoreboard players operation #light switch.competitive = #row_3 switch.competitive
execute if score #winner switch.competitive matches 4 run scoreboard players operation #light switch.competitive = #row_4 switch.competitive
execute if score #winner switch.competitive matches 5 run scoreboard players operation #light switch.competitive = #row_5 switch.competitive
execute if score #winner switch.competitive matches 6 run scoreboard players operation #light switch.competitive = #row_6 switch.competitive
execute if score #winner switch.competitive matches 7 run scoreboard players operation #light switch.competitive = #row_7 switch.competitive
execute if score #winner switch.competitive matches 8 run scoreboard players operation #light switch.competitive = #row_8 switch.competitive
scoreboard players remove #light switch.competitive 10
execute as @a[tag=!detached] run function switch:competitive/reveal/draw/say
scoreboard players set #reveal_draw_step switch.data 0
scoreboard players set #reveal_draw_ticks switch.data 0
scoreboard players set #reveal_draw_active switch.data 1

