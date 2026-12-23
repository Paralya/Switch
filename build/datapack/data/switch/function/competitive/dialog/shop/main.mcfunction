
#> switch:competitive/dialog/shop/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#

function switch:competitive/dialog/shop/texts with storage switch:competitive temp.shop
execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "En rouge : trop cher pour l'instant", "color": "#FFB0B0"}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "In red: too expensive for now", "color": "#FFB0B0"}}
function switch:competitive/shop/add_notice
function switch:competitive/dialog/show

