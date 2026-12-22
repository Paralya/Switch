
#> switch:competitive/banners/click
#
# @executed	as @a[tag=switch.competitive.moved] & at @s
#
# @within	switch:competitive/banners/answer
#

execute if score @s switch.competitive.group = #group switch.competitive run return run function switch:competitive/banners/leave
function switch:competitive/group/count
execute if score #members switch.competitive matches 0 run return run function switch:competitive/banners/enter
execute if score #members switch.competitive >= #size switch.competitive run return run function switch:competitive/banners/deny
function switch:competitive/request/ask

