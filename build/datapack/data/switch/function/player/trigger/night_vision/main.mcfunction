
#> switch:player/trigger/night_vision/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/main
#

# Toggle night vision, whose removal fails when the player has none
execute store success score #success switch.data run effect clear @s night_vision
execute if score #success switch.data matches 0 run effect give @s night_vision infinite 255 true
scoreboard players set @s switch.trigger.night_vision 0

