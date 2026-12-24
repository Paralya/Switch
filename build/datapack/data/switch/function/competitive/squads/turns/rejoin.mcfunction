
#> switch:competitive/squads/turns/rejoin
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:engine/signals/joined
#

execute if data storage switch:main {current_game:"minigolf"} run tag @s add switch.watcher
execute if data storage switch:main {current_game:"race"} run tag @s add switch.watcher

