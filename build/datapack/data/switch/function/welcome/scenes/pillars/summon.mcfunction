
#> switch:welcome/scenes/pillars/summon
#
# @executed	in minecraft:overworld
#
# @within	switch:welcome/scenes/pillars/start with storage switch:temp [ in minecraft:overworld ]
#
# @args		profile (unknown)
#

execute positioned 10050 126 -11950 run kill @e[tag=switch.welcome.prop,distance=..48]
summon block_display 10050.0 140.0 -11942.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:hay_block"}
summon block_display 10050.0 140.0 -11943.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:bookshelf"}
summon block_display 10050.0 140.0 -11944.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:melon"}
summon block_display 10050.0 140.0 -11945.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:emerald_ore"}
summon block_display 10042.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:crafting_table"}
summon block_display 10043.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:pink_wool"}
summon block_display 10058.0 141.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:note_block"}
summon block_display 10050.0 140.0 -11959.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:cobblestone"}
summon block_display 10050.0 140.0 -11958.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:pumpkin"}
summon block_display 10057.0 140.0 -11946.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:oak_planks"}
summon block_display 10042.0 140.0 -11955.0 {Tags:["global.ignore.kill","switch.welcome.prop"],brightness:{sky:15,block:0},block_state:"minecraft:barrel"}
$summon mannequin 10050.5 141 -11944.7 {Tags:["global.ignore.kill","switch.welcome.actor"],data:{start:0},Rotation:[0f,78f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:$(profile),equipment:{mainhand:{id:"jukebox"},feet:{id:"chainmail_boots"}}}
summon mannequin 10041.6 141 -11954.4 {Tags:["global.ignore.kill","switch.welcome.actor"],data:{start:114},Rotation:[-60f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZmU3MDFmZTdjNmE0YWI3Zjk1MDJlZjI3ZDdjYmUzNDI3YTE5MjFkMzZkNGEzZWZmYjEyZGMwNzdmNjY1YWMwNiJ9fX0="}]},equipment:{mainhand:{id:"bow"},chest:{id:"golden_chestplate"}}}
summon mannequin 10043.7 141 -11945.5 {Tags:["global.ignore.kill","switch.welcome.actor"],data:{start:228},Rotation:[90f,78f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZGVhMDc2ZWQ2OTU5NjVkYTYwMjA5YzJlNWM4OTBjMGFmYTQyNjA4NGNhYTIxODA1ODdhMTE4MWViZDUzYTY2MSJ9fX0="}]},equipment:{mainhand:{id:"coal_ore"}}}
summon mannequin 10058.5 142 -11954.5 {Tags:["global.ignore.kill","switch.welcome.actor"],data:{start:342},Rotation:[100f,86f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDE1NThkOTEzM2JiNWQwM2UzYTQ5MThiOTM4YmViYzY5NDQyYTIxMjc3NmUzNGI3MWM3NmFmNzU5MTc2MjVhZiIsICJtZXRhZGF0YSI6IHsibW9kZWwiOiAic2xpbSJ9fX19"}]},equipment:{mainhand:{id:"red_wool"},head:{id:"turtle_helmet"}}}
summon mannequin 10050.5 141 -11957.6 {Tags:["global.ignore.kill","switch.welcome.actor"],data:{start:456},Rotation:[180f,78f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvMmY3ZjcwMmVlZjdiYTUzZGIxYzY2NjBlNDU1MTBhZmI1ZTIyN2NiOGRhODcwOTI2YzAzZWZjYmJmMTQxMTYxMyJ9fX0="}]},equipment:{mainhand:{id:"moss_block"},legs:{id:"leather_leggings"}}}
summon mannequin 10057.7 141 -11945.5 {Tags:["global.ignore.kill","switch.welcome.actor"],data:{start:570},Rotation:[-90f,78f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvYzM2ODhlOTYxMDBiMjU4ZjZhZTgwMjA1NDRlZTFiMzI0ZTgwMzVhM2Q0YWRhNDlmODhmZGNjNTIxNTk3MGQxNiJ9fX0="}]},equipment:{mainhand:{id:"bamboo_block"},feet:{id:"diamond_boots"}}}

