
#> switch:competitive/dialog/shop/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#

function switch:competitive/dialog/shop/texts with storage switch:competitive temp.shop
execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "En gris : trop cher, ou réservé aux moments de vote.", "color": "#AEBBD0"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "In gray: too expensive, or only sold during a vote.", "color": "#AEBBD0"}}
function switch:competitive/shop/add_notice
function switch:competitive/dialog/show with storage switch:competitive

