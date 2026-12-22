
#> switch:competitive/banners/answer
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/banners/tick [ as @a[tag=switch.competitive.moved] & at @s ]
#

tag @s remove switch.competitive.moved
execute as @e[type=item,distance=..8] if items entity @s contents *[custom_data~{switch:{banner:true}}] run kill @s
function switch:competitive/banners/give
scoreboard players operation #group switch.competitive = @s switch.competitive.clicked
execute if score #group switch.competitive matches 1.. run function switch:competitive/banners/click

