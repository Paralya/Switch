
#> switch:competitive/dialog/choose_boost/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_boost
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耢","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Votes d'un jeu x2"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Les votes de quel jeu doubler ?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耢","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Votes of a game x2"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Which game's votes do you double?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if data storage switch:main selections[0] run function switch:competitive/objects/add_game {index:0,trigger:41}
execute if data storage switch:main selections[1] run function switch:competitive/objects/add_game {index:1,trigger:42}
execute if data storage switch:main selections[2] run function switch:competitive/objects/add_game {index:2,trigger:43}
execute if data storage switch:main selections[3] run function switch:competitive/objects/add_game {index:3,trigger:44}
execute if data storage switch:main selections[4] run function switch:competitive/objects/add_game {index:4,trigger:45}
execute if data storage switch:main selections[5] run function switch:competitive/objects/add_game {index:5,trigger:46}
execute if data storage switch:main selections[6] run function switch:competitive/objects/add_game {index:6,trigger:47}
execute if data storage switch:main selections[7] run function switch:competitive/objects/add_game {index:7,trigger:48}
function switch:competitive/dialog/show

