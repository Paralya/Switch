
#> switch:competitive/shop/give
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
execute if score #hidden switch.competitive matches 1 run function switch:competitive/shop/notice/frozen
execute if score #hidden switch.competitive matches 1 run return run function switch:competitive/shop/main
scoreboard players remove #value switch.competitive 700000
scoreboard players operation #receiver switch.competitive = #value switch.competitive
scoreboard players operation #receiver switch.competitive /= #10 switch.data
scoreboard players operation #value switch.competitive %= #10 switch.data
execute unless score #receiver switch.competitive matches 1..24 run return fail
execute if score #receiver switch.competitive = @s switch.competitive.group run function switch:competitive/shop/notice/own
execute if score #receiver switch.competitive = @s switch.competitive.group run return run function switch:competitive/shop/main
execute if score #value switch.competitive matches 6.. run return fail
execute store result storage switch:competitive temp.receiver int 1 run scoreboard players get #receiver switch.competitive
function switch:competitive/shop/give_to with storage switch:competitive temp

