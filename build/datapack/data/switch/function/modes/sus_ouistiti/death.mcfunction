
#> switch:modes/sus_ouistiti/death
#
# @within	string in switch:modes/sus_ouistiti/tick
#

function switch:utils/classic_death
execute unless score #test_mode switch.data matches 1 if score @s switch.last_death matches ..2 at @s if block ~ ~ ~ lava run advancement grant @s only switch:visible/107

