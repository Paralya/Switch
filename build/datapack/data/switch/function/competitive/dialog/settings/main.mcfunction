
#> switch:competitive/dialog/settings/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#			switch:competitive/config/set
#

function switch:competitive/config/describe
function switch:competitive/dialog/settings/texts with storage switch:competitive temp.shown
execute if score @s switch.lang matches 0 run execute if score #state switch.competitive matches 2 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Session en cours : effet au prochain vote, sans refaire les groupes", "color": "#FFA600"}}
execute if score @s switch.lang matches 1 run execute if score #state switch.competitive matches 2 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Session in progress: counts from the next vote, the groups stay as they are", "color": "#FFA600"}}
function switch:competitive/dialog/show

