
#> switch:competitive/objects/add_states
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/objects/main with storage switch:competitive temp.objects
#
# @args		hexed (unknown)
#			blessed (unknown)
#

$execute if score #hexed switch.competitive matches 1.. if score @s switch.lang matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Votre groupe est maudit. Parties restantes : $(hexed)", "color": "#B56BFF"}}
$execute if score #hexed switch.competitive matches 1.. if score @s switch.lang matches 1 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Your group is cursed. Games left: $(hexed)", "color": "#B56BFF"}}
$execute if score #blessed switch.competitive matches 1.. if score @s switch.lang matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Votre groupe est béni. Parties restantes : $(blessed)", "color": "#FFE04A"}}
$execute if score #blessed switch.competitive matches 1.. if score @s switch.lang matches 1 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Your group is blessed. Games left: $(blessed)", "color": "#FFE04A"}}

