
#> switch:competitive/reveal/tell_victim
#
# @executed	as @a[tag=!detached,scores={switch.competitive.cursed=1..,switch.trigger.game_vote=..-1}]
#
# @within	switch:competitive/reveal/stage_2 [ as @a[tag=!detached,scores={switch.competitive.cursed=1..,switch.trigger.game_vote=..-1}] ]
#

execute if score @s switch.lang matches 0 run title @s actionbar {"text": "Quelqu'un a rendu votre vote négatif !", "color": "#FF4D5E", "bold": true}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Someone turned your vote negative!", "color": "#FF4D5E", "bold": true}

