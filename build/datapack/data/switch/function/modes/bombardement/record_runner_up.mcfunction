
#> switch:modes/bombardement/record_runner_up
#
# @executed	as @a[tag=!detached,gamemode=!spectator,predicate=switch:touches_water] & at @s
#
# @within	switch:modes/bombardement/death
#

execute unless score #bombardement_ticks switch.data = #bombardement_last_death switch.data run data modify storage switch:temp bombardement_wave set value []
scoreboard players operation #bombardement_last_death switch.data = #bombardement_ticks switch.data
function switch:utils/read_profile
data modify storage switch:temp bombardement_wave append from storage switch:temp profile.name

