
#> switch:modes/call_of_duty/start
#
# @executed	as @n[tag=switch.coupdetat] & in switch:game
#
# @within	switch:modes/call_of_duty/calls/start
#

scoreboard players set #detect_end switch.data 0
scoreboard players set #cod_opposed switch.data 0
scoreboard players set #cod_alone switch.data 0
scoreboard players set #cod_forfeit switch.data 0
tag @a remove switch.winner
function switch:maps/choose_map_for {id:"call_of_duty", maps:["hijacked", "highrise", "raid", "lockdown", "city", "underground", "summit", "bayview", "studio", "takeoff", "cargo", "launch", "village", "plaza", "strikezone"]}

data modify storage switch:temp match set value {gamemode:"ffa",players:"@a[tag=!detached]"}
data modify storage switch:temp match.gamemode set from storage switch:main current_variant
data modify storage switch:temp match.map_id set from storage switch:main map
execute store success score #cod_playing switch.data run function #mgs:multiplayer/host/start with storage switch:temp match
execute if score #cod_playing switch.data matches 0 run function switch:modes/call_of_duty/translations/refused
execute if score #cod_playing switch.data matches 0 run scoreboard players set #detect_end switch.data 1

