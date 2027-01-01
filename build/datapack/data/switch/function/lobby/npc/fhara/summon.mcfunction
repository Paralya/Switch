
#> switch:lobby/npc/fhara/summon
#
# @executed	positioned 2.49 70.26 23.07
#
# @within	switch:lobby/npc/fhara/tick
#

# Summon
summon interaction ~ ~2.5 ~ {UUID:uuid("20180612-2024-2025-2026-300000000021"),Tags:["switch.npc","switch.npc.fhara","detached"],height:-2.5f,response:0b,Passengers:[{id:"minecraft:armor_stand",UUID:uuid("20180612-2024-2025-2026-300000000022"),Tags:["switch.npc","switch.npc.fhara","switch.npc.body_locked","detached"],Marker:true,Rotation:[9.47522f,0f],Invulnerable:true,PersistenceRequired:true,NoBasePlate:true,NoGravity:true,ShowArms:true,DisabledSlots:4144959,Pose:{Head:[0f,0f,1f],LeftLeg:[332f,8f,352f],RightLeg:[326f,6f,0f],LeftArm:[344f,356f,0f],RightArm:[13f,352f,149f],Body:[0f,4f,0f]},equipment:{feet:{id:"leather_boots",count:1,components:{dyed_color:13607145}},legs:{id:"leather_leggings",count:1,components:{dyed_color:13607145}},chest:{id:"leather_chestplate",count:1,components:{dyed_color:13607145}},head:{id:"player_head",count:1,components:{profile:{name:"Fhara"}}},offhand:{id:"blue_orchid",count:1}}}]}

# Register the interaction entity right click event
execute as @n[type=interaction,tag=switch.npc.fhara] run function #bs.interaction:on_right_click { run: "function switch:lobby/npc/fhara/on_right_click", executor: "source" }

