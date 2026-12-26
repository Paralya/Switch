
#> switch:welcome/close
#
# @within	switch:welcome/tick
#

kill @e[tag=switch.welcome.actor]
kill @e[tag=switch.welcome.prop]
execute in minecraft:overworld run forceload remove -16 -64 15 -33
execute unless score #rg_bombardement switch.data matches 1.. run function switch:welcome/settle/bombardement
execute unless score #rg_spleef_1 switch.data matches 1.. run function switch:welcome/settle/spleef_1
execute unless score #rg_gay_shooter switch.data matches 1.. run function switch:welcome/settle/gay_shooter
execute unless score #rg_traitor_original switch.data matches 1.. run function switch:welcome/settle/traitor_original
execute unless score #rg_pillars_of_fortune switch.data matches 1.. run function switch:welcome/settle/pillars_of_fortune
execute unless score #rg_ancienne_egypte_2013 switch.data matches 1.. run function switch:welcome/settle/ancienne_egypte_2013

