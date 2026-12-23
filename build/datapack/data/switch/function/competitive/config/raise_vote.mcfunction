
#> switch:competitive/config/raise_vote
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if data storage switch:competitive config.settings{vote:15} run return run function switch:competitive/config/set {key:vote,number:20}
execute if data storage switch:competitive config.settings{vote:20} run return run function switch:competitive/config/set {key:vote,number:30}
execute if data storage switch:competitive config.settings{vote:30} run return run function switch:competitive/config/set {key:vote,number:45}
execute if data storage switch:competitive config.settings{vote:45} run return run function switch:competitive/config/set {key:vote,number:60}

