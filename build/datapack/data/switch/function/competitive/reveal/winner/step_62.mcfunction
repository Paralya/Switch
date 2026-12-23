
#> switch:competitive/reveal/winner/step_62
#
# @within	switch:competitive/reveal/winner/tick
#

execute in switch:game run summon firework_rocket -4.5 106 -2033 {Tags:["global.ignore.kill"],Life:0,LifeTime:17,FireworksItem:{id:"minecraft:firework_rocket",components:{"minecraft:fireworks":{flight_duration:1,explosions:[{shape:"large_ball",colors:[I;16731550],fade_colors:[I;16777215],has_trail:true,has_twinkle:true}]}}}}
scoreboard players add #reveal_winner_step switch.data 1

