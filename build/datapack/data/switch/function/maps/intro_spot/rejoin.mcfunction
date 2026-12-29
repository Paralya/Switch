
#> switch:maps/intro_spot/rejoin
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#

data remove storage switch:temp intro_spot
execute store result storage switch:temp intro_spot.id int 1 run scoreboard players get @s switch.id
function switch:maps/intro_spot/take with storage switch:temp intro_spot
function switch:maps/intro_spot/teleport with storage switch:temp intro_spot
execute if data storage switch:temp intro_spot{gamemode:0} run gamemode survival @s
execute if data storage switch:temp intro_spot{gamemode:1} run gamemode creative @s
execute if data storage switch:temp intro_spot{gamemode:2} run gamemode adventure @s

