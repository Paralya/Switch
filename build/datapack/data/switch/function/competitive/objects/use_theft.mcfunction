
#> switch:competitive/objects/use_theft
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
execute unless score #own_theft switch.competitive matches 1.. run function switch:competitive/objects/notice/none
execute unless score #own_theft switch.competitive matches 1.. run return run function switch:competitive/objects/main
scoreboard players remove #value switch.competitive 700
execute unless score #value switch.competitive matches 1..24 run return fail
execute if score #value switch.competitive = @s switch.competitive.group run return fail
execute store result storage switch:competitive temp.target int 1 run scoreboard players get #value switch.competitive
function switch:competitive/objects/use_theft_group with storage switch:competitive temp

