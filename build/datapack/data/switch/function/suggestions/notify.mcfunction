
#> switch:suggestions/notify
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/send with storage switch:suggestions list[-1]
#
# @args		author (unknown)
#			n (unknown)
#

$tellraw @a[tag=switch.suggestions.reader,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "$(author)", "color": "#00E5FF"}, " a envoyé une suggestion : ", {"nbt": "temp.title", "storage": "switch:suggestions", "interpret": true, "color": "#FFE60A"}, {"text": " [Lire]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)0"}, "hover_event": {"action": "show_text", "value": "Ouvrir cette suggestion"}}]
$tellraw @a[tag=switch.suggestions.reader,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "$(author)", "color": "#00E5FF"}, " sent a suggestion: ", {"nbt": "temp.title", "storage": "switch:suggestions", "interpret": true, "color": "#FFE60A"}, {"text": " [Read]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)0"}, "hover_event": {"action": "show_text", "value": "Open this suggestion"}}]

