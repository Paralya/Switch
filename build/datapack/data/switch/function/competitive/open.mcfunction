
#> switch:competitive/open
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if score #state switch.competitive matches 1.. run return fail

execute in switch:game run forceload add 0 -1989
execute store success score #copied switch.competitive in switch:game unless block 0 100 -1989 air
execute if score #copied switch.competitive matches 0 run dialog clear @s
execute if score #copied switch.competitive matches 0 run return run function switch:competitive/palace/copy

# End the current game or vote
execute in switch:game run function switch:engine/disable
function switch:competitive/palace/settle
scoreboard players set #state switch.competitive 1
scoreboard players set #engine_state switch.data 1

data modify storage switch:competitive members set value []
scoreboard players reset * switch.competitive.group
scoreboard players reset * switch.competitive.points
scoreboard players reset * switch.competitive.topaz
scoreboard players reset * switch.competitive.bought
scoreboard players reset * switch.competitive.gift
scoreboard players reset * switch.competitive.won
scoreboard players reset * switch.competitive.taken
scoreboard players reset * switch.competitive.converted
scoreboard players reset * switch.competitive.lost
scoreboard players reset * switch.competitive.own_curse
scoreboard players reset * switch.competitive.own_double
scoreboard players reset * switch.competitive.own_triple
scoreboard players reset * switch.competitive.own_boost
scoreboard players reset * switch.competitive.own_halve
scoreboard players reset * switch.competitive.own_immunity
scoreboard players reset * switch.competitive.own_theft
scoreboard players reset * switch.competitive.own_hex
scoreboard players reset * switch.competitive.own_blessing
scoreboard players reset * switch.competitive.own_coup
scoreboard players reset * switch.competitive.hexed
scoreboard players reset * switch.competitive.blessed
scoreboard players reset * switch.competitive.game
scoreboard players reset * switch.competitive.small
scoreboard players reset * switch.competitive.ask
scoreboard players reset * switch.competitive.ask_ticks
data modify storage switch:competitive refusals set value []
function switch:competitive/config/read
function switch:competitive/signs/choose
function switch:competitive/board/build
function switch:competitive/shop/prices/reset
function switch:competitive/banners/load
execute in switch:game run function switch:competitive/stalls/build
function switch:competitive/banners/update

function switch:competitive/gather
execute if entity @s[tag=detached] run function switch:player/trigger/attach/real_attach
tellraw @a[tag=detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Une session compétitive se prépare ! ", {"text": "[Rejoindre]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.attach"}, "hover_event": {"action": "show_text", "value": "Aller sur la map de la session"}}]
tellraw @a[tag=detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "A competitive session is being prepared! ", {"text": "[Join]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.attach"}, "hover_event": {"action": "show_text", "value": "Go to the map of the session"}}]
dialog clear @s
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Quand tout le monde est là : ", {"text": "[Menu]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 10"}, "hover_event": {"action": "show_text", "value": "Ouvrir le menu de la session"}}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Once everyone is here: ", {"text": "[Menu]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 10"}, "hover_event": {"action": "show_text", "value": "Open the menu of the session"}}]

