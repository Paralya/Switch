
#> switch:competitive/shop/choose_victim
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/stalls/build {run:"function switch:competitive/shop/choose_victim",executor:"source"} [ as @e[type=interaction,tag=switch.competitive.stall.new] ]
#

execute unless score #state switch.competitive matches 2 run return run function switch:competitive/shop/main
execute unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/shop/main
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/shop/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/shop/main

function switch:competitive/dialog/players/count_others
execute if score #others switch.competitive matches 0 run function switch:competitive/shop/notice/away
execute if score #others switch.competitive matches 0 run return run function switch:competitive/shop/main
function switch:competitive/shop/prices/see
function switch:competitive/dialog/choose_victim/main

