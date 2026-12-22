
#> switch:competitive/points/rule/strokes
#
# @within	switch:competitive/points/run_rule
#

# A player who lost their ball holds no stroke
scoreboard players set @a[tag=switch.competitive.player] switch.competitive.key -1000000
execute as @a[tag=switch.competitive.player,scores={golf_ball.shots=1..}] store result score @s switch.competitive.key run scoreboard players get @s golf_ball.shots
execute as @a[tag=switch.competitive.player,scores={golf_ball.shots=1..}] run scoreboard players operation @s switch.competitive.key *= #-1 switch.data
function switch:competitive/points/rank

