
#> switch:prestige/credit
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/initialize_shop_scores
#

function switch:prestige/take_stock
scoreboard players operation @s switch.prestige.spent = #owned_price switch.data

