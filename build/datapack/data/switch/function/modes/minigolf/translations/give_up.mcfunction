
#> switch:modes/minigolf/translations/give_up
#
# @executed	as the player & at current position
#
# @within	switch:modes/minigolf/turn/give_up
#

# French
tellraw @a[scores={switch.lang=0},tag=!detached] [{"selector":"@s","color":"#FF3347"},{"text":" a abandonné, son groupe continue !"}]

# English
tellraw @a[scores={switch.lang=1},tag=!detached] [{"selector":"@s","color":"#FF3347"},{"text":" gave up, their group plays on!"}]

