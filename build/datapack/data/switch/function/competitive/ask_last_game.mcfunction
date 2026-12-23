
#> switch:competitive/ask_last_game
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

dialog clear @s
execute unless score #state switch.competitive matches 2 run return fail
scoreboard players set #last_game switch.competitive 1
execute if score #auction switch.competitive matches 1.. run return run function switch:competitive/finish
execute if score #engine_state switch.data matches 2 unless score #voting_timer switch.data matches -1 run return run function switch:competitive/finish
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "C'est la dernière partie de la session !"]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "This is the last game of the session!"]

