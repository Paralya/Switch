
#> switch:competitive/auction/sale/given
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/sale/sold/step_27
#

kill @e[tag=switch.auction.prize,limit=1]
execute at @a[tag=switch.auction.leader,tag=!detached,limit=1] run particle wax_on ~ ~1 ~ 0.7 0.6 0.7 6 40 force
scoreboard players operation #group switch.competitive = #bidder switch.competitive
execute as @a[tag=!detached,predicate=switch:competitive/same_group] at @s run playsound minecraft:entity.player.levelup ambient @s ~ ~ ~ 0.6 1.2
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"nbt": "auction.leader.label_fr", "storage": "switch:competitive", "interpret": true}, " remporte l'enchère\n", {"nbt": "auction.object.label_fr", "storage": "switch:competitive", "interpret": true}, " pour ", {"score": {"name": "#bid", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"nbt": "auction.leader.label_en", "storage": "switch:competitive", "interpret": true}, " wins the auction\n", {"nbt": "auction.object.label_en", "storage": "switch:competitive", "interpret": true}, " for ", {"score": {"name": "#bid", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Votre groupe l'utilise au vote de son choix\n", {"text": "[Vos objets]", "color": "#FF8FD8", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 39"}, "hover_event": {"action": "show_text", "value": "Lire sa règle et l'utiliser"}}]
tellraw @a[tag=!detached,predicate=switch:competitive/same_group,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your group uses it at the vote of its choice\n", {"text": "[Your objects]", "color": "#FF8FD8", "click_event": {"action": "run_command", "command": "/trigger switch.trigger.competitive set 39"}, "hover_event": {"action": "show_text", "value": "Read its rule and use it"}}]

