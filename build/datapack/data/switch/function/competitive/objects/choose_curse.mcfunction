
#> switch:competitive/objects/choose_curse
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/buy_curse_aim
#			switch:competitive/objects/play
#

execute unless score #state switch.competitive matches 2 run return fail
execute unless score @s switch.competitive.group matches 1.. run return fail
function switch:competitive/shop/is_voting
execute if score #voting switch.competitive matches 0 run function switch:competitive/objects/notice/closed
execute if score #voting switch.competitive matches 0 run return run function switch:competitive/objects/main
function switch:competitive/objects/read
execute unless score #own_curse switch.competitive matches 1.. run function switch:competitive/objects/notice/none
execute unless score #own_curse switch.competitive matches 1.. run return run function switch:competitive/objects/main
function switch:competitive/dialog/players/count_others
execute if score #others switch.competitive matches 0 run function switch:competitive/objects/notice/alone
execute if score #others switch.competitive matches 0 run return run function switch:competitive/objects/main
function switch:competitive/dialog/choose_curse/main

