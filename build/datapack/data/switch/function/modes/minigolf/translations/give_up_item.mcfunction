
#> switch:modes/minigolf/translations/give_up_item
#
# @executed	as @a[tag=!...,scores={switch.alive=1}]
#
# @within	switch:modes/minigolf/turn/offer_give_up
#

execute if score @s switch.lang matches 0 run item modify entity @s hotbar.8 {type:"minecraft:set_components",components:{custom_data:{exit_golf_ball:0b,switch:{give_up:1b}},lore:[{text:"Votre groupe continue sans vous",color:"#D5DCE6",italic:false}]}}
execute if score @s switch.lang matches 1 run item modify entity @s hotbar.8 {type:"minecraft:set_components",components:{custom_data:{exit_golf_ball:0b,switch:{give_up:1b}},lore:[{text:"Your group plays on without you",color:"#D5DCE6",italic:false}]}}

