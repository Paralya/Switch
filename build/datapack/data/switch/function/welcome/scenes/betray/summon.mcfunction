
#> switch:welcome/scenes/betray/summon
#
# @executed	in minecraft:overworld
#
# @within	switch:welcome/scenes/betray/start [ in minecraft:overworld ]
#

execute positioned 2076 123 2080 run kill @e[tag=switch.welcome.prop,distance=..48]

summon mannequin 2068.8 123 2080.6 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNjFkNmEyYzcyNDhjMjNlYWQwOThhMmNjY2E3MGNkZjNkN2Y3ZTk5YTkzMmVjMGNiM2YwMDBmMWQzMzJiMDYyYSIsICJtZXRhZGF0YSI6IHsibW9kZWwiOiAic2xpbSJ9fX19"}]},equipment:{mainhand:{id:"bow",components:{enchantments:{power:1}}},chest:{id:"diamond_chestplate"},legs:{id:"iron_leggings",components:{enchantments:{protection:2}}},feet:{id:"iron_boots",components:{enchantments:{protection:2}}}}}
execute positioned 2068.8 123 2080.6 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 0
execute positioned 2068.8 123 2080.6 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 2067.1 123 2079.8 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNTE1YWExY2Q2OGJjYTRlMzQ5Y2I0MmQyODA1N2ZkOWRkZTllOTQ3OTE0ZTE2MDcyMGFkY2E5ZjI5MDk3OWQ5ZSJ9fX0="}]},equipment:{mainhand:{id:"iron_sword",components:{enchantments:{sharpness:2}}},chest:{id:"iron_chestplate",components:{enchantments:{protection:1}}},legs:{id:"diamond_leggings"},feet:{id:"iron_boots",components:{enchantments:{protection:2}}}}}
execute positioned 2067.1 123 2079.8 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 118
execute positioned 2067.1 123 2079.8 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 2066.0 123 2081.4 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvNDczMjhjYzQ5ZDkwYjJjMGEzZDU2NGE2MzkwMTNlMWMzMzVmNmQxMTA5MTNjOTBhMzE2Yzg0NGQ4NjU5YzNkZCJ9fX0="}]},equipment:{mainhand:{id:"water_bucket"},chest:{id:"iron_chestplate",components:{enchantments:{protection:1}}},legs:{id:"iron_leggings",components:{enchantments:{protection:2}}},feet:{id:"diamond_boots"}}}
execute positioned 2066.0 123 2081.4 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 236
execute positioned 2066.0 123 2081.4 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 2064.6 124 2080.2 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,profile:{properties:[{name:"textures",value:"eyJ0ZXh0dXJlcyI6IHsiU0tJTiI6IHsidXJsIjogImh0dHA6Ly90ZXh0dXJlcy5taW5lY3JhZnQubmV0L3RleHR1cmUvZWI4OGIzOTI0Y2E2MmMyMTMwZTA4ZWQwOTQ0MDA5OTcxZmZlYzA4MWE5ZTNjOWMyYzRiNjI2YzY0ZGRkYjBhZSIsICJtZXRhZGF0YSI6IHsibW9kZWwiOiAic2xpbSJ9fX19"}]},equipment:{mainhand:{id:"golden_apple"},chest:{id:"diamond_chestplate"},legs:{id:"diamond_leggings"},feet:{id:"iron_boots",components:{enchantments:{protection:2}}}}}
execute positioned 2064.6 124 2080.2 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 354
execute positioned 2064.6 124 2080.2 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon mannequin 2063.4 124 2081.1 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[-90f,0f],DeathTime:19s,immovable:true,NoGravity:true,Silent:true,hide_description:true,equipment:{mainhand:{id:"oak_planks"},chest:{id:"iron_chestplate",components:{enchantments:{protection:1}}},legs:{id:"diamond_leggings"},feet:{id:"iron_boots",components:{enchantments:{protection:2}}}}}
execute positioned 2063.4 124 2081.1 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 472
execute positioned 2063.4 124 2081.1 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with player_head
execute positioned 2063.4 124 2081.1 run item modify entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand {type:"minecraft:fill_player_head",entity:"this"}
execute positioned 2063.4 124 2081.1 as @e[tag=switch.welcome.new,limit=1,distance=..1] run data modify entity @s profile set from entity @s equipment.offhand.components."minecraft:profile"
execute positioned 2063.4 124 2081.1 run item replace entity @e[tag=switch.welcome.new,limit=1,distance=..1] weapon.offhand with air
execute positioned 2063.4 124 2081.1 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

summon text_display 2075.8 124.3 2081.9 {Tags:["global.ignore.kill","switch.welcome.actor","switch.welcome.new"],Rotation:[0f,0f],text:"🤫",billboard:"center",background:0,brightness:{sky:15,block:15},transformation:{translation:[0.000f,-0.000f,0f],scale:[0f,0f,0f],left_rotation:{axis:[0f,0f,1f],angle:0f},right_rotation:{axis:[0f,0f,1f],angle:0f}}}
execute positioned 2075.8 124.3 2081.9 run scoreboard players set @e[tag=switch.welcome.new,limit=1,distance=..1] switch.data 590
execute positioned 2075.8 124.3 2081.9 run tag @e[tag=switch.welcome.new,limit=1,distance=..1] remove switch.welcome.new

