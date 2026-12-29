
#> switch:suggestions/give
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/sign
#			switch:player/setup_lobby_jumps
#

data modify storage switch:suggestions given set value {id:0,pages:[]}
execute store result storage switch:suggestions given.id int 1 run scoreboard players get @s switch.id
execute if score @s switch.lang matches 0 run data modify storage switch:suggestions given.pages set value [{raw:"Succès, bug,\najustement... ?\n\n\nMini-jeu : XXXX\n\n\nMon idée :\n"}]
execute if score @s switch.lang matches 1 run data modify storage switch:suggestions given.pages set value [{raw:"Achievement, bug,\ntweak... ?\n\n\nMinigame: XXXX\n\n\nMy idea:\n"}]
function switch:suggestions/take_draft with storage switch:suggestions given
function switch:suggestions/put with storage switch:suggestions given

