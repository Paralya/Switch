
#> switch:community/panel/second
#
# @executed	in minecraft:overworld & positioned 0 69 0
#
# @within	switch:lobby/second
#

execute store success score #panel_nearby switch.data positioned 6 71.5 6 if entity @a[distance=..24]
execute if score #panel_nearby switch.data matches 0 run return run kill 20180612-2024-2025-2026-301000000001

execute unless entity 20180612-2024-2025-2026-301000000001 run summon text_display 6 71.5 6 {UUID:uuid("20180612-2024-2025-2026-301000000001"),billboard:"vertical",alignment:"left",line_width:1000,default_background:true,Tags:["switch.community_panel"]}
function switch:community/panel/widest

scoreboard players operation #value switch.community = #games switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.games set from storage switch:community number
data modify storage switch:community pads.games set from storage switch:community pad
data modify storage switch:community star_pads.games set value {text:""}
execute if score #tier_games switch.community matches 10.. run data modify storage switch:community star_pads.games set value {text:""}

scoreboard players operation #value switch.community = #kills switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.kills set from storage switch:community number
data modify storage switch:community pads.kills set from storage switch:community pad
data modify storage switch:community star_pads.kills set value {text:""}
execute if score #tier_kills switch.community matches 10.. run data modify storage switch:community star_pads.kills set value {text:""}

scoreboard players operation #value switch.community = #deaths switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.deaths set from storage switch:community number
data modify storage switch:community pads.deaths set from storage switch:community pad
data modify storage switch:community star_pads.deaths set value {text:""}
execute if score #tier_deaths switch.community matches 10.. run data modify storage switch:community star_pads.deaths set value {text:""}

scoreboard players operation #value switch.community = #wins switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.wins set from storage switch:community number
data modify storage switch:community pads.wins set from storage switch:community pad
data modify storage switch:community star_pads.wins set value {text:""}
execute if score #tier_wins switch.community matches 10.. run data modify storage switch:community star_pads.wins set value {text:""}

scoreboard players operation #value switch.community = #hours switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.hours set from storage switch:community number
data modify storage switch:community pads.hours set from storage switch:community pad
data modify storage switch:community star_pads.hours set value {text:""}
execute if score #tier_hours switch.community matches 10.. run data modify storage switch:community star_pads.hours set value {text:""}

scoreboard players operation #value switch.community = #advancements switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.advancements set from storage switch:community number
data modify storage switch:community pads.advancements set from storage switch:community pad
data modify storage switch:community star_pads.advancements set value {text:""}
execute if score #tier_advancements switch.community matches 10.. run data modify storage switch:community star_pads.advancements set value {text:""}

scoreboard players operation #value switch.community = #ratings switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.ratings set from storage switch:community number
data modify storage switch:community pads.ratings set from storage switch:community pad
data modify storage switch:community star_pads.ratings set value {text:""}
execute if score #tier_ratings switch.community matches 10.. run data modify storage switch:community star_pads.ratings set value {text:""}

scoreboard players operation #value switch.community = #players switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.players set from storage switch:community number
data modify storage switch:community pads.players set from storage switch:community pad
data modify storage switch:community star_pads.players set value {text:""}
execute if score #tier_players switch.community matches 10.. run data modify storage switch:community star_pads.players set value {text:""}

scoreboard players operation #value switch.community = #online_record switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.online_record set from storage switch:community number
data modify storage switch:community pads.online_record set from storage switch:community pad
data modify storage switch:community star_pads.online_record set value {text:""}
execute if score #tier_online_record switch.community matches 10.. run data modify storage switch:community star_pads.online_record set value {text:""}

scoreboard players operation #value switch.community = #winners switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.winners set from storage switch:community number
data modify storage switch:community pads.winners set from storage switch:community pad
data modify storage switch:community star_pads.winners set value {text:""}
execute if score #tier_winners switch.community matches 10.. run data modify storage switch:community star_pads.winners set value {text:""}

scoreboard players operation #value switch.community = #jumpers switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.jumpers set from storage switch:community number
data modify storage switch:community pads.jumpers set from storage switch:community pad
data modify storage switch:community star_pads.jumpers set value {text:""}
execute if score #tier_jumpers switch.community matches 10.. run data modify storage switch:community star_pads.jumpers set value {text:""}

scoreboard players operation #value switch.community = #world_tour switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.world_tour set from storage switch:community number
data modify storage switch:community pads.world_tour set from storage switch:community pad
data modify storage switch:community star_pads.world_tour set value {text:""}
execute if score #tier_world_tour switch.community matches 10.. run data modify storage switch:community star_pads.world_tour set value {text:""}

