
#> switch:competitive/dialog/players/add_newcomer
#
# @executed	as @a[scores={switch.lang=0..},team=!switch.tutorial]
#
# @within	switch:competitive/dialog/players/main [ as @a[scores={switch.lang=0..},team=!switch.tutorial] ]
#

function switch:competitive/name
data modify storage switch:competitive temp.button set value {color:"green",detail:""}
data modify storage switch:competitive temp.button.name set from storage switch:competitive temp.name
scoreboard players operation #trigger switch.competitive = @s switch.id
execute store result storage switch:competitive temp.button.trigger int 1 run scoreboard players add #trigger switch.competitive 300000
function switch:competitive/dialog/players/add_button with storage switch:competitive temp.button

