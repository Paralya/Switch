
#> switch:competitive/group/draw
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:competitive/group/complete [ as @a[tag=!detached,sort=random] ]
#			switch:competitive/group/add_latecomer
#

function switch:competitive/group/find_open
execute if score #group switch.competitive matches 0 run function switch:competitive/group/find_empty
execute if score #group switch.competitive matches 0 run return fail
tag @s add switch.competitive.drawn
function switch:competitive/group/join

