
#> switch:welcome/choice/wait
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/tick
#

function switch:welcome/choice/count
execute unless score #welcome_wait switch.data matches 1..113 run return run function switch:welcome/choice/leave
execute if score @s switch.welcome.language matches 10 run return run function switch:welcome/choice/wait/10
function switch:welcome/choice/wait/11

