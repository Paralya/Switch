
#> switch:competitive/dialog/choose_halved/main
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/choose_halved
#

function switch:competitive/dialog/choose_halved/texts with storage switch:competitive temp.shop
execute if data storage switch:main selections[0] run function switch:competitive/shop/add_game {index:0,trigger:51}
execute if data storage switch:main selections[1] run function switch:competitive/shop/add_game {index:1,trigger:52}
execute if data storage switch:main selections[2] run function switch:competitive/shop/add_game {index:2,trigger:53}
execute if data storage switch:main selections[3] run function switch:competitive/shop/add_game {index:3,trigger:54}
execute if data storage switch:main selections[4] run function switch:competitive/shop/add_game {index:4,trigger:55}
execute if data storage switch:main selections[5] run function switch:competitive/shop/add_game {index:5,trigger:56}
execute if data storage switch:main selections[6] run function switch:competitive/shop/add_game {index:6,trigger:57}
execute if data storage switch:main selections[7] run function switch:competitive/shop/add_game {index:7,trigger:58}
function switch:competitive/dialog/show with storage switch:competitive

