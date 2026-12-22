
#> switch:prestige/cancel
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#			switch:prestige/menu
#

tag @s remove switch.prestige.pending
function switch:prestige/translations/cancel
playsound minecraft:block.beacon.deactivate ambient @s

