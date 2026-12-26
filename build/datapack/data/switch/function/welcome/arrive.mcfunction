
#> switch:welcome/arrive
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/journey/tick
#			switch:welcome/enter
#

scoreboard players operation @s switch.lang = @s switch.welcome.language
scoreboard players remove @s switch.lang 10
scoreboard players reset @s switch.welcome
scoreboard players reset @s switch.welcome.language

function #cinemalya:v1/stop {with:{restore:false}}
function switch:welcome/choice/clear
function switch:welcome/remove_effects
effect clear @s invisibility
function switch:utils/reset_attributes
function switch:player/trigger/reset
team leave @s
title @s actionbar ""
title @s reset
gamemode adventure @s

# The tutorial for a new player, the lobby for whoever has done it already
execute unless score @s switch.id matches 1.. run function switch:player/set_id
execute in minecraft:overworld unless entity @s[team=switch.tutorial] run tp @s 0 69.69 0 0 0
scoreboard players operation @s switch.reconnect = #score switch.reconnect
function switch:player/joined

posteffect add @s switch:welcome/wake
schedule function switch:welcome/awake 20t append

