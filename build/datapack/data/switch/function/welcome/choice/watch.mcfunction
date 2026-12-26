
#> switch:welcome/choice/watch
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:welcome/choice/leave with storage switch:welcome watch
#
# @args		look (unknown)
#

$summon mannequin ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.place","switch.welcome.camera"],Rotation:$(look),DeathTime:19s,immovable:true,NoGravity:true,active_effects:[{id:"invisibility",duration:-1,show_particles:false}]}

