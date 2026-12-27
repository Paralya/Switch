
#> switch:welcome/departure/watch
#
# @executed	as @a[scores={switch.welcome=0..998,switch.welcome.language=10..}] & at @s
#
# @within	switch:welcome/departure/leave with storage switch:welcome watch
#
# @args		look (unknown)
#

$summon mannequin ~ ~ ~ {Tags:["global.ignore.kill","switch.welcome.place","switch.welcome.camera"],Rotation:$(look),DeathTime:19s,immovable:true,NoGravity:true,active_effects:[{id:"invisibility",duration:-1,show_particles:false}]}

