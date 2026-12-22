
#> switch:competitive/shop/choose_receiver
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/stalls/build {run:"function switch:competitive/shop/choose_receiver",executor:"source"} [ as @e[type=interaction,tag=switch.competitive.stall.new] ]
#

execute unless score #state switch.competitive matches 2 run return run function switch:competitive/shop/main
execute unless score @s switch.competitive.group matches 1.. run return run function switch:competitive/shop/main
execute if score #hidden switch.competitive matches 1 run function switch:competitive/shop/notice/frozen
execute if score #hidden switch.competitive matches 1 run return run function switch:competitive/shop/main

function switch:competitive/dialog/players/count_others
execute if score #others switch.competitive matches 0 run function switch:competitive/shop/notice/away
execute if score #others switch.competitive matches 0 run return run function switch:competitive/shop/main
function switch:competitive/dialog/choose_receiver/main

