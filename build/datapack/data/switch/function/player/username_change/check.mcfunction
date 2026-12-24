
#> switch:player/username_change/check
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/joined
#			switch:player/tick
#

# Get username and UUID
function switch:utils/read_profile
data modify storage switch:temp input set value {username:"",UUID:[]}
data modify storage switch:temp input.username set from storage switch:temp profile.name
data modify storage switch:temp input.UUID set from entity @s UUID

# Macro with UUID and username
function switch:player/username_change/with_macro with storage switch:temp input

