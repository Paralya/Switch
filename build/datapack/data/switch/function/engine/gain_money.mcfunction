
#> switch:engine/gain_money
#
# @executed	as @p[tag=switch.coupdetat]
#
# @within	switch:engine/add_money
#			switch:player/tick
#			switch:community/receive_all
#

scoreboard players operation #bonus switch.money = @s switch.prestige
scoreboard players operation #bonus switch.money *= #20 switch.data
scoreboard players operation #bonus switch.money += @s switch.money_bonus
scoreboard players operation #bonus switch.money *= #add switch.money
scoreboard players operation #bonus switch.money += @s switch.money_rest
scoreboard players operation @s switch.money_rest = #bonus switch.money
scoreboard players operation @s switch.money_rest %= #100 switch.data
scoreboard players operation #bonus switch.money /= #100 switch.data

scoreboard players operation #add switch.money += #bonus switch.money
scoreboard players operation @s switch.money += #add switch.money

