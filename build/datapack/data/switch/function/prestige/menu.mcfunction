
#> switch:prestige/menu
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/trigger
#			switch:prestige/ask
#

execute if score @s switch.trigger.shop matches 501 unless entity @s[tag=switch.prestige.pending] unless score @s switch.prestige matches 10.. if score @s switch.prestige.spent matches 5000.. run return run function switch:prestige/ask
execute if score @s switch.trigger.shop matches 502 if entity @s[tag=switch.prestige.pending] run return run function switch:prestige/cancel
playsound block.note_block.bell ambient @s
function switch:prestige/read
execute if score @s switch.prestige matches 10.. run return run function switch:prestige/translations/last
function switch:prestige/take_stock
function switch:prestige/translations/menu

