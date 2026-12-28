
#> switch:modes/protect_the_king/detect_end
#
# @within	switch:modes/protect_the_king/tick
#

function switch:modes/protect_the_king/count_kings

# The last king standing wins with his team
execute if score #kings switch.data matches ..1 run scoreboard players set #protect_the_king_seconds switch.data 100000
execute if score #kings switch.data matches 1 run function switch:modes/_common/recap/show
execute if score #kings switch.data matches 1 if score #red_standing switch.data matches 1 run function switch:modes/protect_the_king/victory {"team": "red", "name": "Red King", "fr": "rouge", "color": "#FF3347"}
execute if score #kings switch.data matches 1 if score #blue_standing switch.data matches 1 run function switch:modes/protect_the_king/victory {"team": "blue", "name": "Blue King", "fr": "bleu", "color": "#2E9BFF"}
execute if score #kings switch.data matches 1 if score #green_standing switch.data matches 1 run function switch:modes/protect_the_king/victory {"team": "green", "name": "Green King", "fr": "vert", "color": "#2EFF8B"}
execute if score #kings switch.data matches 1 if score #yellow_standing switch.data matches 1 run function switch:modes/protect_the_king/victory {"team": "yellow", "name": "Yellow King", "fr": "jaune", "color": "#FFE60A"}

# With other kings left, a king who falls takes his team with him
execute if score #kings switch.data matches 2.. if score #red_king switch.data matches 1 if score #red_standing switch.data matches 0 run function switch:modes/protect_the_king/king_fallen {"team": "red", "name": "Red King", "fr": "rouge", "color": "#FF3347"}
execute if score #kings switch.data matches 2.. if score #blue_king switch.data matches 1 if score #blue_standing switch.data matches 0 run function switch:modes/protect_the_king/king_fallen {"team": "blue", "name": "Blue King", "fr": "bleu", "color": "#2E9BFF"}
execute if score #kings switch.data matches 2.. if score #green_king switch.data matches 1 if score #green_standing switch.data matches 0 run function switch:modes/protect_the_king/king_fallen {"team": "green", "name": "Green King", "fr": "vert", "color": "#2EFF8B"}
execute if score #kings switch.data matches 2.. if score #yellow_king switch.data matches 1 if score #yellow_standing switch.data matches 0 run function switch:modes/protect_the_king/king_fallen {"team": "yellow", "name": "Yellow King", "fr": "jaune", "color": "#FFE60A"}

