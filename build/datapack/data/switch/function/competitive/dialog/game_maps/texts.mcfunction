
#> switch:competitive/dialog/game_maps/texts
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/game_maps/main with storage switch:competitive temp
#
# @args		label (unknown)
#			reset (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Maps : $(label)"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Un clic retire une map ou la remet. Si toutes sont retirées, elles comptent toutes."}], "actions": [{"label": {"text": "Tout remettre", "color": "#FFE60A"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(reset)"}}], "columns": 3, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 13"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Maps: $(label)"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Click a map to remove it or put it back. With all of them removed, they all count."}], "actions": [{"label": {"text": "Put them all back", "color": "#FFE60A"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set $(reset)"}}], "columns": 3, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 13"}}}

