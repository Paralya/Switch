
#> switch:competitive/history/build
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/finish
#

data modify storage switch:competitive recap set value {"fr": {"type": "minecraft:notice", "title": {"text": "Récapitulatif de la session", "color": "#FFA600", "bold": true}, "pause": false, "after_action": "close", "body": [{"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Chaque joueur a la couleur de son groupe", "color": "#D5DCE6"}}], "action": {"label": {"translate": "gui.done"}, "width": 150}}, "en": {"type": "minecraft:notice", "title": {"text": "Recap of the session", "color": "#FFA600", "bold": true}, "pause": false, "after_action": "close", "body": [{"type": "minecraft:plain_message", "width": 400, "contents": {"text": "Each player has the color of their group", "color": "#D5DCE6"}}], "action": {"label": {"translate": "gui.done"}, "width": 150}}}
execute if data storage switch:competitive pending[{refund:0b}] run data modify storage switch:competitive history append value {key:"game",fr:"Dernier vote",en:"Last vote"}
data modify storage switch:competitive history append from storage switch:competitive pending[{refund:0b}]
data modify storage switch:competitive temp.left set from storage switch:competitive history
data remove storage switch:competitive temp.game
execute if data storage switch:competitive temp.left[0] run function switch:competitive/history/next
execute unless data storage switch:competitive recap.fr.body[1] run data modify storage switch:competitive recap.fr.body append value {"type": "minecraft:plain_message", "width": 400, "contents": "Personne n'a rien joué pendant cette session"}
execute unless data storage switch:competitive recap.en.body[1] run data modify storage switch:competitive recap.en.body append value {"type": "minecraft:plain_message", "width": 400, "contents": "Nobody used anything during this session"}

