
#> switch:modes/_common/xp_bar/levels
#
# @within	switch:modes/_common/xp_bar/time
#			switch:modes/block_party/xp_bar
#			switch:modes/bombardement/xp_bar
#			switch:modes/build_battle/xp_bar_preparation
#

# Set XP levels (/xp set refuses a negative amount, which a countdown before the start holds)
execute if score #levels switch.data matches ..-1 run scoreboard players set #levels switch.data 0
data modify storage switch:main temp set value {selector:"@a[tag=!detached]", xp:0, type:" levels"}
execute store result storage switch:main temp.xp int 1 run scoreboard players get #levels switch.data
function switch:modes/_common/xp_bar/macro with storage switch:main temp

