
#> switch:welcome/scenes/survive/summon
#
# @executed	in minecraft:overworld
#
# @within	switch:welcome/scenes/survive/start [ in minecraft:overworld ]
#

execute positioned 6062 120 10062 run kill @e[tag=switch.welcome.prop,distance=..48]

summon mannequin 6060.4 120 10062.6 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,3f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,equipment:{mainhand:{id:"bow"},chest:{id:"iron_chestplate"}}}
execute positioned 6060.4 120 10062.6 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 0
execute positioned 6060.4 120 10062.6 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with player_head
execute positioned 6060.4 120 10062.6 run item modify entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand {type:"minecraft:fill_player_head",entity:"this"}
execute positioned 6060.4 120 10062.6 as @e[tag=switch.welcome.new,limit=1,distance=..1] run data modify entity @s profile set from entity @s equipment.offhand.components."minecraft:profile"
execute positioned 6060.4 120 10062.6 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with air
execute positioned 6060.4 120 10062.6 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 6062.2 120 10061.4 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,3f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGVhMDc2ZWQ2OTU5NjVkYTYwMjA5YzJlNWM4OTBjMGFmYTQyNjA4NGNhYTIxODA1ODdhMTE4MWViZDUzYTY2MSJ9fX0="}]},equipment:{mainhand:{id:"stone_sword"},chest:{id:"leather_chestplate"}}}
execute positioned 6062.2 120 10061.4 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 118
execute positioned 6062.2 120 10061.4 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 6065.5 120 10072.2 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,3f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmU3MDFmZTdjNmE0YWI3Zjk1MDJlZjI3ZDdjYmUzNDI3YTE5MjFkMzZkNGEzZWZmYjEyZGMwNzdmNjY1YWMwNiJ9fX0="}]}}
execute positioned 6065.5 120 10072.2 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 236
execute positioned 6065.5 120 10072.2 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 6072 120 10060.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,3f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2RkODUxZTIzOTE3OTE3NTE5ZDE5Y2RkOGU0ZDQxYTU0OGU3N2Y0OTVlYjRhOTczMTllNmUwOGU0YzAzYWQ0ZiJ9fX0="}]}}
execute positioned 6072 120 10060.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 354
execute positioned 6072 120 10060.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 6046 120 10050.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,3f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjA3MTkxYzJhYThjYWIyYTA0ZWFjZTkxNzM1Yzk1MWNlZjQ4NWY3OTAyOWJlYzg5Y2ZhOTg0MzgxMWI2YWFkZCJ9fX0="}]},equipment:{mainhand:{id:"bow"},chest:{id:"diamond_chestplate"}}}
execute positioned 6046 120 10050.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 472
execute positioned 6046 120 10050.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 6074 120 10050.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,3f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjUxMzdlNjIwMzA4NDgxY2U4NzdiMzA2NmI2OThjYWNhYmIzNGQ3M2EyNjg2NjdmNWI3MTQ5Y2Q5ZGEyOWEifX19"}]},equipment:{mainhand:{id:"bow"},chest:{id:"golden_chestplate"}}}
execute positioned 6074 120 10050.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 590
execute positioned 6074 120 10050.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

