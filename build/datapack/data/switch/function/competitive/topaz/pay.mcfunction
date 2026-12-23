
#> switch:competitive/topaz/pay
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_point
#			switch:competitive/shop/buy_curse
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/buy_boost
#			switch:competitive/shop/buy_halve
#			switch:competitive/shop/give_to
#

function switch:competitive/topaz/read
execute if score #topaz switch.competitive < #cost switch.competitive run return fail
scoreboard players operation #topaz switch.competitive -= #cost switch.competitive
return run function switch:competitive/topaz/write_group with storage switch:competitive temp

