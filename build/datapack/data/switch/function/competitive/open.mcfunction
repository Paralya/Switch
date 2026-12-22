
#> switch:competitive/open
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if score #state switch.competitive matches 1.. run return fail

# A dimension that does not exist yet makes the command fail, which counts as a missing map
execute in switch:competitive run forceload add -16 -48 15 15
execute in switch:competitive run forceload add 16 -16 63 15
scoreboard players set #pasted switch.competitive 0
execute store success score #pasted switch.competitive in switch:competitive unless block 0 100 11 air
execute if score #pasted switch.competitive matches 0 run dialog clear @s
execute if score #pasted switch.competitive matches 0 run return run function switch:competitive/missing_map

# End the current game or vote
execute in switch:game run function switch:engine/disable
scoreboard players set #state switch.competitive 1
scoreboard players set #engine_state switch.data 1

data modify storage switch:competitive members set value []
scoreboard players reset * switch.competitive.group
scoreboard players reset * switch.competitive.points
scoreboard players reset * switch.competitive.topaz
scoreboard players reset * switch.competitive.bought
scoreboard players reset * switch.competitive.gift
scoreboard players reset * switch.competitive.game
scoreboard players reset * switch.competitive.ask
scoreboard players reset * switch.competitive.ask_ticks
data modify storage switch:competitive refusals set value []
function switch:competitive/config/read
execute in switch:competitive run gamerule minecraft:pvp false
execute in switch:competitive run gamerule minecraft:fall_damage false
execute in switch:competitive run gamerule minecraft:mob_griefing false
execute in switch:competitive run gamerule minecraft:immediate_respawn true
execute in switch:competitive run gamerule minecraft:spawn_mobs false
execute in switch:competitive run gamerule minecraft:send_command_feedback false
execute in switch:competitive run gamerule minecraft:random_tick_speed 0
function switch:competitive/board/build
function switch:competitive/shop/prices/reset
execute in switch:competitive run function switch:competitive/stalls/build
function switch:competitive/banners/update

execute as @a[tag=!detached] run function switch:competitive/arrive
execute if entity @s[tag=detached] run function switch:player/trigger/attach/real_attach
tellraw @a[tag=detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Une session compétitive se prépare ! ", {"text": "[Rejoindre]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.attach"}, "hover_event": {"action": "show_text", "value": "Aller sur la map de la session"}}]
tellraw @a[tag=detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "A competitive session is being prepared! ", {"text": "[Join]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.attach"}, "hover_event": {"action": "show_text", "value": "Go to the map of the session"}}]
dialog clear @s
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Quand tout le monde est là : ", {"text": "[Menu]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 10"}, "hover_event": {"action": "show_text", "value": "Ouvrir le menu de la session"}}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Once everyone is here: ", {"text": "[Menu]", "color": "#2EFF8B", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 10"}, "hover_event": {"action": "show_text", "value": "Open the menu of the session"}}]

