
#> switch:competitive/auction/bids/refuse_leading
#
# @executed	as @a[tag=!detached,sort=random,scores={switch.right_click=1..}] & at @s
#
# @within	switch:competitive/auction/bids/offer
#

scoreboard players set @s switch.competitive.note 30
execute if score @s switch.lang matches 0 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Votre groupe a déjà la meilleure offre"]}]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "✘ ", "color": "#FF3347", "extra": [{"text": "", "color": "#E4ECF7", "extra": ["Your group already has the best bid"]}]}
playsound minecraft:block.note_block.bass ambient @s ~ ~ ~ 0.7 0.7

