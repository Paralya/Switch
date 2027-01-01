
#> switch:modes/_common/pvp_arena/combat_tick
#
# @within	switch:modes/castagne/tick
#			switch:modes/sus_ouistiti/tick
#

## Death system
function switch:utils/on_death_run_function {function:"switch:utils/classic_death"}

# Glowing
execute as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s unless entity @a[tag=!detached,distance=0.001..25,gamemode=!spectator,gamemode=!creative] run effect give @s glowing 2 255 true
execute as @a[tag=!detached,gamemode=!spectator,gamemode=!creative] at @s if entity @a[tag=!detached,distance=0.001..25,gamemode=!spectator,gamemode=!creative] run effect clear @s glowing

