
#> switch:competitive/request/turn_down
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/request/refuse [ as @a[tag=!detached] ]
#

scoreboard players set #found switch.competitive 1
data modify storage switch:competitive temp.refusal set value {}
execute store result storage switch:competitive temp.refusal.id int 1 run scoreboard players get @s switch.id
execute store result storage switch:competitive temp.refusal.group int 1 run scoreboard players get #group switch.competitive
data modify storage switch:competitive refusals append from storage switch:competitive temp.refusal
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Votre demande est refusée."]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your request is refused."]
execute at @s run function switch:competitive/banners/deny
function switch:competitive/request/end

