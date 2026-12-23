
#> switch:competitive/config/raise_duration
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if data storage switch:competitive config.settings{duration:30} run return run function switch:competitive/config/set {key:duration,number:45}
execute if data storage switch:competitive config.settings{duration:45} run return run function switch:competitive/config/set {key:duration,number:60}
execute if data storage switch:competitive config.settings{duration:60} run return run function switch:competitive/config/set {key:duration,number:90}
execute if data storage switch:competitive config.settings{duration:90} run return run function switch:competitive/config/set {key:duration,number:120}
execute if data storage switch:competitive config.settings{duration:120} run return run function switch:competitive/config/set {key:duration,number:150}
execute if data storage switch:competitive config.settings{duration:150} run return run function switch:competitive/config/set {key:duration,number:180}
execute if data storage switch:competitive config.settings{duration:180} run return run function switch:competitive/config/set {key:duration,number:210}
execute if data storage switch:competitive config.settings{duration:210} run return run function switch:competitive/config/set {key:duration,number:240}
execute if data storage switch:competitive config.settings{duration:240} run return run function switch:competitive/config/set {key:duration,number:300}

