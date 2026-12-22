
#> switch:competitive/config/ask_delete
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute store result storage switch:competitive temp.trigger int 1 run scoreboard players add #value switch.competitive 200
execute store result storage switch:competitive temp.rank int 1 run scoreboard players remove #value switch.competitive 600
function switch:competitive/config/read_profile_name with storage switch:competitive temp
function switch:competitive/dialog/delete/main

