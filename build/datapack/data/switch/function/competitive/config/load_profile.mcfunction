
#> switch:competitive/config/load_profile
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 300
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #value switch.competitive
execute if score #value switch.competitive matches 99 run function switch:competitive/config/default
execute unless score #value switch.competitive matches 99 run function switch:competitive/config/load_rank with storage switch:competitive temp
function switch:competitive/config/read
function switch:competitive/dialog/home/main

