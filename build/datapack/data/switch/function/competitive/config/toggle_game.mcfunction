
#> switch:competitive/config/toggle_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 100
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #value switch.competitive
function switch:competitive/config/read_entry with storage switch:competitive temp
function switch:competitive/config/toggle_key with storage switch:competitive temp.entry
function switch:competitive/dialog/games/main

