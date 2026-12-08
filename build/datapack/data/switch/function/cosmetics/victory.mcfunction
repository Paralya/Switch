
#> switch:cosmetics/victory
#
# @executed	at @s
#
# @within	switch:modes/_common/process_end/stage [ at @s ]
#

data modify storage switch:temp firework set value {life:20,shape:"burst",colors:[I;255],fade:[I;]}
execute if score @s switch.cosmetics.victory_color matches 0 run data modify storage switch:temp firework.colors set value [I;255]
execute if score @s switch.cosmetics.victory_color matches 1 run data modify storage switch:temp firework.colors set value [I;11743532]
execute if score @s switch.cosmetics.victory_color matches 2 run data modify storage switch:temp firework.colors set value [I;15435844]
execute if score @s switch.cosmetics.victory_color matches 3 run data modify storage switch:temp firework.colors set value [I;14602026]
execute if score @s switch.cosmetics.victory_color matches 4 run data modify storage switch:temp firework.colors set value [I;4312372]
execute if score @s switch.cosmetics.victory_color matches 5 run data modify storage switch:temp firework.colors set value [I;2651799]
execute if score @s switch.cosmetics.victory_color matches 6 run data modify storage switch:temp firework.colors set value [I;6719955]
execute if score @s switch.cosmetics.victory_color matches 7 run data modify storage switch:temp firework.colors set value [I;8073150]
execute if score @s switch.cosmetics.victory_color matches 8 run data modify storage switch:temp firework.colors set value [I;12801229]
execute if score @s switch.cosmetics.victory_color matches 9 run data modify storage switch:temp firework.colors set value [I;14188952]
execute if score @s switch.cosmetics.victory_color matches 10 run data modify storage switch:temp firework.colors set value [I;15790320]
execute if score @s switch.cosmetics.victory_color matches 11 run data modify storage switch:temp firework.colors set value [I;2437522,15790320,11743532]
execute if score @s switch.cosmetics.victory_color matches 12 run data modify storage switch:temp firework.colors set value [I;11743532,15435844,14602026,4312372,6719955,8073150]
execute if score @s switch.cosmetics.victory_shape matches 0 run data modify storage switch:temp firework merge value {shape:"burst",fade:[I;]}
execute if score @s switch.cosmetics.victory_shape matches 1 run data modify storage switch:temp firework merge value {shape:"small_ball",fade:[I;]}
execute if score @s switch.cosmetics.victory_shape matches 2 run data modify storage switch:temp firework merge value {shape:"star",fade:[I;]}
execute if score @s switch.cosmetics.victory_shape matches 3 run data modify storage switch:temp firework merge value {shape:"creeper",fade:[I;]}
execute if score @s switch.cosmetics.victory_shape matches 4.. run data modify storage switch:temp firework merge value {shape:"star",fade:[I;15790320]}
function switch:modes/_common/firework_summon with storage switch:temp firework
data modify storage switch:temp firework.life set value 30
function switch:modes/_common/firework_summon with storage switch:temp firework
data modify storage switch:temp firework.life set value 40
function switch:modes/_common/firework_summon with storage switch:temp firework

