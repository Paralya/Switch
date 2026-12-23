
#> switch:competitive/reveal/tick
#
# @within	switch:competitive/vote/tick
#

execute unless score #reveal switch.competitive matches 1.. run return 0
execute if score #camera switch.competitive matches 1 as @a[tag=!detached,gamemode=spectator] run spectate @e[type=item_display,tag=switch.reveal.camera_1,limit=1] @s
execute if score #camera switch.competitive matches 2 as @a[tag=!detached,gamemode=spectator] run spectate @e[type=item_display,tag=switch.reveal.camera_2,limit=1] @s
execute unless score #reveal switch.competitive matches 1 run return 0

function switch:competitive/reveal/rows/calm
function switch:competitive/reveal/rows/move
execute if score #reveal_opening_active switch.data matches 1 run return run function switch:competitive/reveal/opening/tick
execute if score #reveal_draw_active switch.data matches 1 run return run execute in switch:game run function switch:competitive/reveal/draw/tick
execute if score #reveal_winner_active switch.data matches 1 run return run execute in switch:game run function switch:competitive/reveal/winner/tick
execute in switch:game run function switch:competitive/reveal/flight/tick

