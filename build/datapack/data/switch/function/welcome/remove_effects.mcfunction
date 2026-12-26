
#> switch:welcome/remove_effects
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/start
#			switch:welcome/choice/ready
#			switch:welcome/arrive
#

posteffect remove @s switch:welcome/journey
posteffect remove @s switch:welcome/bands
posteffect remove @s switch:welcome/wake
posteffect remove @s switch:welcome/closed

