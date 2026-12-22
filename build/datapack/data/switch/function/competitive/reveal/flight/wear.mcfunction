
#> switch:competitive/reveal/flight/wear
#
# @executed	in switch:competitive
#
# @within	switch:competitive/reveal/flight/throw_0
#

tag @s add switch.reveal.flown
data modify entity @e[type=item_display,tag=switch.reveal.new,limit=1] item set value {id:"minecraft:player_head"}
item modify entity @e[type=item_display,tag=switch.reveal.new,limit=1] contents {type:"minecraft:fill_player_head",entity:"this"}

