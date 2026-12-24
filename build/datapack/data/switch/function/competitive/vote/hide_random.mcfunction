
#> switch:competitive/vote/hide_random
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/vote/start
#

data modify storage switch:main selections[-1].display_name_fr set value {"text": "Aléatoire", "color": "#FFE60A"}
data modify storage switch:main selections[-1].lore_fr set value ["", {"text": "[Aléatoire]\n", "color": "#FFE60A"}, {"text": "Un jeu tiré au hasard parmi ceux\nqui ne sont pas proposés"}]
data remove storage switch:main selections[-1].mention_fr
data modify storage switch:main selections[-1].display_name_en set value {"text": "Random", "color": "#FFE60A"}
data modify storage switch:main selections[-1].lore_en set value ["", {"text": "[Random]\n", "color": "#FFE60A"}, {"text": "A game drawn at random among\nthe ones not offered"}]
data remove storage switch:main selections[-1].mention_en

