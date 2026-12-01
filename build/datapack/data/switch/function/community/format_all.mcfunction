
#> switch:community/format_all
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:community/menu
#

scoreboard players operation #value switch.community = #games switch.community
function switch:community/format
data modify storage switch:community values.games set from storage switch:community number

scoreboard players operation #value switch.community = #kills switch.community
function switch:community/format
data modify storage switch:community values.kills set from storage switch:community number

scoreboard players operation #value switch.community = #deaths switch.community
function switch:community/format
data modify storage switch:community values.deaths set from storage switch:community number

scoreboard players operation #value switch.community = #wins switch.community
function switch:community/format
data modify storage switch:community values.wins set from storage switch:community number

scoreboard players operation #value switch.community = #hours switch.community
function switch:community/format
data modify storage switch:community values.hours set from storage switch:community number

scoreboard players operation #value switch.community = #advancements switch.community
function switch:community/format
data modify storage switch:community values.advancements set from storage switch:community number

scoreboard players operation #value switch.community = #ratings switch.community
function switch:community/format
data modify storage switch:community values.ratings set from storage switch:community number

scoreboard players operation #value switch.community = #players switch.community
function switch:community/format
data modify storage switch:community values.players set from storage switch:community number

scoreboard players operation #value switch.community = #online_record switch.community
function switch:community/format
data modify storage switch:community values.online_record set from storage switch:community number

scoreboard players operation #value switch.community = #winners switch.community
function switch:community/format
data modify storage switch:community values.winners set from storage switch:community number

scoreboard players operation #value switch.community = #jumpers switch.community
function switch:community/format
data modify storage switch:community values.jumpers set from storage switch:community number

scoreboard players operation #value switch.community = #world_tour switch.community
function switch:community/format
data modify storage switch:community values.world_tour set from storage switch:community number

scoreboard players operation #value switch.community = #sapphires_spent switch.community
function switch:community/format
data modify storage switch:community values.sapphires_spent set from storage switch:community number

