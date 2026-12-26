
#> switch:welcome/journey/tick
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/player
#

execute if score @s switch.welcome matches 1826.. run return run function switch:welcome/arrive
function switch:welcome/journey/moment
execute if score @s switch.welcome matches ..1818 at @s run function switch:welcome/journey/follow

