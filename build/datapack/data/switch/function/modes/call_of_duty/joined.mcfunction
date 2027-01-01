
#> switch:modes/call_of_duty/joined
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:modes/call_of_duty/calls/joined
#

function switch:translations/common/joined_reconnect
execute if score #cod_playing switch.data matches 1 run function #mgs:multiplayer/host/join
execute if score #cod_playing switch.data matches 1 if score @s mgs.mp.in_game matches 1 run return 1

function switch:utils/to_spectator
function switch:modes/call_of_duty/watch with storage switch:main

