
#> switch:lobby/npc/ofchara/summon
#
# @executed	positioned -22 69.8 3
#
# @within	switch:lobby/npc/ofchara/tick
#

# Summon
summon interaction ~ ~2.5 ~ {UUID:uuid("20180612-2024-2025-2026-300000000011"),Tags:["switch.npc","switch.npc.ofchara","detached"],height:-2.5f,response:0b,Passengers:[{id:"minecraft:armor_stand",UUID:uuid("20180612-2024-2025-2026-300000000012"),Tags:["switch.npc","switch.npc.ofchara","switch.npc.body_locked","detached"],Marker:true,Rotation:[90.0f,0f],Invulnerable:true,PersistenceRequired:true,NoBasePlate:true,NoGravity:true,ShowArms:true,DisabledSlots:4144959,Pose:{Head:[0f,0f,1f],LeftLeg:[314f,8f,0f],RightLeg:[311f,4f,0f],LeftArm:[269f,60f,0f],RightArm:[344f,27f,25f]},equipment:{feet:{id:"leather_boots",count:1,components:{dyed_color:3145472}},legs:{id:"leather_leggings",count:1,components:{dyed_color:3145472}},chest:{id:"leather_chestplate",count:1,components:{dyed_color:3145472}},head:{id:"player_head",count:1,components:{profile:{name:"OfChara"}}},mainhand:{id:"amethyst_block",count:1}}}]}

# Register the interaction entity right click event
execute as @n[type=interaction,tag=switch.npc.ofchara] run function #bs.interaction:on_right_click { run: "function switch:lobby/npc/ofchara/on_right_click", executor: "source" }

