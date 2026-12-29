
#> switch:prestige/ceremony/viewer/leave
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/ceremony/viewer/rejoin
#			switch:prestige/ceremony/step_2 [ as @a[tag=...,nbt={OnGround:false}] ]
#			switch:prestige/ceremony/clean [ as @a[tag=switch.prestige.viewer] & at @s ]
#

tag @s remove switch.prestige.viewer
tag @s remove switch.prestige.hero
function switch:prestige/ceremony/viewer/return
function switch:prestige/ceremony/viewer/remove_effects

