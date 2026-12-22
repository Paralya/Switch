
#> switch:competitive/banners/read
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/banners/update {group:1}
#			switch:competitive/banners/update {group:2}
#			switch:competitive/banners/update {group:3}
#			switch:competitive/banners/update {group:4}
#			switch:competitive/banners/update {group:5}
#			switch:competitive/banners/update {group:6}
#			switch:competitive/banners/update {group:7}
#			switch:competitive/banners/update {group:8}
#			switch:competitive/banners/update {group:9}
#			switch:competitive/banners/update {group:10}
#			switch:competitive/banners/update {group:11}
#			switch:competitive/banners/update {group:12}
#			switch:competitive/banners/update {group:13}
#			switch:competitive/banners/update {group:14}
#			switch:competitive/banners/update {group:15}
#			switch:competitive/banners/update {group:16}
#			switch:competitive/banners/update {group:17}
#			switch:competitive/banners/update {group:18}
#			switch:competitive/banners/update {group:19}
#			switch:competitive/banners/update {group:20}
#			switch:competitive/banners/update {group:21}
#			switch:competitive/banners/update {group:22}
#			switch:competitive/banners/update {group:23}
#			switch:competitive/banners/update {group:24}
#
# @args		group (int)
#

data modify storage switch:competitive temp.members set value []
$data modify storage switch:competitive temp.members append from storage switch:competitive members[{group:$(group)}]
execute store result score #members switch.competitive if data storage switch:competitive temp.members[]

data modify storage switch:competitive temp.banner set value {status:"free",fr:[{"text": "Cliquez pour entrer", "color": "#2EFF8B", "italic": false}],en:[{"text": "Click to join", "color": "#2EFF8B", "italic": false}]}
execute if score #members switch.competitive matches 1.. run data modify storage switch:competitive temp.banner set value {status:"open",fr:[{"text": "Cliquez pour demander à entrer", "color": "#FFE60A", "italic": false}],en:[{"text": "Click to ask to join", "color": "#FFE60A", "italic": false}]}
execute if score #members switch.competitive >= #size switch.competitive run data modify storage switch:competitive temp.banner set value {status:"full",fr:[{"text": "Groupe complet", "color": "#FF3347", "italic": false}],en:[{"text": "Full group", "color": "#FF3347", "italic": false}]}
execute if data storage switch:competitive temp.members[0] run function switch:competitive/banners/add_member with storage switch:competitive temp.members[0]

# The size of the stack is the number of members
data modify storage switch:competitive temp.banner.count set value 1
execute if score #members switch.competitive matches 1.. store result storage switch:competitive temp.banner.count int 1 run scoreboard players get #members switch.competitive
$data modify storage switch:competitive banners.fr.status_$(group) set from storage switch:competitive temp.banner.status
$data modify storage switch:competitive banners.fr.count_$(group) set from storage switch:competitive temp.banner.count
$data modify storage switch:competitive banners.fr.lore_$(group) set from storage switch:competitive temp.banner.fr
$data modify storage switch:competitive banners.en.status_$(group) set from storage switch:competitive temp.banner.status
$data modify storage switch:competitive banners.en.count_$(group) set from storage switch:competitive temp.banner.count
$data modify storage switch:competitive banners.en.lore_$(group) set from storage switch:competitive temp.banner.en

