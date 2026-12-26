
#> switch:welcome/player
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/tick
#

execute unless score @s switch.reconnect = #score switch.reconnect run scoreboard players reset @s switch.welcome
execute unless score @s switch.welcome matches -600.. run return run function switch:welcome/enter
scoreboard players set #welcome_open switch.data 140
scoreboard players add @s switch.welcome 1

# A death takes the invisibility away
execute if score #tick switch.data matches 5 run effect give @s invisibility infinite 0 true
execute if score #tick switch.data matches 5 run stopsound @s music
execute unless score @s switch.welcome matches 1000..1687 run scoreboard players add #players_in_lobby switch.data 1

execute if score @s switch.welcome matches ..999 run return run function switch:welcome/choice/tick
function switch:welcome/journey/tick

