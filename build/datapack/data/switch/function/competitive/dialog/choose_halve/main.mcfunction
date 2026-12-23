
#> switch:competitive/dialog/choose_halve/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_halve
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耥","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Votes d'un jeu /2"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Les votes de quel jeu diviser par 2 ?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耥","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Votes of a game /2"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Which game's votes do you halve?"}], "actions": [], "columns": 2, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if data storage switch:main selections[0] run function switch:competitive/objects/add_game {index:0,trigger:51}
execute if data storage switch:main selections[1] run function switch:competitive/objects/add_game {index:1,trigger:52}
execute if data storage switch:main selections[2] run function switch:competitive/objects/add_game {index:2,trigger:53}
execute if data storage switch:main selections[3] run function switch:competitive/objects/add_game {index:3,trigger:54}
execute if data storage switch:main selections[4] run function switch:competitive/objects/add_game {index:4,trigger:55}
execute if data storage switch:main selections[5] run function switch:competitive/objects/add_game {index:5,trigger:56}
execute if data storage switch:main selections[6] run function switch:competitive/objects/add_game {index:6,trigger:57}
execute if data storage switch:main selections[7] run function switch:competitive/objects/add_game {index:7,trigger:58}
function switch:competitive/dialog/show

