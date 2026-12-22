
#> switch:competitive/group/draw_if_alone
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:competitive/group/complete [ as @a[tag=!detached,sort=random] ]
#

function switch:competitive/group/count_mine
execute unless score #members switch.competitive matches 1 run return 0
scoreboard players operation #kept switch.competitive = #group switch.competitive
function switch:competitive/group/leave
function switch:competitive/group/find_open
execute if score #group switch.competitive matches 0 run scoreboard players operation #group switch.competitive = #kept switch.competitive
tag @s add switch.competitive.drawn
function switch:competitive/group/join

