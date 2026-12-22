
#> switch:competitive/banners/mark
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/banners/mark_mine {slot:0,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:1,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:2,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:3,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:5,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:6,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:7,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:8,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:9,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:10,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:11,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:12,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:14,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:15,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:16,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:17,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:18,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:19,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:20,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:21,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:23,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:24,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:25,status:"mine"}
#			switch:competitive/banners/mark_mine {slot:26,status:"mine"}
#			switch:competitive/banners/mark_asked {slot:0,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:1,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:2,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:3,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:5,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:6,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:7,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:8,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:9,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:10,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:11,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:12,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:14,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:15,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:16,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:17,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:18,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:19,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:20,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:21,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:23,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:24,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:25,status:"asked"}
#			switch:competitive/banners/mark_asked {slot:26,status:"asked"}
#
# @args		slot (int)
#			status (string)
#

$execute if score @s switch.lang matches 0 run item modify entity @s inventory.$(slot) switch:competitive/banner_$(status)_fr
$execute if score @s switch.lang matches 1 run item modify entity @s inventory.$(slot) switch:competitive/banner_$(status)_en

