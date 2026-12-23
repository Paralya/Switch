
#> switch:competitive/shop/add_notice
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/dialog/shop/main
#			switch:competitive/dialog/amounts/main
#			switch:competitive/dialog/objects/main
#

execute if data storage switch:competitive temp.notice run data modify storage switch:competitive dialog.body append from storage switch:competitive temp.notice
data remove storage switch:competitive temp.notice

