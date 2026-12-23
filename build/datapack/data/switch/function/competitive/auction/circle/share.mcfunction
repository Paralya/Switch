
#> switch:competitive/auction/circle/share
#
# @executed	in switch:game
#
# @within	switch:competitive/auction/circle/gather
#			switch:competitive/auction/circle/stand
#

# #around players share the circle, #spot being the rank of the next one
scoreboard players set #spot switch.competitive 0
scoreboard players operation #around switch.competitive = #standing switch.competitive
scoreboard players operation #around switch.competitive < #32 switch.data
scoreboard players operation #standing switch.competitive -= #around switch.competitive

