
#> switch:maps/survival/sudoku_craft/intro_spread
#
# @executed	in switch:game
#
# @within	switch:maps/intro_spread
#

execute in switch:game positioned -1982.21 154.27 -7972.39 rotated 317.0 -0.99 run function #cinemalya:v1/intro {with:{selector:"@a[tag=!detached]",display_time:195,duration:50,arc_height:20.0,title:"Sudoku Craft",subtitle:"Oraclette, Shazin, Kchouky (Survisland)",particle:"minecraft:glow"}}
posteffect add @a[tag=!detached] switch:intro/bars

