
#> switch:competitive/config/find_profile
#
# @within	switch:competitive/config/ask_overwrite with storage switch:competitive temp
#			switch:competitive/config/find_profile with storage switch:competitive temp
#
# @args		name (unknown)
#

data modify storage switch:competitive temp.profile set from storage switch:competitive temp.profiles[0]
$execute if data storage switch:competitive temp.profile{name:"$(name)"} run return 0
scoreboard players add #item switch.competitive 1
data remove storage switch:competitive temp.profiles[0]
function switch:competitive/config/find_profile with storage switch:competitive temp

