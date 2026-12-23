
#> switch:competitive/stalls/answer
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/main
#

scoreboard players set @s switch.competitive.at_stall 0
scoreboard players set @s switch.competitive.note 40
dialog clear @s
execute if data storage switch:competitive temp.notice run return run function switch:competitive/stalls/refuse
execute if score @s switch.lang matches 0 run title @s actionbar {"text": "C'est acheté ! Il reste ", "color": "#2EFF8B", "extra": [{"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " à votre groupe"]}
execute if score @s switch.lang matches 1 run title @s actionbar {"text": "Bought! Your group has ", "color": "#2EFF8B", "extra": [{"score": {"name": "#topaz", "objective": "switch.competitive"}, "color": "#FFE60A"}, {"text": "耡","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0, "bold": false, "hover_event": {"action": "show_text", "value": {"text": "Topaz", "color": "#FFA600"}}}, " left"]}
playsound minecraft:item.bundle.insert ambient @s ~ ~ ~ 0.7 1

# Only the buyer sees what they pay
data modify storage switch:competitive temp.sold set value {x:0d,z:0d}
execute at @s run data modify storage switch:competitive temp.sold.x set from entity @e[tag=switch.competitive.stall.hitbox,sort=nearest,limit=1] Pos[0]
execute at @s run data modify storage switch:competitive temp.sold.z set from entity @e[tag=switch.competitive.stall.hitbox,sort=nearest,limit=1] Pos[2]
execute at @s run function switch:competitive/stalls/pay with storage switch:competitive temp.sold

