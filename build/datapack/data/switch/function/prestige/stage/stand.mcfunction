
#> switch:prestige/stage/stand
#
# @executed	as @a[tag=switch.prestige.hero,limit=1]
#
# @within	switch:prestige/stage/build {tag:"body"} [ as @a[tag=switch.prestige.hero,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~0 ~1 ~6 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~6 ~1 ~0 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-6 ~1 ~0 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~5 ~1 ~3 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-5 ~1 ~3 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~2 ~1 ~6 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~6 ~1 ~-2 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-3 ~1 ~6 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~7 ~1 ~1 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-7 ~1 ~1 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~5 ~1 ~-3 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~0 ~1 ~8 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~8 ~1 ~-1 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-8 ~1 ~0 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~7 ~1 ~6 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~1 ~1 ~7 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-5 ~1 ~5 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~9 ~1 ~0 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-10 ~1 ~0 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-1 ~1 ~7 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~10 ~1 ~-1 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~5 ~1 ~7 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~-6 ~1 ~2 & as @a[tag=...,limit=1] ]
#			switch:prestige/stage/build {tag:"crowd"} [ positioned ~6 ~1 ~2 & as @a[tag=...,limit=1] ]
#
# @args		tag (string)
#

tag @s add switch.prestige.standing
$summon mannequin ~ ~ ~ {Tags:["switch.prestige.stage","switch.prestige.$(tag)"],Rotation:[180f,0f],hide_description:true,immovable:true,NoGravity:true,Invulnerable:true,Silent:true}
item replace entity @n[type=mannequin,distance=..0.1] weapon.mainhand with player_head
item modify entity @n[type=mannequin,distance=..0.1] weapon.mainhand {type:"minecraft:fill_player_head",entity:"this"}
execute as @n[type=mannequin,distance=..0.1] run data modify entity @s profile set from entity @s equipment.mainhand.components."minecraft:profile"
item replace entity @n[type=mannequin,distance=..0.1] weapon.mainhand with air

