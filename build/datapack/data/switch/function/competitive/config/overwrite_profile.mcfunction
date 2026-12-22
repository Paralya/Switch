
#> switch:competitive/config/overwrite_profile
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 500
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #value switch.competitive
function switch:competitive/config/overwrite_rank with storage switch:competitive temp
function switch:competitive/dialog/profiles/main

