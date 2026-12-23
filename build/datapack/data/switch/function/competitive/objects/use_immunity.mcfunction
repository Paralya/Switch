
#> switch:competitive/objects/use_immunity
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/objects/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/objects/main
function switch:competitive/objects/read
execute unless score #own_immunity switch.competitive matches 1.. run function switch:competitive/objects/notice/none
execute unless score #own_immunity switch.competitive matches 1.. run return run function switch:competitive/objects/main
scoreboard players remove #value switch.competitive 70
execute if score #value switch.competitive > #vote_slots switch.data run return fail
scoreboard players operation #open_games switch.competitive = #vote_slots switch.data
execute if score #immunity_1 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_2 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_3 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_4 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_5 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_6 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_7 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #immunity_8 switch.competitive matches 1.. run scoreboard players remove #open_games switch.competitive 1
execute if score #open_games switch.competitive matches ..1 run function switch:competitive/objects/notice/last_game
execute if score #open_games switch.competitive matches ..1 run return run function switch:competitive/objects/main
execute store result storage switch:competitive temp.slot int 1 run scoreboard players get #value switch.competitive
execute store result storage switch:competitive temp.index int 1 run scoreboard players remove #value switch.competitive 1
function switch:competitive/objects/use_immunity_slot with storage switch:competitive temp

