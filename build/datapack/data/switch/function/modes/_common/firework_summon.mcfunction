
#> switch:modes/_common/firework_summon
#
# @executed	at @s
#
# @within	switch:modes/_common/firework with storage switch:temp firework
#			switch:cosmetics/victory with storage switch:temp firework
#
# @args		life (int)
#			shape (string)
#			colors (list)
#			fade (list)
#

$summon firework_rocket ~ ~1 ~ {LifeTime:$(life),FireworksItem:{id:"minecraft:firework_rocket",count:1,components:{"minecraft:fireworks":{explosions:[{shape:"$(shape)",has_twinkle:true,has_trail:true,colors:$(colors),fade_colors:$(fade)}]}}}}

