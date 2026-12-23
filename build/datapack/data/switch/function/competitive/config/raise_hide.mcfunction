
#> switch:competitive/config/raise_hide
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/trigger
#

execute if data storage switch:competitive config.settings{hide:-1} run return run function switch:competitive/config/set {key:hide,number:0}
execute if data storage switch:competitive config.settings{hide:0} run return run function switch:competitive/config/set {key:hide,number:10}
execute if data storage switch:competitive config.settings{hide:10} run return run function switch:competitive/config/set {key:hide,number:15}
execute if data storage switch:competitive config.settings{hide:15} run return run function switch:competitive/config/set {key:hide,number:20}
execute if data storage switch:competitive config.settings{hide:20} run return run function switch:competitive/config/set {key:hide,number:30}
execute if data storage switch:competitive config.settings{hide:30} run return run function switch:competitive/config/set {key:hide,number:45}
execute if data storage switch:competitive config.settings{hide:45} run return run function switch:competitive/config/set {key:hide,number:60}
execute if data storage switch:competitive config.settings{hide:60} run return run function switch:competitive/config/set {key:hide,number:90}
execute if data storage switch:competitive config.settings{hide:90} run return run function switch:competitive/config/set {key:hide,number:120}

