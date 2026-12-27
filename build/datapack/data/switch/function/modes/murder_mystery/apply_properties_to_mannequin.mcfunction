
#> switch:modes/murder_mystery/apply_properties_to_mannequin
#
# @executed	as the player & at current position
#
# @within	switch:modes/murder_mystery/kill_player
#

data merge entity @s {Invulnerable:true,Silent:true,hide_description:true,pose:"sleeping",immovable:true,Tags:["switch.new_body"]}
data modify entity @s Rotation set from storage switch:main Rotation

data modify entity @s profile set from storage switch:temp profile
data modify entity @s CustomName set from storage switch:temp profile.name

