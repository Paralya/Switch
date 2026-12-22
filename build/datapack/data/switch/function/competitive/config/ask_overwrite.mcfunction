
#> switch:competitive/config/ask_overwrite
#
# @within	switch:competitive/config/save_profile
#

data modify storage switch:competitive temp.profiles set from storage switch:competitive profiles
scoreboard players set #item switch.competitive 500
function switch:competitive/config/find_profile with storage switch:competitive temp
execute store result storage switch:competitive temp.trigger int 1 run scoreboard players get #item switch.competitive
function switch:competitive/dialog/overwrite/main

