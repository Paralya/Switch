
#> switch:competitive/reveal/winner/start
#
# @within	switch:competitive/reveal/next
#			switch:competitive/reveal/draw/step_10
#

execute store result storage switch:competitive temp.winner.slot int 1 run scoreboard players get #winner switch.competitive
scoreboard players operation #index switch.competitive = #winner switch.competitive
execute store result storage switch:competitive temp.winner.index int 1 run scoreboard players remove #index switch.competitive 1
data modify storage switch:competitive temp.view.pos set from entity @e[type=item_display,tag=switch.reveal.camera_1,limit=1] Pos
data modify storage switch:competitive temp.view.rot set from entity @e[type=item_display,tag=switch.reveal.camera_1,limit=1] Rotation
execute in switch:game run function switch:competitive/reveal/winner/pull_back with storage switch:competitive temp.view
scoreboard players set #reveal_winner_step switch.data 0
scoreboard players set #reveal_winner_ticks switch.data 0
scoreboard players set #reveal_winner_active switch.data 1

