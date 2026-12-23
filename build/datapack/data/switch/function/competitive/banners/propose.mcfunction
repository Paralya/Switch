
#> switch:competitive/banners/propose
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/arrive
#

execute unless score #size switch.competitive matches 2.. run return 0
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Choisissez votre groupe !\nOuvrez votre inventaire (", {"keybind": "key.inventory", "color": "#FFE60A"}, ") et cliquez sur une bannière"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Choose your group!\nOpen your inventory (", {"keybind": "key.inventory", "color": "#FFE60A"}, ") and click a banner"]
function switch:competitive/banners/draw

