
#> switch:competitive/dialog/home/texts
#
# @within	switch:competitive/dialog/home/main with storage switch:competitive config.settings
#
# @args		duration (unknown)
#			vote (unknown)
#			options (unknown)
#			size (unknown)
#

$execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Session compétitive"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Durée : $(duration) min. Vote : $(vote) s, $(options) jeux et 1 aléatoire. Groupes de $(size)."}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": {"translate": "gui.done"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}}
$execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": ["Competitive session"]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Duration: $(duration) min. Vote: $(vote) s, $(options) games and 1 random. Groups of $(size)."}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": {"translate": "gui.done"}, "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 5"}}}

