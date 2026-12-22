
#> switch:competitive/config/toggle
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/config/toggle_key {path:"off.$(key)"}
#			switch:competitive/config/toggle_pool {path:"banned.$(pool).$(id)"}
#
# @args		path (string)
#

$execute if data storage switch:competitive config.$(path) run return run data remove storage switch:competitive config.$(path)
$data modify storage switch:competitive config.$(path) set value 1b

