
#> switch:competitive/shop/is_voting
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/vote/show
#			switch:competitive/shop/main
#			switch:competitive/shop/choose_boosted
#			switch:competitive/shop/choose_halved
#			switch:competitive/shop/choose_victim
#			switch:competitive/shop/buy_double
#			switch:competitive/shop/buy_triple
#			switch:competitive/shop/boost
#			switch:competitive/shop/halve
#			switch:competitive/shop/curse
#

scoreboard players set #voting switch.competitive 0
execute if score #engine_state switch.data matches 2 if score #voting_timer switch.data matches 1.. if score #vote_slots switch.data matches 1.. run scoreboard players set #voting switch.competitive 1

