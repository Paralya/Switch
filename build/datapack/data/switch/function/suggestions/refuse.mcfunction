
#> switch:suggestions/refuse
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/sign
#

playsound entity.villager.no ambient @s
execute if score #written switch.data matches 0 run return run function switch:suggestions/refuse_empty
execute if data storage switch:suggestions temp.pages[10] run return run function switch:suggestions/refuse_long
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Vous avez déjà 5 suggestions en attente, votre texte est gardé dans le livre"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "You already have 5 suggestions waiting, your text is kept in the book"]

