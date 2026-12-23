
#> switch:competitive/stalls/line/objects
#
# @executed	as @a[tag=!detached,scores={switch.competitive.looked_at=1..}]
#
# @within	switch:competitive/stalls/line/main
#

function switch:competitive/objects/read
execute if score @s switch.lang matches 0 run title @s actionbar ["Voir les objets de votre groupe", {"text": "   Il en possède ", "color": "#D5DCE6"}, {"score": {"name": "#owned", "objective": "switch.competitive"}, "color": "#FFE60A"}]
execute if score @s switch.lang matches 1 run title @s actionbar ["See the objects of your group", {"text": "   It has ", "color": "#D5DCE6"}, {"score": {"name": "#owned", "objective": "switch.competitive"}, "color": "#FFE60A"}]

