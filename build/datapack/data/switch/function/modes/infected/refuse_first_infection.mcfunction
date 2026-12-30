
#> switch:modes/infected/refuse_first_infection
#
# @executed	at @s
#
# @within	switch:modes/infected/tick [ at @s ]
#

scoreboard players set @s switch.temp.dont_want_to_be_infected -1
function switch:modes/infected/translations/refuse_first_infection
execute if score #infected_seconds switch.data matches ..9 run function switch:sounds/vote/cast
execute if score #infected_seconds switch.data matches 10.. run playsound entity.villager.no ambient @s

