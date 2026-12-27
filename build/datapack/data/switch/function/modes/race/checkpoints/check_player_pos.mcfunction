
#> switch:modes/race/checkpoints/check_player_pos
#
# @executed	as @a[tag=!detached,gamemode=!spectator,distance=..20,predicate=switch:has_same_checkpoint]
#
# @within	switch:modes/race/checkpoints/tick [ as @a[tag=!detached,gamemode=!spectator,distance=..20,predicate=switch:has_same_checkpoint] ]
#

data modify storage switch:main player_pos set from entity @s Pos
execute store result score #px switch.data run data get storage switch:main player_pos[0]
execute store result score #py switch.data run data get storage switch:main player_pos[1]
execute store result score #pz switch.data run data get storage switch:main player_pos[2]

scoreboard players operation #px switch.data -= #x switch.data
scoreboard players operation #py switch.data -= #y switch.data
scoreboard players operation #pz switch.data -= #z switch.data
execute if score #px switch.data matches ..-1 run scoreboard players operation #px switch.data *= #-1 switch.data
execute if score #py switch.data matches ..-1 run scoreboard players operation #py switch.data *= #-1 switch.data
execute if score #pz switch.data matches ..-1 run scoreboard players operation #pz switch.data *= #-1 switch.data

execute if score #px switch.data <= #dx switch.data if score #py switch.data <= #dy switch.data if score #pz switch.data <= #dz switch.data run function switch:modes/race/checkpoints/player_in

function switch:modes/race/translations/checkpoints_check_player_pos

