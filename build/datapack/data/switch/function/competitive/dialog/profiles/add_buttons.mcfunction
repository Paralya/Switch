
#> switch:competitive/dialog/profiles/add_buttons
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/profiles/add with storage switch:competitive temp.button
#
# @args		name (string)
#			load (unknown)
#			delete (unknown)
#

$data modify storage switch:competitive dialog.actions append value {"label": {"text": "$(name)", "color": "#00E5FF"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(load)"}}
$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog.actions append value {"label": {"text": "Supprimer", "color": "#FF3347"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(delete)"}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog.actions append value {"label": {"text": "Delete", "color": "#FF3347"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(delete)"}}

