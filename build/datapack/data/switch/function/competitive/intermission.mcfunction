
#> switch:competitive/intermission
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/force_launch
#			switch:competitive/engine_start
#			switch:competitive/objects/coup/fight
#

function switch:competitive/palace/settle
function switch:competitive/auction/clear
scoreboard players set #engine_state switch.data 2
scoreboard players set #voting_timer switch.data -1
execute as @a[tag=switch.competitive.waiting] run function switch:competitive/end_wait
function switch:competitive/gather

function switch:competitive/signs/choose
execute unless score #sign_lang switch.competitive = #stalls_lang switch.competitive in switch:game run function switch:competitive/stalls/build
function switch:competitive/clock
execute if score #results switch.competitive matches 1 run function switch:competitive/objects/tell_broken
execute if score #results switch.competitive matches 1 as @a[tag=!detached,tag=switch.competitive.player] if score @s switch.competitive.game = #game switch.competitive run function switch:competitive/points/report
scoreboard players set #results switch.competitive 0
execute if score #left switch.competitive matches ..0 run return run function switch:competitive/finish
execute if score #last_game switch.competitive matches 1 run return run function switch:competitive/finish

function switch:competitive/board/build
execute if function switch:competitive/auction/is_due run return run function switch:competitive/auction/start
function switch:competitive/vote/start

