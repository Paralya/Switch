
#> switch:competitive/finish
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/intermission
#			switch:competitive/ask_last_game
#

function switch:competitive/auction/clear
scoreboard players set #state switch.competitive 3
scoreboard players set #engine_state switch.data 1
scoreboard players set #hidden switch.competitive 1
function switch:competitive/topaz/convert_all
function switch:competitive/history/build
function switch:competitive/board/build
function switch:competitive/ceremony/start

