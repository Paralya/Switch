
#> switch:modes/infected/translations/refuse_first_infection
#
# @executed	at @s
#
# @within	switch:modes/infected/refuse_first_infection
#

# French
execute if score #infected_seconds switch.data matches ..9 run tellraw @s[scores={switch.lang=0}] [{"text":"C'est noté : vous ne serez pas le premier infecté, sauf si tout le monde refuse !","color":"#2EFF8B"}]
execute if score #infected_seconds switch.data matches 10.. run tellraw @s[scores={switch.lang=0}] [{"text":"Trop tard, le premier infecté est déjà choisi !","color":"#FF3347"}]

# English
execute if score #infected_seconds switch.data matches ..9 run tellraw @s[scores={switch.lang=1}] [{"text":"Got it: you won't be the first infected, unless everyone refuses!","color":"#2EFF8B"}]
execute if score #infected_seconds switch.data matches 10.. run tellraw @s[scores={switch.lang=1}] [{"text":"Too late, the first infected is already chosen!","color":"#FF3347"}]

