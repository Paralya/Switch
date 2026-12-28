
#> switch:modes/pillars_of_fortune/second
#
# @within	switch:modes/pillars_of_fortune/calls/second
#

# Classic timer
scoreboard players add #pillars_of_fortune_seconds switch.data 1
scoreboard players remove #remaining_time switch.data 1
function switch:modes/pillars_of_fortune/xp_bar

# Remove mounts
execute if score #pillars_of_fortune_seconds switch.data matches 1 as @a[tag=!detached,gamemode=survival,predicate=switch:has_vehicle] run ride @s dismount
execute if score #pillars_of_fortune_seconds switch.data matches 1 run kill @e[tag=switch.pillars_of_fortune]

# Give random item every 3 seconds
scoreboard players operation #temp switch.data = #pillars_of_fortune_seconds switch.data
scoreboard players operation #temp switch.data %= #3 switch.data
execute if score #pillars_of_fortune_seconds switch.data matches 1.. if score #temp switch.data matches 0 as @a[tag=!detached,gamemode=survival] run loot give @s loot switch:random/vanilla

# Forbidden effects
effect clear @a[tag=!detached] mining_fatigue

# Everyone glows for the last 5 minutes, given every second as the random items hold milk
execute if score #remaining_time switch.data matches ..300 run effect give @a[tag=!detached,gamemode=survival] glowing infinite 0 true

# Swap players positions every minute after 3 minutes, and give 16 pale oak planks
execute if score #pillars_of_fortune_seconds switch.data matches 180.. run scoreboard players operation #swap switch.data = #pillars_of_fortune_seconds switch.data
execute if score #pillars_of_fortune_seconds switch.data matches 180.. run scoreboard players operation #swap switch.data %= #60 switch.data
execute if score #pillars_of_fortune_seconds switch.data matches 180.. if score #swap switch.data matches 55 run function switch:modes/pillars_of_fortune/swap/start
execute if score #pillars_of_fortune_seconds switch.data matches 180.. if score #swap switch.data matches 55 run give @a[tag=!detached,gamemode=survival] pale_oak_planks 16

# Advancement for the four riders of a happy ghast
execute unless score #test_mode switch.data matches 1 as @a[tag=!detached,gamemode=survival,predicate=switch:has_vehicle] on vehicle if entity @s[type=happy_ghast] run function switch:modes/pillars_of_fortune/carpool

# Title action bar
function switch:modes/_common/compute_mins_secs
function switch:modes/pillars_of_fortune/translations/second

