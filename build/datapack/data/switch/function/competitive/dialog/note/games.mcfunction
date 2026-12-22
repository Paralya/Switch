
#> switch:competitive/dialog/note/games
#
# @within	switch:competitive/dialog/home/main with storage switch:competitive temp.counts
#			switch:competitive/dialog/games/main with storage switch:competitive temp.counts
#
# @args		enabled (unknown)
#			present (unknown)
#			playable (unknown)
#			needed (unknown)
#

$execute if score @s switch.lang matches 0 run execute if score #playable switch.competitive >= #needed switch.competitive run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Jeux activés : $(enabled). Jouables avec les présents ($(present)) : $(playable).", "color": "#AEBBD0"}}
$execute if score @s switch.lang matches 1 run execute if score #playable switch.competitive >= #needed switch.competitive run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Games switched on: $(enabled). Playable by those here ($(present)): $(playable).", "color": "#AEBBD0"}}
$execute if score @s switch.lang matches 0 run execute if score #playable switch.competitive < #needed switch.competitive unless score #playable switch.competitive matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Jeux activés : $(enabled). Jouables avec les présents ($(present)) : $(playable), il en faut $(needed) pour remplir chaque vote.", "color": "#FFE60A"}}
$execute if score @s switch.lang matches 1 run execute if score #playable switch.competitive < #needed switch.competitive unless score #playable switch.competitive matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Games switched on: $(enabled). Playable by those here ($(present)): $(playable), a full vote takes $(needed).", "color": "#FFE60A"}}
$execute if score @s switch.lang matches 0 run execute if score #playable switch.competitive matches 0 unless score #present switch.competitive matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Aucun jeu activé ne se joue à $(present) : le vote serait vide.", "color": "#FF3347"}}
$execute if score @s switch.lang matches 1 run execute if score #playable switch.competitive matches 0 unless score #present switch.competitive matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "No game switched on can be played by $(present): the vote would be empty.", "color": "#FF3347"}}
$execute if score @s switch.lang matches 0 run execute if score #present switch.competitive matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Jeux activés : $(enabled).", "color": "#AEBBD0"}}
$execute if score @s switch.lang matches 1 run execute if score #present switch.competitive matches 0 run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Games switched on: $(enabled).", "color": "#AEBBD0"}}

