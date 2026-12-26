
#> switch:welcome/scenes/shoot/summon
#
# @executed	in minecraft:overworld
#
# @within	switch:welcome/scenes/shoot/start [ in minecraft:overworld ]
#

execute positioned 10036 130 -9966 run kill @e[tag=switch.welcome.prop,distance=..48]
summon arrow 10032.76 136.07000000000002 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.738d,0.459d,2.871d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10038.34 134.36 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.548d,0.071d,2.949d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10040.77 138.67999999999998 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[1.005d,0.974d,2.654d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10031.230000000001 132.02 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-1.050d,-0.448d,2.774d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10035.28 137.15 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-0.166d,0.714d,2.909d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10027.54 132.82999999999998 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-1.667d,-0.241d,2.483d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10039.42 127.61000000000001 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.705d,-1.328d,2.596d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10023.85 137.06 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-2.052d,0.508d,2.128d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10037.35 136.34 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[0.315d,0.532d,2.936d],crit:1b,damage:0.1d,pickup:0b}
summon arrow 10030.06 126.35000000000001 -9962.4 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},Motion:[-1.119d,-1.452d,2.375d],crit:1b,damage:0.1d,pickup:0b}

summon mannequin 10032.9 132 -9975 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-30f,-8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,equipment:{mainhand:{id:"bow"}}}
execute positioned 10032.9 132 -9975 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 0
execute positioned 10032.9 132 -9975 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with player_head
execute positioned 10032.9 132 -9975 run item modify entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand {type:"minecraft:fill_player_head",entity:"this"}
execute positioned 10032.9 132 -9975 as @e[tag=switch.welcome.new,limit=1,distance=..1] run data modify entity @s profile set from entity @s equipment.offhand.components."minecraft:profile"
execute positioned 10032.9 132 -9975 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with air
execute positioned 10032.9 132 -9975 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10027.5 132 -9975.2 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-10f,-15f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZThlOGYzNTIyZTYzOTRhZjgyMGI5NjU5NzQ4NDg1MTgwNTliZTdmMjBkNDI5ZTEwNGM0ODk4Y2Y4MjMzOGQ3IiwgIm1ldGFkYXRhIjogeyJtb2RlbCI6ICJzbGltIn19fX0="}]},equipment:{mainhand:{id:"bow"}}}
execute positioned 10027.5 132 -9975.2 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 114
execute positioned 10027.5 132 -9975.2 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10043 132 -9975 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[10f,-8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGVhMDc2ZWQ2OTU5NjVkYTYwMjA5YzJlNWM4OTBjMGFmYTQyNjA4NGNhYTIxODA1ODdhMTE4MWViZDUzYTY2MSJ9fX0="}]},equipment:{mainhand:{id:"bow"}}}
execute positioned 10043 132 -9975 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 228
execute positioned 10043 132 -9975 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10048.4 134 -9959 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDE1NThkOTEzM2JiNWQwM2UzYTQ5MThiOTM4YmViYzY5NDQyYTIxMjc3NmUzNGI3MWM3NmFmNzU5MTc2MjVhZiIsICJtZXRhZGF0YSI6IHsibW9kZWwiOiAic2xpbSJ9fX19"}]},equipment:{feet:{id:"leather_boots"}}}
execute positioned 10048.4 134 -9959 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 342
execute positioned 10048.4 134 -9959 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10053 134 -9959.4 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDg1YTI5NzE4ZmU3YjNjMDY4NDU1Y2ZmZTRmZDAxYjFkYzY1ZDY3Yzg0MTllMGZiMDI5NjM5YTIxY2M4YmQzZiJ9fX0="}]},equipment:{feet:{id:"leather_boots"}}}
execute positioned 10053 134 -9959.4 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 456
execute positioned 10053 134 -9959.4 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10021.5 138 -9959 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYjA3MTkxYzJhYThjYWIyYTA0ZWFjZTkxNzM1Yzk1MWNlZjQ4NWY3OTAyOWJlYzg5Y2ZhOTg0MzgxMWI2YWFkZCJ9fX0="}]},equipment:{feet:{id:"leather_boots"}}}
execute positioned 10021.5 138 -9959 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 570
execute positioned 10021.5 138 -9959 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10023.6 130 -9959 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-30f,8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWExZDE3M2VmY2E2NzExMzcwMzRhMDM5NzFkOTk3ZWJlNDY0ZDg2NDdhYzcxMzM4ODZlZGU4NWNiMDAyNmU2IiwgIm1ldGFkYXRhIjogeyJtb2RlbCI6ICJzbGltIn19fX0="}]},equipment:{feet:{id:"leather_boots"}}}
execute positioned 10023.6 130 -9959 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 684
execute positioned 10023.6 130 -9959 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10053 126 -9958.8 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[90f,8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvY2RkODUxZTIzOTE3OTE3NTE5ZDE5Y2RkOGU0ZDQxYTU0OGU3N2Y0OTVlYjRhOTczMTllNmUwOGU0YzAzYWQ0ZiJ9fX0="}]},equipment:{feet:{id:"leather_boots"}}}
execute positioned 10053 126 -9958.8 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 798
execute positioned 10053 126 -9958.8 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 10021 122 -9958.6 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,8f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZjIwZGQ1MDQyNTllMTU5YjRlMzdmODg3ZDJjMDk0ODhkNzE3NjM1OWUxMTEwZWJhNmQ5NjVmYzY5MmYxMjg2NiIsICJtZXRhZGF0YSI6IHsibW9kZWwiOiAic2xpbSJ9fX19"}]},equipment:{feet:{id:"leather_boots"}}}
execute positioned 10021 122 -9958.6 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 912
execute positioned 10021 122 -9958.6 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

