
#> switch:welcome/journey/tick
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/player
#

execute if score @s switch.welcome matches 1826.. run return run function switch:welcome/arrive
execute if score @s switch.welcome matches 1819 if score #welcome_landed switch.data matches 1 run scoreboard players remove @s switch.welcome 1
gamerule minecraft:spectators_generate_chunks false
function switch:welcome/journey/moment
function switch:welcome/journey/travel
execute if score @s switch.welcome matches ..1818 at @s run function switch:welcome/journey/watch
gamerule minecraft:spectators_generate_chunks true

