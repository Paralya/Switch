
#> switch:prestige/ask
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:prestige/menu
#

tag @s add switch.prestige.pending

# Without a game to wait for, the ceremony starts on the next tick and needs no announcement
execute if score #engine_state switch.data matches 0 run return 1
function switch:prestige/read
function switch:prestige/translations/ask
execute as @a[scores={switch.lang=0..}] at @s run playsound minecraft:block.beacon.power_select ambient @s ~ ~ ~ 0.7 0.6
function switch:prestige/menu

