
#> switch:competitive/objects/coup/choose
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/objects/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/objects/main
function switch:competitive/objects/read
execute unless score #own_coup switch.competitive matches 1.. run function switch:competitive/objects/notice/none
execute unless score #own_coup switch.competitive matches 1.. run return run function switch:competitive/objects/main
scoreboard players remove #value switch.competitive 800
execute store result storage switch:competitive temp.rank int 1 run scoreboard players get #value switch.competitive
data remove storage switch:competitive temp.entry
function switch:competitive/config/read_entry with storage switch:competitive temp
execute unless data storage switch:competitive temp.entry run return fail
execute store result score #player_count switch.data if entity @a[tag=!detached]
function switch:competitive/objects/coup/check with storage switch:competitive temp.entry
execute if score #keep switch.data matches 0 run function switch:competitive/objects/notice/unplayable
execute if score #keep switch.data matches 0 run return run function switch:competitive/objects/main
function switch:competitive/objects/coup/start

