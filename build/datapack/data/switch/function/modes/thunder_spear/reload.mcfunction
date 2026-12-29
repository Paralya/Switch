
#> switch:modes/thunder_spear/reload
#
# @executed	as @a[tag=!detached,gamemode=survival]
#
# @within	switch:modes/thunder_spear/tick [ as @a[tag=!detached,gamemode=survival] ]
#

scoreboard players set #empty switch.data 0
execute if items entity @s container.* crossbow[!custom_data,charged_projectiles=[]] run scoreboard players set #empty switch.data 1
execute if items entity @s weapon.offhand crossbow[!custom_data,charged_projectiles=[]] run scoreboard players set #empty switch.data 1

# Take the gauge off as soon as the crossbow is loaded
execute if score #empty switch.data matches 0 if score @s switch.temp.reload matches 1.. run title @s actionbar ""
execute if score #empty switch.data matches 0 run return run scoreboard players set @s switch.temp.reload 0

scoreboard players add @s switch.temp.reload 1
execute if score @s switch.temp.reload matches 40.. if items entity @s hotbar.0 crossbow[!custom_data,charged_projectiles=[]] run item replace entity @s hotbar.0 with crossbow[charged_projectiles=[{id:"minecraft:arrow"}]]
execute if score @s switch.temp.reload matches 40.. if items entity @s hotbar.1 crossbow[!custom_data,charged_projectiles=[]] run item replace entity @s hotbar.1 with crossbow[charged_projectiles=[{id:"minecraft:arrow"}]]
execute if score @s switch.temp.reload matches 40.. if items entity @s weapon.offhand crossbow[!custom_data,charged_projectiles=[]] run item replace entity @s weapon.offhand with crossbow[charged_projectiles=[{id:"minecraft:arrow"}]]
execute if score @s switch.temp.reload matches ..1 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 2..2 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 3..3 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 4..5 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 6..6 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 7..7 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 8..9 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 10..10 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 11..11 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 12..13 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 14..14 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 15..15 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 16..17 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 18..18 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 19..19 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 20..21 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 22..22 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 23..23 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 24..25 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 26..26 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 27..27 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 28..29 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 30..30 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 31..31 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 32..33 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 34..34 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 35..35 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 36..37 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 38..38 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}
execute if score @s switch.temp.reload matches 39..39 run return run title @s actionbar {"text":"","font":"mgs:gauge","color":"#c77e36","shadow_color":0}

