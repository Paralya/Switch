
#> switch:competitive/config/raise_options
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if data storage switch:competitive config.settings{options:2} run return run function switch:competitive/config/set {key:options,number:3}
execute if data storage switch:competitive config.settings{options:3} run return run function switch:competitive/config/set {key:options,number:4}
execute if data storage switch:competitive config.settings{options:4} run return run function switch:competitive/config/set {key:options,number:5}
execute if data storage switch:competitive config.settings{options:5} run return run function switch:competitive/config/set {key:options,number:6}
execute if data storage switch:competitive config.settings{options:6} run return run function switch:competitive/config/set {key:options,number:7}

