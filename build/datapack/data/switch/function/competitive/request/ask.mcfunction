
#> switch:competitive/request/ask
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/banners/click
#

execute if score @s switch.competitive.ask matches 1.. run return run function switch:competitive/banners/deny
execute store result storage switch:competitive temp.id int 1 run scoreboard players get @s switch.id
execute store result storage switch:competitive temp.group int 1 run scoreboard players get #group switch.competitive
scoreboard players set #refused switch.competitive 0
function switch:competitive/request/find_refusal with storage switch:competitive temp
execute if score #refused switch.competitive matches 1.. run return run function switch:competitive/request/already_refused

scoreboard players operation @s switch.competitive.ask = #group switch.competitive
scoreboard players set @s switch.competitive.ask_ticks 400
function switch:competitive/name
scoreboard players operation #trigger switch.competitive = @s switch.id
execute store result storage switch:competitive temp.accept int 1 run scoreboard players add #trigger switch.competitive 100000
scoreboard players operation #trigger switch.competitive = @s switch.id
execute store result storage switch:competitive temp.refuse int 1 run scoreboard players add #trigger switch.competitive 400000
function switch:competitive/request/send with storage switch:competitive temp
playsound block.note_block.bell ambient @s
function switch:competitive/banners/draw

