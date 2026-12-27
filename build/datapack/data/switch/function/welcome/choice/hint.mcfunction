
#> switch:welcome/choice/hint
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/tick
#

execute if score @s switch.welcome matches ..6 run return run function switch:welcome/choice/loading
execute if score @s switch.welcome matches ..55 run return run title @s actionbar {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [[""], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
execute if score @s switch.welcome.side matches 10 run return run title @s actionbar {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Français", "color": "#3dc7ff"}, {"text": " : clique pour choisir", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
execute if score @s switch.welcome.side matches 11 run return run title @s actionbar {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "English", "color": "#ffa838"}, {"text": ": click to choose", "color": "#ffffff"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}
title @s actionbar {"translate": "switch.welcome.picture", "fallback": "%1$s", "with": [["", {"text": "Français : regarde à gauche", "color": "#3dc7ff"}, {"text": "   |   ", "color": "#AEBBD0"}, {"text": "English: look right", "color": "#ffa838"}], {"text": "", "font": "switch:welcome/captions", "shadow_color": 0}]}

