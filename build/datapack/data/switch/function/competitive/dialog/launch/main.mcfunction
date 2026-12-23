
#> switch:competitive/dialog/launch/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/launch
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Lancer la session"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Ces joueurs n'ont pas de groupe :", "color": "#FFA600"}}, {"type": "minecraft:plain_message", "width": 400, "contents": [""]}, {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Le lancement leur en donne un au hasard.", "color": "#D5DCE6"}}], "actions": [{"label": {"text": "Lancer quand même", "color": "#2EFF8B"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 26"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Attendre", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Launch the session"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": {"text": "These players have no group:", "color": "#FFA600"}}, {"type": "minecraft:plain_message", "width": 400, "contents": [""]}, {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "The launch gives them one at random.", "color": "#D5DCE6"}}], "actions": [{"label": {"text": "Launch anyway", "color": "#2EFF8B"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 26"}}], "columns": 1, "pause": false, "after_action": "none", "exit_action": {"label": "Wait", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 10"}}}
data modify storage switch:competitive dialog.body[1].contents append from storage switch:competitive temp.names[]
function switch:competitive/dialog/show

