
#> switch:competitive/banners/read_click
#
# @executed	as @a[tag=switch.competitive.moved]
#
# @within	switch:competitive/banners/tick [ as @a[tag=switch.competitive.moved] ]
#

scoreboard players set @s switch.competitive.clicked 0
execute if score @s switch.competitive.clicked matches 0 if items entity @s player.cursor *[custom_data~{switch:{banner:true}}] run function switch:competitive/banners/read_slot {slot:"player.cursor"}
execute if score @s switch.competitive.clicked matches 0 if items entity @s hotbar.* *[custom_data~{switch:{banner:true}}] run function switch:competitive/banners/read_slot {slot:"hotbar.*"}
execute if score @s switch.competitive.clicked matches 0 if items entity @s weapon.offhand *[custom_data~{switch:{banner:true}}] run function switch:competitive/banners/read_slot {slot:"weapon.offhand"}

