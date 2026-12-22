
#> switch:competitive/group/count
#
# @executed	as @a[tag=!detached,sort=random]
#
# @within	switch:competitive/group/count_mine
#			switch:competitive/banners/click
#			switch:competitive/request/accept
#			switch:competitive/points/award
#

execute store result storage switch:competitive temp.group int 1 run scoreboard players get #group switch.competitive
function switch:competitive/group/count_macro with storage switch:competitive temp

