
#> switch:competitive/auction/start
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/intermission
#

scoreboard players set #since_auction switch.competitive 0
execute unless data storage switch:competitive auction_bag[0] run data modify storage switch:competitive auction_bag set value [0, 1, 2, 3, 4]
execute store result score #modulo_rand switch.data if data storage switch:competitive auction_bag[]
function switch:utils/get_random/main
scoreboard players operation #bag_rank switch.competitive = #random switch.data
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #random switch.data
function switch:competitive/auction/draw with storage switch:competitive temp
execute if score #lot switch.competitive matches 0 run data modify storage switch:competitive auction.object set value {"fr": "Collier d'immunité", "en": "Immunity necklace", "color": "#F4E3B8", "label_fr": {"text": "Collier d'immunité", "color": "#F4E3B8"}, "label_en": {"text": "Immunity necklace", "color": "#F4E3B8"}, "effect_fr": {"text": "Annule tous les votes d'un jeu", "color": "#E4ECF7"}, "effect_en": {"text": "Cancels every vote of a game", "color": "#E4ECF7"}}
execute if score #lot switch.competitive matches 1 run data modify storage switch:competitive auction.object set value {"fr": "Vol", "en": "Theft", "color": "#8CF03C", "label_fr": {"text": "Vol", "color": "#8CF03C"}, "label_en": {"text": "Theft", "color": "#8CF03C"}, "effect_fr": {"text": "Prend 10 points à un autre groupe", "color": "#E4ECF7"}, "effect_en": {"text": "Takes 10 points from another group", "color": "#E4ECF7"}}
execute if score #lot switch.competitive matches 2 run data modify storage switch:competitive auction.object set value {"fr": "Malédiction", "en": "Curse", "color": "#B56BFF", "label_fr": {"text": "Malédiction", "color": "#B56BFF"}, "label_en": {"text": "Curse", "color": "#B56BFF"}, "effect_fr": {"text": "-2 points par défaite d'un groupe, 3 parties", "color": "#E4ECF7"}, "effect_en": {"text": "-2 points per loss of a group, 3 games", "color": "#E4ECF7"}}
execute if score #lot switch.competitive matches 3 run data modify storage switch:competitive auction.object set value {"fr": "Bénédiction", "en": "Blessing", "color": "#FFE04A", "label_fr": {"text": "Bénédiction", "color": "#FFE04A"}, "label_en": {"text": "Blessing", "color": "#FFE04A"}, "effect_fr": {"text": "Vos points x1.5 pendant 3 parties", "color": "#E4ECF7"}, "effect_en": {"text": "Your points x1.5 for 3 games", "color": "#E4ECF7"}}
execute if score #lot switch.competitive matches 4 run data modify storage switch:competitive auction.object set value {"fr": "Coup d'État", "en": "Coup d'État", "color": "#FF4D5E", "label_fr": {"text": "Coup d'État", "color": "#FF4D5E"}, "label_en": {"text": "Coup d'État", "color": "#FF4D5E"}, "effect_fr": {"text": "Battez le boss, choisissez le prochain jeu", "color": "#E4ECF7"}, "effect_en": {"text": "Beat the boss, choose the next game", "color": "#E4ECF7"}}

scoreboard players set #auction switch.competitive 1
function switch:competitive/auction/opening/start

