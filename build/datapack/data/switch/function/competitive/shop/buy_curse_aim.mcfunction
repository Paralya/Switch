
#> switch:competitive/shop/buy_curse_aim
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_curse
#

function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 1 run function switch:competitive/objects/choose_curse

