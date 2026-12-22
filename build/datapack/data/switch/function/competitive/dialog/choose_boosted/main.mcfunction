
#> switch:competitive/dialog/choose_boosted/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_boosted
#

function switch:competitive/dialog/choose_boosted/texts with storage switch:competitive temp.shop
execute if data storage switch:main selections[0] run function switch:competitive/shop/add_game {index:0,trigger:41}
execute if data storage switch:main selections[1] run function switch:competitive/shop/add_game {index:1,trigger:42}
execute if data storage switch:main selections[2] run function switch:competitive/shop/add_game {index:2,trigger:43}
execute if data storage switch:main selections[3] run function switch:competitive/shop/add_game {index:3,trigger:44}
execute if data storage switch:main selections[4] run function switch:competitive/shop/add_game {index:4,trigger:45}
execute if data storage switch:main selections[5] run function switch:competitive/shop/add_game {index:5,trigger:46}
execute if data storage switch:main selections[6] run function switch:competitive/shop/add_game {index:6,trigger:47}
execute if data storage switch:main selections[7] run function switch:competitive/shop/add_game {index:7,trigger:48}
function switch:competitive/dialog/show with storage switch:competitive

