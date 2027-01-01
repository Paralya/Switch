
#> switch:modes/call_of_duty/calls/joined
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:engine/signals/macro_joined
#

execute if data storage switch:main {current_game:"call_of_duty"} run function switch:modes/call_of_duty/joined

