
#> switch:modes/call_of_duty/match_end
#
# @within	#mgs:multiplayer/on_game_end
#

execute unless score #cod_playing switch.data matches 1 run return fail
scoreboard players set #cod_playing switch.data 0
scoreboard players set #detect_end switch.data 1

tag @a[tag=!detached,tag=mgs.xp_winner] add switch.winner
execute if score #cod_forfeit switch.data matches 1 run tag @a[tag=!detached,scores={mgs.mp.in_game=1}] add switch.winner
function switch:modes/call_of_duty/translations/match_end

# The class menu, which a player can leave open
dialog clear @a[tag=!detached]

