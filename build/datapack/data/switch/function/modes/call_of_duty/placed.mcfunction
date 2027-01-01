
#> switch:modes/call_of_duty/placed
#
# @within	#mgs:multiplayer/on_players_placed
#

execute unless score #cod_playing switch.data matches 1 run return fail
data remove storage switch:maps intro_spots
execute as @a[tag=!detached] run function switch:maps/intro_spot/remember
function switch:modes/call_of_duty/intro with storage switch:main

