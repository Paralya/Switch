
#> switch:modes/protect_the_king/second
#
# @within	switch:modes/protect_the_king/calls/second
#

scoreboard players add #protect_the_king_seconds switch.data 1
execute if score #remaining_time switch.data matches 1.. run scoreboard players remove #remaining_time switch.data 1

execute if score #protect_the_king_seconds switch.data matches 0.. run function switch:modes/protect_the_king/xp_bar
execute if score #protect_the_king_seconds switch.data matches 0.. run effect give @a[tag=!detached,gamemode=!spectator,team=!switch.temp.red,team=!switch.temp.blue,team=!switch.temp.green,team=!switch.temp.yellow] glowing infinite 255 true
execute if score #protect_the_king_seconds switch.data matches 15 run gamerule minecraft:fall_damage true
execute if score #protect_the_king_seconds switch.data matches 5 as @a[tag=!detached,team=switch.temp.red_king] run function switch:engine/role_card/protect_the_king/red_king
execute if score #protect_the_king_seconds switch.data matches 5 as @a[tag=!detached,team=switch.temp.blue_king] run function switch:engine/role_card/protect_the_king/blue_king
execute if score #protect_the_king_seconds switch.data matches 5 as @a[tag=!detached,team=switch.temp.green_king] run function switch:engine/role_card/protect_the_king/green_king
execute if score #protect_the_king_seconds switch.data matches 5 as @a[tag=!detached,team=switch.temp.yellow_king] run function switch:engine/role_card/protect_the_king/yellow_king

# Remaining time
function switch:modes/_common/compute_mins_secs
function switch:translations/common/actionbar_time_pvp19

function switch:border/second

