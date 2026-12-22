
#> switch:competitive/banners/read_slot
#
# @executed	as @a[tag=switch.competitive.moved]
#
# @within	switch:competitive/banners/read_click {slot:"player.cursor"}
#			switch:competitive/banners/read_click {slot:"hotbar.*"}
#			switch:competitive/banners/read_click {slot:"weapon.offhand"}
#
# @args		slot (string)
#

$execute if items entity @s $(slot) *[custom_data~{switch:{group:1}}] run return run scoreboard players set @s switch.competitive.clicked 1
$execute if items entity @s $(slot) *[custom_data~{switch:{group:2}}] run return run scoreboard players set @s switch.competitive.clicked 2
$execute if items entity @s $(slot) *[custom_data~{switch:{group:3}}] run return run scoreboard players set @s switch.competitive.clicked 3
$execute if items entity @s $(slot) *[custom_data~{switch:{group:4}}] run return run scoreboard players set @s switch.competitive.clicked 4
$execute if items entity @s $(slot) *[custom_data~{switch:{group:5}}] run return run scoreboard players set @s switch.competitive.clicked 5
$execute if items entity @s $(slot) *[custom_data~{switch:{group:6}}] run return run scoreboard players set @s switch.competitive.clicked 6
$execute if items entity @s $(slot) *[custom_data~{switch:{group:7}}] run return run scoreboard players set @s switch.competitive.clicked 7
$execute if items entity @s $(slot) *[custom_data~{switch:{group:8}}] run return run scoreboard players set @s switch.competitive.clicked 8
$execute if items entity @s $(slot) *[custom_data~{switch:{group:9}}] run return run scoreboard players set @s switch.competitive.clicked 9
$execute if items entity @s $(slot) *[custom_data~{switch:{group:10}}] run return run scoreboard players set @s switch.competitive.clicked 10
$execute if items entity @s $(slot) *[custom_data~{switch:{group:11}}] run return run scoreboard players set @s switch.competitive.clicked 11
$execute if items entity @s $(slot) *[custom_data~{switch:{group:12}}] run return run scoreboard players set @s switch.competitive.clicked 12
$execute if items entity @s $(slot) *[custom_data~{switch:{group:13}}] run return run scoreboard players set @s switch.competitive.clicked 13
$execute if items entity @s $(slot) *[custom_data~{switch:{group:14}}] run return run scoreboard players set @s switch.competitive.clicked 14
$execute if items entity @s $(slot) *[custom_data~{switch:{group:15}}] run return run scoreboard players set @s switch.competitive.clicked 15
$execute if items entity @s $(slot) *[custom_data~{switch:{group:16}}] run return run scoreboard players set @s switch.competitive.clicked 16
$execute if items entity @s $(slot) *[custom_data~{switch:{group:17}}] run return run scoreboard players set @s switch.competitive.clicked 17
$execute if items entity @s $(slot) *[custom_data~{switch:{group:18}}] run return run scoreboard players set @s switch.competitive.clicked 18
$execute if items entity @s $(slot) *[custom_data~{switch:{group:19}}] run return run scoreboard players set @s switch.competitive.clicked 19
$execute if items entity @s $(slot) *[custom_data~{switch:{group:20}}] run return run scoreboard players set @s switch.competitive.clicked 20
$execute if items entity @s $(slot) *[custom_data~{switch:{group:21}}] run return run scoreboard players set @s switch.competitive.clicked 21
$execute if items entity @s $(slot) *[custom_data~{switch:{group:22}}] run return run scoreboard players set @s switch.competitive.clicked 22
$execute if items entity @s $(slot) *[custom_data~{switch:{group:23}}] run return run scoreboard players set @s switch.competitive.clicked 23
$execute if items entity @s $(slot) *[custom_data~{switch:{group:24}}] run return run scoreboard players set @s switch.competitive.clicked 24

