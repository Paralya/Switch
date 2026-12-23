
#> switch:competitive/objects/tell_broken_group
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/objects/tell_broken {group:1}
#			switch:competitive/objects/tell_broken {group:2}
#			switch:competitive/objects/tell_broken {group:3}
#			switch:competitive/objects/tell_broken {group:4}
#			switch:competitive/objects/tell_broken {group:5}
#			switch:competitive/objects/tell_broken {group:6}
#			switch:competitive/objects/tell_broken {group:7}
#			switch:competitive/objects/tell_broken {group:8}
#			switch:competitive/objects/tell_broken {group:9}
#			switch:competitive/objects/tell_broken {group:10}
#			switch:competitive/objects/tell_broken {group:11}
#			switch:competitive/objects/tell_broken {group:12}
#			switch:competitive/objects/tell_broken {group:13}
#			switch:competitive/objects/tell_broken {group:14}
#			switch:competitive/objects/tell_broken {group:15}
#			switch:competitive/objects/tell_broken {group:16}
#			switch:competitive/objects/tell_broken {group:17}
#			switch:competitive/objects/tell_broken {group:18}
#			switch:competitive/objects/tell_broken {group:19}
#			switch:competitive/objects/tell_broken {group:20}
#			switch:competitive/objects/tell_broken {group:21}
#			switch:competitive/objects/tell_broken {group:22}
#			switch:competitive/objects/tell_broken {group:23}
#			switch:competitive/objects/tell_broken {group:24}
#
# @args		group (int)
#

$data modify storage switch:competitive temp.victim set from storage switch:competitive groups.$(group)
tellraw @a[tag=!detached,scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.victim.label_fr", "storage": "switch:competitive", "interpret": true}, " gagne et brise sa malédiction"]
tellraw @a[tag=!detached,scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", {"text": "耦","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, " ", {"nbt": "temp.victim.label_en", "storage": "switch:competitive", "interpret": true}, " wins and breaks its curse"]

