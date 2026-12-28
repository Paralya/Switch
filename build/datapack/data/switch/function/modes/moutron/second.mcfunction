
#> switch:modes/moutron/second
#
# @within	switch:modes/moutron/calls/second
#

# Classic timer
scoreboard players add #moutron_seconds switch.data 1

# Summon sheeps at max speed
execute if score #moutron_seconds switch.data matches -7 run scoreboard players set #next_model switch.data 0
execute if score #moutron_seconds switch.data matches -7 as @a[tag=!detached,gamemode=!spectator] at @s run function switch:modes/moutron/summon_kart
execute if score #moutron_seconds switch.data matches ..-1 run scoreboard players operation @e[tag=shopping_kart.kart] shopping_kart.engine = #default_max_engine shopping_kart.data

# Start countdown
execute if score #moutron_seconds switch.data matches -5..-1 run function switch:sounds/countdown/second
execute if score #moutron_seconds switch.data matches 0 run function switch:sounds/countdown/go
function switch:modes/moutron/translations/second

# Increase markers life_time
execute if score #moutron_seconds switch.data matches 0.. run scoreboard players add #life_time switch.data 3

# XP bar
function switch:modes/moutron/xp_bar

