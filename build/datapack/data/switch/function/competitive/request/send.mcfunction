
#> switch:competitive/request/send
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/request/ask with storage switch:competitive temp
#
# @args		name (unknown)
#			accept (unknown)
#			refuse (unknown)
#

$tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"object": "player", "player": {"name": "$(name)"}}, {"text": " $(name)", "color": "#FFE60A"}, " demande à rejoindre votre groupe\n", {"text": "[Accepter]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set $(accept)"}, "hover_event": {"action": "show_text", "value": "Faire entrer ce joueur"}}, " ", {"text": "[Refuser]", "color": "#FF3347", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set $(refuse)"}, "hover_event": {"action": "show_text", "value": "Ce joueur ne pourra plus demander"}}]
$tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"object": "player", "player": {"name": "$(name)"}}, {"text": " $(name)", "color": "#FFE60A"}, " asks to join your group\n", {"text": "[Accept]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set $(accept)"}, "hover_event": {"action": "show_text", "value": "Let this player in"}}, " ", {"text": "[Refuse]", "color": "#FF3347", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set $(refuse)"}, "hover_event": {"action": "show_text", "value": "This player will not be able to ask again"}}]
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound block.note_block.bell ambient @s

