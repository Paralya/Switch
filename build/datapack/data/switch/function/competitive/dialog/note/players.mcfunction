
#> switch:competitive/dialog/note/players
#
# @within	switch:competitive/dialog/home/main with storage switch:competitive temp.counts
#
# @args		present (unknown)
#			places (unknown)
#

$execute if score @s switch.lang matches 0 run execute if score #present switch.competitive <= #places switch.competitive run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": ["", {"text": "Joueurs présents ", "color": "#D5DCE6"}, {"text": "$(present)", "color": "#FFE60A"}, {"text": "     Places ", "color": "#D5DCE6"}, {"text": "$(places) (24 groupes)", "color": "#E4ECF7"}]}
$execute if score @s switch.lang matches 1 run execute if score #present switch.competitive <= #places switch.competitive run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": ["", {"text": "Players here ", "color": "#D5DCE6"}, {"text": "$(present)", "color": "#FFE60A"}, {"text": "     Places ", "color": "#D5DCE6"}, {"text": "$(places) (24 groups)", "color": "#E4ECF7"}]}
$execute if score @s switch.lang matches 0 run execute if score #present switch.competitive > #places switch.competitive run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Joueurs présents : $(present), pour $(places) places. Ceux en trop joueront sans groupe ni points : augmentez la taille des groupes.", "color": "#FFB0B0"}}
$execute if score @s switch.lang matches 1 run execute if score #present switch.competitive > #places switch.competitive run data modify storage switch:competitive dialog.body append value {"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Players here: $(present), for $(places) places. The others will play without a group or points: raise the group size.", "color": "#FFB0B0"}}

