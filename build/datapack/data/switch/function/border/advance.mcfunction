
#> switch:border/advance
#
# @within	switch:border/second
#

scoreboard players operation #border_half switch.data -= #border_speed switch.data
scoreboard players operation #border_half switch.data > #border_last switch.data
function switch:border/resize
function switch:border/scale with storage switch:border zone

