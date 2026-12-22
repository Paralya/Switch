
#> switch:competitive/shop/prices/fall
#
# @within	switch:competitive/points/capture
#

execute if score #price_curse switch.competitive matches 13.. run scoreboard players remove #price_curse switch.competitive 1
execute if score #price_double switch.competitive matches 9.. run scoreboard players remove #price_double switch.competitive 1
execute if score #price_triple switch.competitive matches 15.. run scoreboard players remove #price_triple switch.competitive 1
execute if score #price_boost switch.competitive matches 24.. run scoreboard players remove #price_boost switch.competitive 1
execute if score #price_halve switch.competitive matches 24.. run scoreboard players remove #price_halve switch.competitive 1
function switch:competitive/stalls/show_prices

