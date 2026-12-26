
#> switch:modes/_common/flag/score_fireworks
#
# @executed	positioned ~ ~-2 ~
#
# @within	switch:modes/capture_the_flag/score_point
#			switch:modes/rush_the_flag/score_point
#

execute unless score #test_mode switch.data matches 1 if entity @s[tag=switch.blue_flag] run advancement grant @p[tag=switch.has_blue_flag] only switch:visible/33
execute unless score #test_mode switch.data matches 1 if entity @s[tag=switch.red_flag] run advancement grant @p[tag=switch.has_red_flag] only switch:visible/33
execute as @a[tag=!detached] at @s run playsound entity.firework_rocket.blast ambient @s
function switch:sounds/flag/captured

execute if entity @s[tag=switch.blue_flag] run summon firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_trail:true,has_twinkle:true,colors:[I;16711680],fade_colors:[I;16711680]}]}}}}
execute if entity @s[tag=switch.red_flag] run summon firework_rocket ~ ~ ~ {LifeTime:0,FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"burst",has_trail:true,has_twinkle:true,colors:[I;255],fade_colors:[I;255]}]}}}}

# Add point, to the team and to the carrier who brought the flag home
execute if entity @s[tag=switch.blue_flag] run scoreboard players add #red_points switch.data 1
execute if entity @s[tag=switch.red_flag] run scoreboard players add #blue_points switch.data 1
execute if entity @s[tag=switch.blue_flag] run scoreboard players add @p[tag=switch.has_blue_flag] switch.temp.points 1
execute if entity @s[tag=switch.red_flag] run scoreboard players add @p[tag=switch.has_red_flag] switch.temp.points 1

