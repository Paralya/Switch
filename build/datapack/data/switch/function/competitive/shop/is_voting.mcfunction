
#> switch:competitive/shop/is_voting
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/vote/show
#			switch:competitive/shop/buy_curse_aim
#			switch:competitive/objects/main
#			switch:competitive/objects/choose_curse
#			switch:competitive/objects/choose_boost
#			switch:competitive/objects/choose_halve
#			switch:competitive/objects/choose_immunity
#			switch:competitive/objects/choose_theft
#			switch:competitive/objects/choose_hex
#			switch:competitive/objects/choose_coup
#			switch:competitive/objects/use_double
#			switch:competitive/objects/use_triple
#			switch:competitive/objects/use_boost
#			switch:competitive/objects/use_halve
#			switch:competitive/objects/use_immunity
#			switch:competitive/objects/use_curse
#			switch:competitive/objects/use_theft
#			switch:competitive/objects/use_hex
#			switch:competitive/objects/use_blessing
#			switch:competitive/objects/coup/choose
#

scoreboard players set #voting switch.competitive 0
execute if score #engine_state switch.data matches 2 if score #voting_timer switch.data matches 1.. if score #vote_slots switch.data matches 1.. run scoreboard players set #voting switch.competitive 1

