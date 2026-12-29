
#> switch:prestige/stage/relic
#
# @executed	positioned ~0 ~ ~ & rotated 0 0 & as @a[tag=switch.prestige.hero,scores={switch.prestige.slot=1},limit=1]
#
# @within	switch:prestige/stage/set_down with storage switch:prestige relic
#
# @args		height (double)
#			icon (string)
#			yaw (double)
#			slot (int)
#

$summon item_display ~ ~$(height) ~ {Tags:["switch.prestige.stage","switch.prestige.relic"],Rotation:[0f,0f],teleport_duration:2,view_range:8f,width:40f,height:40f,brightness:{sky:15,block:15},item:{id:"stone",count:1,components:{"minecraft:item_model":"$(icon)"}},transformation:{translation:[0f,0f,0f],scale:[0f,0f,0f],left_rotation:[0f,0f,0f,1f],right_rotation:[0f,0f,0f,1f]}}
$execute positioned ~ ~$(height) ~ as @e[type=item_display,tag=switch.prestige.relic,distance=..0.01] unless score @s switch.data matches 0.. run rotate @s ~$(yaw) ~
$execute positioned ~ ~$(height) ~ as @e[type=item_display,tag=switch.prestige.relic,distance=..0.01] unless score @s switch.data matches 0.. run scoreboard players set @s switch.data $(slot)

