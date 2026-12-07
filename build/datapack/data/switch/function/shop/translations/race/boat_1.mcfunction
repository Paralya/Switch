
#> switch:shop/translations/race/boat_1
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:shop/translations/race
#

# French
tellraw @s[scores={switch.lang=0}] {"text": "[","color": "#FFE60A","extra": [{"text": "Boutique cosmétique ","color": "#FFE60A","extra": [{"nbt": "minigames[{id:\"race\"}].name_fr","storage": "switch:main","interpret": true},""]},"] ",{"text": "Bateau 2/2","color": "#00E5FF"}]}

execute if score @s switch.trigger.shop matches 9060 if score #success switch.data matches 1.. run tellraw @s[scores={switch.lang=0}] {"text":"Bateau en chêne pâle acheté et équipé !","color":"#2EFF8B"}
execute if score @s switch.trigger.shop matches 9060 if score #success switch.data matches 0 run tellraw @s[scores={switch.lang=0}] {"text":"Vous n'avez pas assez d'argent pour Bateau en chêne pâle !","color":"#FF3347"}
execute if score @s switch.trigger.shop matches 109060 if score #success switch.data matches 1.. run tellraw @s[scores={switch.lang=0}] {"text":"Bateau en chêne pâle vendu !","color":"#2EFF8B"}
execute if score @s switch.trigger.shop matches 209060 if score #success switch.data matches 1.. run tellraw @s[scores={switch.lang=0}] {"text":"Bateau en chêne pâle équipé !","color":"#2EFF8B"}
execute if score @s switch.race.boat matches 9 run tellraw @s[scores={switch.lang=0}] [{"text": "✔ Bateau en chêne pâle","color": "#2EFF8B","hover_event": {"action": "show_text","value": {"text": "Équipé","color": "#2EFF8B"}}},{"text": " [-]","color": "#FF3347","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 109060"},"hover_event": {"action": "show_text","value": [{"text": "Vendre pour 400","color": "#FFE60A"},{"nbt": "SapphireFR","storage": "switch:main","interpret": true}]}}]
execute unless score @s switch.race.boat matches 9 if score @s switch.race.boat.pale_oak matches 1 run tellraw @s[scores={switch.lang=0}] [{"text": "Bateau en chêne pâle","color": "#00E5FF","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 209060"},"hover_event": {"action": "show_text","value": {"text": "Cliquez pour équiper","color": "#FFE60A"}}},{"text": " [-]","color": "#FF3347","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 109060"},"hover_event": {"action": "show_text","value": [{"text": "Vendre pour 400","color": "#FFE60A"},{"nbt": "SapphireFR","storage": "switch:main","interpret": true}]}}]
execute unless score @s switch.race.boat.pale_oak matches 1 run tellraw @s[scores={switch.lang=0}] [{"text": "Bateau en chêne pâle","color": "#AEBBD0"},{"text": " [+]","color": "#2EFF8B","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 9060"},"hover_event": {"action": "show_text","value": [{"text": "Acheter pour 500","color": "#FFE60A"},{"nbt": "SapphireFR","storage": "switch:main","interpret": true}]}}]
tellraw @s[scores={switch.lang=0}] [{"text": "[<] ","color": "#FFA600","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 309006"}},{"text": "[Retour]","color": "#FFA600","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 9000"}}]
# English
tellraw @s[scores={switch.lang=1}] {"text": "[","color": "#FFE60A","extra": [{"text": "","color": "#FFE60A","extra": [{"nbt": "minigames[{id:\"race\"}].name_en","storage": "switch:main","interpret": true}," Cosmetic Shop"]},"] ",{"text": "Boat 2/2","color": "#00E5FF"}]}

execute if score @s switch.trigger.shop matches 9060 if score #success switch.data matches 1.. run tellraw @s[scores={switch.lang=1}] {"text":"Pale Oak Boat bought and worn!","color":"#2EFF8B"}
execute if score @s switch.trigger.shop matches 9060 if score #success switch.data matches 0 run tellraw @s[scores={switch.lang=1}] {"text":"You don't have enough money for Pale Oak Boat!","color":"#FF3347"}
execute if score @s switch.trigger.shop matches 109060 if score #success switch.data matches 1.. run tellraw @s[scores={switch.lang=1}] {"text":"Pale Oak Boat sold!","color":"#2EFF8B"}
execute if score @s switch.trigger.shop matches 209060 if score #success switch.data matches 1.. run tellraw @s[scores={switch.lang=1}] {"text":"Pale Oak Boat worn!","color":"#2EFF8B"}
execute if score @s switch.race.boat matches 9 run tellraw @s[scores={switch.lang=1}] [{"text": "✔ Pale Oak Boat","color": "#2EFF8B","hover_event": {"action": "show_text","value": {"text": "Worn","color": "#2EFF8B"}}},{"text": " [-]","color": "#FF3347","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 109060"},"hover_event": {"action": "show_text","value": [{"text": "Sell for 400","color": "#FFE60A"},{"nbt": "SapphireEN","storage": "switch:main","interpret": true}]}}]
execute unless score @s switch.race.boat matches 9 if score @s switch.race.boat.pale_oak matches 1 run tellraw @s[scores={switch.lang=1}] [{"text": "Pale Oak Boat","color": "#00E5FF","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 209060"},"hover_event": {"action": "show_text","value": {"text": "Click to wear","color": "#FFE60A"}}},{"text": " [-]","color": "#FF3347","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 109060"},"hover_event": {"action": "show_text","value": [{"text": "Sell for 400","color": "#FFE60A"},{"nbt": "SapphireEN","storage": "switch:main","interpret": true}]}}]
execute unless score @s switch.race.boat.pale_oak matches 1 run tellraw @s[scores={switch.lang=1}] [{"text": "Pale Oak Boat","color": "#AEBBD0"},{"text": " [+]","color": "#2EFF8B","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 9060"},"hover_event": {"action": "show_text","value": [{"text": "Buy for 500","color": "#FFE60A"},{"nbt": "SapphireEN","storage": "switch:main","interpret": true}]}}]
tellraw @s[scores={switch.lang=1}] [{"text": "[<] ","color": "#FFA600","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 309006"}},{"text": "[Back]","color": "#FFA600","click_event": {"action": "run_command","command": "/trigger switch.trigger.shop set 9000"}}]
playsound block.note_block.bell ambient @s

