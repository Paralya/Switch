
#> switch:competitive/dialog/choose_coup/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/choose_coup
#

execute if score @s switch.lang matches 0 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耣","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Coup d'État"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Quel jeu voulez-vous lancer ?"}], "actions": [], "columns": 4, "pause": false, "after_action": "none", "exit_action": {"label": "Retour", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}
execute if score @s switch.lang matches 1 run data modify storage switch:competitive dialog set value {"type": "minecraft:multi_action", "title": {"text": "", "color": "#FFA600", "bold": true, "extra": [{"text": "", "extra": [{"text": "耣","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", "Coup d'État"]}]}, "body": [{"type": "minecraft:plain_message", "width": 400, "contents": "Which game do you want to launch?"}], "actions": [], "columns": 4, "pause": false, "after_action": "none", "exit_action": {"label": "Back", "width": 150, "action": {"type": "run_command", "command": "/trigger switch.trigger.competitive set 39"}}}

data modify storage switch:competitive temp.entries set from storage switch:competitive entries
scoreboard players set #rank switch.competitive 800
execute store result score #player_count switch.data if entity @a[tag=!detached]
function switch:competitive/objects/coup/list with storage switch:competitive temp.entries[0]
function switch:competitive/dialog/show

