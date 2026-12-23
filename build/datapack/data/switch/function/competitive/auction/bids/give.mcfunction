
#> switch:competitive/auction/bids/give
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/auction/join
#			switch:competitive/auction/bids/open [ as @a[tag=!detached] ]
#			switch:competitive/auction/bids/tick [ as @a[tag=!...] ]
#

clear @s warped_fungus_on_a_stick
execute unless score @s switch.competitive.group matches 1.. run return 0
execute if score @s switch.lang matches 0 run item replace entity @s hotbar.3 with warped_fungus_on_a_stick[!max_damage,!damage,max_stack_size=64,item_model="switch:bid",item_name={"text": "Miser +1", "color": "#FFB347"}] 1
execute if score @s switch.lang matches 0 run item replace entity @s hotbar.4 with warped_fungus_on_a_stick[!max_damage,!damage,max_stack_size=64,item_model="switch:bid",item_name={"text": "Miser +5", "color": "#FFB347"}] 5
execute if score @s switch.lang matches 0 run item replace entity @s hotbar.5 with warped_fungus_on_a_stick[!max_damage,!damage,max_stack_size=64,item_model="switch:bid",item_name={"text": "Miser +10", "color": "#FFB347"}] 10
execute if score @s switch.lang matches 1 run item replace entity @s hotbar.3 with warped_fungus_on_a_stick[!max_damage,!damage,max_stack_size=64,item_model="switch:bid",item_name={"text": "Bid +1", "color": "#FFB347"}] 1
execute if score @s switch.lang matches 1 run item replace entity @s hotbar.4 with warped_fungus_on_a_stick[!max_damage,!damage,max_stack_size=64,item_model="switch:bid",item_name={"text": "Bid +5", "color": "#FFB347"}] 5
execute if score @s switch.lang matches 1 run item replace entity @s hotbar.5 with warped_fungus_on_a_stick[!max_damage,!damage,max_stack_size=64,item_model="switch:bid",item_name={"text": "Bid +10", "color": "#FFB347"}] 10

