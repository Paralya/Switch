
#> switch:modes/spectres_game/recap
#
# @within	switch:modes/spectres_game/detect_end
#

team join switch.temp.spectror @a[scores={switch.temp.spectror=1}]
function switch:modes/_common/recap/show
team join switch.temp.spectre @a[scores={switch.temp.spectror=1}]
execute if score #SPECTROR_GAME switch.data matches 1 unless score #game_state switch.data matches 4 run function switch:modes/spectres_game/translations/spectror_reveal

