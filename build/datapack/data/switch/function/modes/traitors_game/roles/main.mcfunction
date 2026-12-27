
#> switch:modes/traitors_game/roles/main
#
# @executed	as @a[tag=!detached,sort=random] & at @s
#
# @within	switch:modes/traitors_game/start [ as @a[tag=!detached,sort=random] & at @s ]
#

tag @s add switch.temp
tag @s remove switch.solitaire
tag @s remove switch.floupy

# Role selection (1 = inspecteur, 2 = innocent, 3 & 4 = ninja, 5 = traitor, 6 = big traitor)
scoreboard players add #next_player_id switch.data 1
scoreboard players add #next_role switch.data 1
execute if score #next_player_id switch.data matches 21.. run function switch:modes/traitors_game/roles/big_game
# Inspecteur
execute if score #next_role switch.data matches 1 run team join switch.temp.inspector @s
execute if score #next_role switch.data matches 1 run scoreboard players set @s switch.temp.role 1
execute if score #next_role switch.data matches 1 run attribute @s max_health base set 16
execute if score #next_role switch.data matches 1 run item replace entity @s {type:"minecraft:limit_slots",limit:1,slot_source:{type:"minecraft:filtered",slot_source:[{type:"minecraft:slot_range",slots:"hotbar.0"},{type:"minecraft:slot_range",slots:"hotbar.1"},{type:"minecraft:slot_range",slots:"hotbar.2"},{type:"minecraft:slot_range",slots:"hotbar.3"},{type:"minecraft:slot_range",slots:"hotbar.4"},{type:"minecraft:slot_range",slots:"hotbar.5"},{type:"minecraft:slot_range",slots:"hotbar.6"},{type:"minecraft:slot_range",slots:"hotbar.7"},{type:"minecraft:slot_range",slots:"hotbar.8"},{type:"minecraft:slot_range",slots:"weapon.offhand"}],item_filter:{items:"minecraft:bow"}}} with bow[enchantments={power:2},attribute_modifiers=[{type:"movement_speed",slot:"mainhand",id:"switch.movement_speed",amount:0.16,operation:"add_multiplied_total"},{type:"movement_speed",slot:"offhand",id:"switch.movement_speed",amount:0.16,operation:"add_multiplied_total"}]]
# Traitre
execute if score #next_role switch.data matches 2 run scoreboard players set @s switch.temp.role 5
# Ninja
execute if score #next_role switch.data matches 3 run scoreboard players set @s switch.temp.role 3
execute if score #next_role switch.data matches 3 run attribute @s movement_speed base set 0.115
# Traitre
execute if score #next_role switch.data matches 4 run scoreboard players set @s switch.temp.role 5
# Innocents (but first is Floupy if scenario)
execute if score #next_role switch.data matches 5..6 run scoreboard players set @s switch.temp.role 2
execute if score #next_role switch.data matches 5 if score #sc_floupy switch.data matches 1 run function switch:modes/traitors_game/random_items
execute if score #next_role switch.data matches 5 if score #sc_floupy switch.data matches 1 run scoreboard players set @s switch.temp.role 7
execute if score #next_role switch.data matches 5 if score #sc_floupy switch.data matches 1 run tag @s add switch.floupy
# Gros Traitre
execute if score #next_role switch.data matches 7 run scoreboard players set @s switch.temp.role 6
execute if score #next_role switch.data matches 7 run attribute @s max_health base set 30
# Innocents
execute if score #next_role switch.data matches 8..9 run scoreboard players set @s switch.temp.role 2
# Traitre
execute if score #next_role switch.data matches 10 run scoreboard players set @s switch.temp.role 5
# Innocent
execute if score #next_role switch.data matches 11 run scoreboard players set @s switch.temp.role 2
# Traitre
execute if score #next_role switch.data matches 12 run scoreboard players set @s switch.temp.role 5
# Innocent
execute if score #next_role switch.data matches 13 run scoreboard players set @s switch.temp.role 2
# Traitre
execute if score #next_role switch.data matches 14 run scoreboard players set @s switch.temp.role 5

# Reroll at 7
execute if score #next_role switch.data matches 14 run scoreboard players set #next_role switch.data 7

## Linked marker for offline players
function switch:utils/read_profile
summon marker 0 11 0 {Tags:["switch.temp.player","switch.new"]}
scoreboard players operation #player_id switch.id = @s switch.id
execute as @e[tag=switch.new] run function switch:modes/traitors_game/roles/marker

tag @s remove switch.temp

