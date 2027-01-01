
#> switch:modes/sus_ouistiti/highest_player
#
# @within	switch:modes/sus_ouistiti/second
#

execute as @a[tag=!detached,gamemode=adventure] store result score @s switch.temp.height run data get entity @s Pos[1]
scoreboard players set #sus_ouistiti_top switch.data 0
scoreboard players operation #sus_ouistiti_top switch.data > @a[tag=!detached,gamemode=adventure] switch.temp.height
scoreboard players set #sus_ouistiti_at_top switch.data 0
execute as @a[tag=!detached,gamemode=adventure] if score @s switch.temp.height = #sus_ouistiti_top switch.data run scoreboard players add #sus_ouistiti_at_top switch.data 1

# Two players on the same block reset everyone
execute as @a[tag=!detached,gamemode=adventure] unless score @s switch.temp.height = #sus_ouistiti_top switch.data run scoreboard players set @s switch.temp.top_seconds 0
execute if score #sus_ouistiti_at_top switch.data matches 2.. run scoreboard players set @a[tag=!detached,gamemode=adventure] switch.temp.top_seconds 0
execute if score #sus_ouistiti_at_top switch.data matches 1 as @a[tag=!detached,gamemode=adventure] if score @s switch.temp.height = #sus_ouistiti_top switch.data run scoreboard players add @s switch.temp.top_seconds 1
execute unless score #test_mode switch.data matches 1 run advancement grant @a[tag=!detached,gamemode=adventure,scores={switch.temp.top_seconds=30..}] only switch:visible/111

