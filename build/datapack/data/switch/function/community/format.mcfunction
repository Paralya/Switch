
#> switch:community/format
#
# @within	switch:community/games/bossbar
#			switch:community/kills/bossbar
#			switch:community/deaths/bossbar
#			switch:community/wins/bossbar
#			switch:community/hours/bossbar
#			switch:community/advancements/bossbar
#			switch:community/ratings/bossbar
#			switch:community/players/bossbar
#			switch:community/online_record/bossbar
#			switch:community/winners/bossbar
#			switch:community/jumpers/bossbar
#			switch:community/world_tour/bossbar
#			switch:community/sapphires_spent/bossbar
#			switch:community/panel/second
#			switch:community/format_all
#

# storage switch:community number = #value switch.community as text components, digits grouped by thousands
data modify storage switch:community number set value [{text:""},{text:""},{text:""}]
execute store result storage switch:community digits int 1 run scoreboard players get #value switch.community
execute if score #value switch.community matches ..999 run return run data modify storage switch:community number[2].text set string storage switch:community digits

scoreboard players operation #thousands switch.community = #value switch.community
scoreboard players operation #thousands switch.community /= #1000 switch.data
execute store result storage switch:community digits int 1 run scoreboard players get #thousands switch.community
data modify storage switch:community number[0].text set string storage switch:community digits
data modify storage switch:community number[1].text set value " "

# The last three digits of 1000 + units keep their leading zeros
scoreboard players operation #units switch.community = #value switch.community
scoreboard players operation #units switch.community %= #1000 switch.data
execute store result storage switch:community digits int 1 run scoreboard players add #units switch.community 1000
data modify storage switch:community number[2].text set string storage switch:community digits 1

