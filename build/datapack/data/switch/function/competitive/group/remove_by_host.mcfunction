
#> switch:competitive/group/remove_by_host
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players remove #value switch.competitive 200000
execute store result storage switch:competitive temp.id int 1 run scoreboard players get #value switch.competitive
function switch:competitive/group/remove_member with storage switch:competitive temp
function switch:competitive/banners/refresh
execute if score #state switch.competitive matches 2 as @a[tag=!detached] if score @s switch.id = #value switch.competitive run function switch:player/trigger/detach/main
execute if score #state switch.competitive matches 2 if score #engine_state switch.data matches 2 run function switch:competitive/board/build
function switch:competitive/dialog/players/main

