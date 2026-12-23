
#> switch:competitive/shop/choose_receiver
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
execute if score #hidden switch.competitive matches 1 run function switch:competitive/shop/notice/frozen
execute if score #hidden switch.competitive matches 1 run return run function switch:competitive/shop/main
function switch:competitive/dialog/players/count_others
execute if score #others switch.competitive matches 0 run function switch:competitive/shop/notice/away
execute if score #others switch.competitive matches 0 run return run function switch:competitive/shop/main
function switch:competitive/topaz/read
execute store result storage switch:competitive temp.gift.left int 1 run scoreboard players get #gift switch.competitive
function switch:competitive/dialog/choose_receiver/main

