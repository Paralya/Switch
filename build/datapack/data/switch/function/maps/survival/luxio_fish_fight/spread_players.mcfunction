
#> switch:maps/survival/luxio_fish_fight/spread_players
#
# @executed	as @e[type=marker,tag=switch.selected_map] & at @s
#
# @within	switch:maps/survival/luxio_fish_fight/teleport_players
#

execute store success score #spread_found switch.data in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @a[tag=!detached]

# A search that finds nothing takes a long time, and the next ones would find nothing either
execute if score #spread_found switch.data matches 0 run return fail

## Assurance commands

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

execute as @a[tag=!detached] at @s if entity @s[y=100,dy=-1] in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-2 ~ barrier in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s
execute as @a[tag=!detached] at @s if block ~ ~-1 ~ #switch:not_spreadplayers in switch:game run spreadplayers -9972 -11972 0 27 under 126 false @s

