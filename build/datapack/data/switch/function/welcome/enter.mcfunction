
#> switch:welcome/enter
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/player
#

execute if score @s switch.welcome.language matches 10..11 run return run function switch:welcome/arrive
execute unless score #welcome_open switch.data matches 1.. run function switch:welcome/open
tag @s add detached
tag @s remove switch.prestige.viewer
team join switch.welcome @s
function switch:welcome/choice/start

