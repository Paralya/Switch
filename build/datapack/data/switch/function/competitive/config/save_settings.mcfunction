
#> switch:competitive/config/save_settings
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

scoreboard players operation #digit switch.competitive = #value switch.competitive
scoreboard players operation #digit switch.competitive %= #10 switch.data
scoreboard players operation #value switch.competitive /= #10 switch.data
execute if score #digit switch.competitive matches 0 run data modify storage switch:competitive config.settings.size set value 1
execute if score #digit switch.competitive matches 1 run data modify storage switch:competitive config.settings.size set value 2
execute if score #digit switch.competitive matches 2 run data modify storage switch:competitive config.settings.size set value 3
execute if score #digit switch.competitive matches 3 run data modify storage switch:competitive config.settings.size set value 4
execute if score #digit switch.competitive matches 4 run data modify storage switch:competitive config.settings.size set value 5
execute if score #digit switch.competitive matches 5 run data modify storage switch:competitive config.settings.size set value 6
scoreboard players operation #digit switch.competitive = #value switch.competitive
scoreboard players operation #digit switch.competitive %= #10 switch.data
scoreboard players operation #value switch.competitive /= #10 switch.data
execute if score #digit switch.competitive matches 0 run data modify storage switch:competitive config.settings.options set value 2
execute if score #digit switch.competitive matches 1 run data modify storage switch:competitive config.settings.options set value 3
execute if score #digit switch.competitive matches 2 run data modify storage switch:competitive config.settings.options set value 4
execute if score #digit switch.competitive matches 3 run data modify storage switch:competitive config.settings.options set value 5
execute if score #digit switch.competitive matches 4 run data modify storage switch:competitive config.settings.options set value 6
execute if score #digit switch.competitive matches 5 run data modify storage switch:competitive config.settings.options set value 7
scoreboard players operation #digit switch.competitive = #value switch.competitive
scoreboard players operation #digit switch.competitive %= #10 switch.data
scoreboard players operation #value switch.competitive /= #10 switch.data
execute if score #digit switch.competitive matches 0 run data modify storage switch:competitive config.settings.vote set value 15
execute if score #digit switch.competitive matches 1 run data modify storage switch:competitive config.settings.vote set value 20
execute if score #digit switch.competitive matches 2 run data modify storage switch:competitive config.settings.vote set value 30
execute if score #digit switch.competitive matches 3 run data modify storage switch:competitive config.settings.vote set value 45
execute if score #digit switch.competitive matches 4 run data modify storage switch:competitive config.settings.vote set value 60
scoreboard players operation #digit switch.competitive = #value switch.competitive
scoreboard players operation #digit switch.competitive %= #10 switch.data
scoreboard players operation #value switch.competitive /= #10 switch.data
execute if score #digit switch.competitive matches 0 run data modify storage switch:competitive config.settings.duration set value 30
execute if score #digit switch.competitive matches 1 run data modify storage switch:competitive config.settings.duration set value 45
execute if score #digit switch.competitive matches 2 run data modify storage switch:competitive config.settings.duration set value 60
execute if score #digit switch.competitive matches 3 run data modify storage switch:competitive config.settings.duration set value 90
execute if score #digit switch.competitive matches 4 run data modify storage switch:competitive config.settings.duration set value 120
execute if score #digit switch.competitive matches 5 run data modify storage switch:competitive config.settings.duration set value 150
execute if score #digit switch.competitive matches 6 run data modify storage switch:competitive config.settings.duration set value 180
execute if score #digit switch.competitive matches 7 run data modify storage switch:competitive config.settings.duration set value 210
execute if score #digit switch.competitive matches 8 run data modify storage switch:competitive config.settings.duration set value 240
execute if score #digit switch.competitive matches 9 run data modify storage switch:competitive config.settings.duration set value 300
function switch:competitive/config/read
execute if score #state switch.competitive matches 1 run function switch:competitive/banners/update
execute if score #state switch.competitive matches 1 as @a[tag=!detached] run function switch:competitive/banners/give
function switch:competitive/dialog/home/main

