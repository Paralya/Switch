
#> switch:competitive/dialog/home/texts
#
# @within	switch:competitive/dialog/home/main with storage switch:competitive temp.shown
#
# @args		duration (unknown)
#			hide (unknown)
#			vote (unknown)
#			options (unknown)
#			size (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Session compétitive"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", ["", {"text": "Durée ", "color": "#D5DCE6"}, {"text": "$(duration)", "color": "#FFA600"}, {"text": "     Classement caché ", "color": "#D5DCE6"}, {"text": "$(hide)", "color": "#FFA600"}], "\n", ["", {"text": "Vote ", "color": "#D5DCE6"}, {"text": "$(vote)", "color": "#00E5FF"}, {"text": "     Jeux proposés ", "color": "#D5DCE6"}, {"text": "$(options)", "color": "#00E5FF"}], "\n", ["", {"text": "Joueurs par groupe ", "color": "#D5DCE6"}, {"text": "$(size)", "color": "#2EFF8B"}]]}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": {"translate": "gui.done"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Competitive session"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": ["", ["", {"text": "Duration ", "color": "#D5DCE6"}, {"text": "$(duration)", "color": "#FFA600"}, {"text": "     Ranking hidden ", "color": "#D5DCE6"}, {"text": "$(hide)", "color": "#FFA600"}], "\n", ["", {"text": "Vote ", "color": "#D5DCE6"}, {"text": "$(vote)", "color": "#00E5FF"}, {"text": "     Games offered ", "color": "#D5DCE6"}, {"text": "$(options)", "color": "#00E5FF"}], "\n", ["", {"text": "Players per group ", "color": "#D5DCE6"}, {"text": "$(size)", "color": "#2EFF8B"}]]}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": {"translate": "gui.done"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}}

