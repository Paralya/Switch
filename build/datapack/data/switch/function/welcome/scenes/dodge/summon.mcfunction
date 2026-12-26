
#> switch:welcome/scenes/dodge/summon
#
# @executed	in minecraft:overworld
#
# @within	switch:welcome/scenes/dodge/start [ in minecraft:overworld ]
#

execute positioned 10057 118 2048 run kill @e[tag=switch.welcome.prop,distance=..48]

summon mannequin 10051.5 109 2064.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-110f,-10f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,}
execute positioned 10051.5 109 2064.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 0
execute positioned 10051.5 109 2064.5 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with player_head
execute positioned 10051.5 109 2064.5 run item modify entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand {type:"minecraft:fill_player_head",entity:"this"}
execute positioned 10051.5 109 2064.5 as @e[tag=switch.welcome.new,limit=1,distance=..1] run data modify entity @s profile set from entity @s equipment.offhand.components."minecraft:profile"
execute positioned 10051.5 109 2064.5 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with air
execute positioned 10051.5 109 2064.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10063.5 109 2065 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmU3MDFmZTdjNmE0YWI3Zjk1MDJlZjI3ZDdjYmUzNDI3YTE5MjFkMzZkNGEzZWZmYjEyZGMwNzdmNjY1YWMwNiJ9fX0="}]}}
execute positioned 10063.5 109 2065 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 114
execute positioned 10063.5 109 2065 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10059.5 109 2061.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-60f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGVhMDc2ZWQ2OTU5NjVkYTYwMjA5YzJlNWM4OTBjMGFmYTQyNjA4NGNhYTIxODA1ODdhMTE4MWViZDUzYTY2MSJ9fX0="}]}}
execute positioned 10059.5 109 2061.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 179
execute positioned 10059.5 109 2061.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10055.5 109 2066.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[180f,-20f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjUxMzdlNjIwMzA4NDgxY2U4NzdiMzA2NmI2OThjYWNhYmIzNGQ3M2EyNjg2NjdmNWI3MTQ5Y2Q5ZGEyOWEifX19"}]}}
execute positioned 10055.5 109 2066.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 220
execute positioned 10055.5 109 2066.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10056 109 2061 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[180f,-20f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZThlOGYzNTIyZTYzOTRhZjgyMGI5NjU5NzQ4NDg1MTgwNTliZTdmMjBkNDI5ZTEwNGM0ODk4Y2Y4MjMzOGQ3IiwgIm1ldGFkYXRhIjogeyJtb2RlbCI6ICJzbGltIn19fX0="}]}}
execute positioned 10056 109 2061 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 334
execute positioned 10056 109 2061 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10050 109 2062.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-120f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjIwZGQ1MDQyNTllMTU5YjRlMzdmODg3ZDJjMDk0ODhkNzE3NjM1OWUxMTEwZWJhNmQ5NjVmYzY5MmYxMjg2NiIsICJtZXRhZGF0YSI6IHsibW9kZWwiOiAic2xpbSJ9fX19"}]}}
execute positioned 10050 109 2062.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 415
execute positioned 10050 109 2062.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10065 109 2063.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[180f,-20f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2RkODUxZTIzOTE3OTE3NTE5ZDE5Y2RkOGU0ZDQxYTU0OGU3N2Y0OTVlYjRhOTczMTllNmUwOGU0YzAzYWQ0ZiJ9fX0="}]}}
execute positioned 10065 109 2063.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 529
execute positioned 10065 109 2063.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10053.98856492465 120.71199326693488 2043.8887925619224 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10053.98856492465 120.71199326693488 2043.8887925619224 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 643
execute positioned 10053.98856492465 120.71199326693488 2043.8887925619224 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10061.247796911694 122.35774766533524 2044.8870064169125 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10061.247796911694 122.35774766533524 2044.8870064169125 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 729
execute positioned 10061.247796911694 122.35774766533524 2044.8870064169125 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10063.120229014527 120.16402215865439 2042.5577971843638 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10063.120229014527 120.16402215865439 2042.5577971843638 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 813
execute positioned 10063.120229014527 120.16402215865439 2042.5577971843638 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10057.446238932633 131.93738932633553 2027.3414775761705 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10057.446238932633 131.93738932633553 2027.3414775761705 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 895
execute positioned 10057.446238932633 131.93738932633553 2027.3414775761705 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10060.492836993943 131.92583620230945 2027.3356840399638 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10060.492836993943 131.92583620230945 2027.3356840399638 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 1001
execute positioned 10060.492836993943 131.92583620230945 2027.3356840399638 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10054.319755769131 131.88276895571687 2027.2853498630711 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10054.319755769131 131.88276895571687 2027.2853498630711 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 1106
execute positioned 10054.319755769131 131.88276895571687 2027.2853498630711 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10060.5 132.475 2026.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10060.5 132.475 2026.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 1210
execute positioned 10060.5 132.475 2026.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10054.5 132.475 2026.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10054.5 132.475 2026.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 1336
execute positioned 10054.5 132.475 2026.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon item_display 10057.5 132.475 2026.5 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],item:{id:"magma_block"},teleport_duration:1,view_range:0f}
execute positioned 10057.5 132.475 2026.5 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 1459
execute positioned 10057.5 132.475 2026.5 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

