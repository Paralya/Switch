
#> switch:suggestions/refuse_empty
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/refuse
#

tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Écrivez votre idée dans le livre avant de le signer"]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Write your idea in the book before you sign it"]

