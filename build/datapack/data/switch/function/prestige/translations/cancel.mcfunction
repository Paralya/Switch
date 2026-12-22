
#> switch:prestige/translations/cancel
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/cancel
#

# French
tellraw @s[scores={switch.lang=0}] ["", {"text": "Prestige annulé, vous gardez tout.", "color": "#FFE60A"}]

# English
tellraw @s[scores={switch.lang=1}] ["", {"text": "Prestige canceled, you keep everything.", "color": "#FFE60A"}]

