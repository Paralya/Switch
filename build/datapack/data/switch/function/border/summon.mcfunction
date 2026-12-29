
#> switch:border/summon
#
# @within	switch:border/raise with storage switch:border area
#
# @args		x (unknown)
#			y (unknown)
#			z (unknown)
#

$execute in switch:game positioned $(x) $(y) $(z) run forceload add ~ ~
$execute in switch:game run summon item_display $(x) $(y) $(z) {Tags:["switch.border"],view_range:16f,width:600f,height:400f,brightness:{sky:15,block:15},item:{id:"minecraft:stone",count:1,components:{"minecraft:item_model":"switch:border","minecraft:custom_model_data":{colors:[16777215]}}},transformation:{left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f],translation:[0f,0f,0f],scale:[0f,0f,0f]},Passengers:[{id:"minecraft:mannequin",Tags:["switch.border"],Invulnerable:true,Silent:true,NoGravity:true,immovable:true,hide_description:true,attributes:[{id:"minecraft:scale",base:0.0625d}],active_effects:[{id:"minecraft:invisibility",duration:-1,show_particles:false}]}]}