scoreboard players operation #value switch.community = #sapphires_spent switch.community
function switch:community/format
function switch:community/panel/pad
data modify storage switch:community values.sapphires_spent set from storage switch:community number
data modify storage switch:community pads.sapphires_spent set from storage switch:community pad
data modify storage switch:community star_pads.sapphires_spent set value {text:""}
execute if score #tier_sapphires_spent switch.community matches 10.. run data modify storage switch:community star_pads.sapphires_spent set value {text:""}

data merge entity 20180612-2024-2025-2026-301000000001 {text:[{"text":"","font":"switch:community"},{"nbt":"title","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.games","storage":"switch:community","interpret":true},{"nbt":"star_pads.games","storage":"switch:community","interpret":true},{"text":"Games played"},{"nbt":"pads.games","storage":"switch:community","interpret":true},{"nbt":"values.games","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.games","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.kills","storage":"switch:community","interpret":true},{"nbt":"star_pads.kills","storage":"switch:community","interpret":true},{"text":"Kills"},{"nbt":"pads.kills","storage":"switch:community","interpret":true},{"nbt":"values.kills","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.kills","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.deaths","storage":"switch:community","interpret":true},{"nbt":"star_pads.deaths","storage":"switch:community","interpret":true},{"text":"Deaths"},{"nbt":"pads.deaths","storage":"switch:community","interpret":true},{"nbt":"values.deaths","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.deaths","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.wins","storage":"switch:community","interpret":true},{"nbt":"star_pads.wins","storage":"switch:community","interpret":true},{"text":"Victories"},{"nbt":"pads.wins","storage":"switch:community","interpret":true},{"nbt":"values.wins","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.wins","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.hours","storage":"switch:community","interpret":true},{"nbt":"star_pads.hours","storage":"switch:community","interpret":true},{"text":"Hours played"},{"nbt":"pads.hours","storage":"switch:community","interpret":true},{"nbt":"values.hours","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.hours","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.advancements","storage":"switch:community","interpret":true},{"nbt":"star_pads.advancements","storage":"switch:community","interpret":true},{"text":"Advancements"},{"nbt":"pads.advancements","storage":"switch:community","interpret":true},{"nbt":"values.advancements","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.advancements","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.ratings","storage":"switch:community","interpret":true},{"nbt":"star_pads.ratings","storage":"switch:community","interpret":true},{"text":"Ratings given"},{"nbt":"pads.ratings","storage":"switch:community","interpret":true},{"nbt":"values.ratings","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.ratings","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.players","storage":"switch:community","interpret":true},{"nbt":"star_pads.players","storage":"switch:community","interpret":true},{"text":"Players"},{"nbt":"pads.players","storage":"switch:community","interpret":true},{"nbt":"values.players","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.players","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.online_record","storage":"switch:community","interpret":true},{"nbt":"star_pads.online_record","storage":"switch:community","interpret":true},{"text":"Online record"},{"nbt":"pads.online_record","storage":"switch:community","interpret":true},{"nbt":"values.online_record","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.online_record","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.winners","storage":"switch:community","interpret":true},{"nbt":"star_pads.winners","storage":"switch:community","interpret":true},{"text":"Different winners"},{"nbt":"pads.winners","storage":"switch:community","interpret":true},{"nbt":"values.winners","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.winners","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.jumpers","storage":"switch:community","interpret":true},{"nbt":"star_pads.jumpers","storage":"switch:community","interpret":true},{"text":"5-jump players"},{"nbt":"pads.jumpers","storage":"switch:community","interpret":true},{"nbt":"values.jumpers","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.jumpers","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.world_tour","storage":"switch:community","interpret":true},{"nbt":"star_pads.world_tour","storage":"switch:community","interpret":true},{"text":"Each game played"},{"nbt":"pads.world_tour","storage":"switch:community","interpret":true},{"nbt":"values.world_tour","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.world_tour","storage":"switch:community","interpret":true},"\n",{"nbt":"stars.sapphires_spent","storage":"switch:community","interpret":true},{"nbt":"star_pads.sapphires_spent","storage":"switch:community","interpret":true},{"text":"Sapphires spent"},{"nbt":"pads.sapphires_spent","storage":"switch:community","interpret":true},{"nbt":"values.sapphires_spent","storage":"switch:community","interpret":true,"color":"#FFE60A"},{"nbt":"goal.sapphires_spent","storage":"switch:community","interpret":true}]}

