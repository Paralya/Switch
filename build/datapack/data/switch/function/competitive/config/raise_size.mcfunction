
#> switch:competitive/config/raise_size
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if data storage switch:competitive config.settings{size:1} run return run function switch:competitive/config/set {key:size,number:2}
execute if data storage switch:competitive config.settings{size:2} run return run function switch:competitive/config/set {key:size,number:3}
execute if data storage switch:competitive config.settings{size:3} run return run function switch:competitive/config/set {key:size,number:4}
execute if data storage switch:competitive config.settings{size:4} run return run function switch:competitive/config/set {key:size,number:5}
execute if data storage switch:competitive config.settings{size:5} run return run function switch:competitive/config/set {key:size,number:6}

