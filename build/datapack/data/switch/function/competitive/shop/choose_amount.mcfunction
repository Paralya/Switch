
#> switch:competitive/shop/choose_amount
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
execute if score #hidden switch.competitive matches 1 run function switch:competitive/shop/notice/frozen
execute if score #hidden switch.competitive matches 1 run return run function switch:competitive/shop/main
scoreboard players remove #value switch.competitive 500000
execute store result storage switch:competitive temp.id int 1 run scoreboard players get #value switch.competitive
scoreboard players set #receiver switch.competitive 0
function switch:competitive/shop/find_receiver with storage switch:competitive temp
execute if score #receiver switch.competitive matches 0 run function switch:competitive/shop/notice/away
execute if score #receiver switch.competitive matches 0 run return run function switch:competitive/shop/main
function switch:competitive/shop/show_amounts

