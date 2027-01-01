
#> switch:lobby/npc/talk/advance
#
# @executed	positioned -22 69.8 3 & as @a[scores={switch.npc.page=1..7}]
#
# @within	switch:lobby/npc/ofchara/talk
#			switch:lobby/npc/fhara/talk
#

scoreboard players add @s switch.npc.tick 1
execute if score @s switch.npc.hold matches 1.. run scoreboard players remove @s switch.npc.hold 1

# Eyes closed for a moment, twice in a loop
execute store result score #blink switch.data run time query gametime
scoreboard players operation #blink switch.data %= #npc_loop switch.data
data modify storage switch:npc face set value ""
execute if score #blink switch.data matches 40..42 run data modify storage switch:npc face set value ""
execute if score #blink switch.data matches 118..120 run data modify storage switch:npc face set value ""

# What the box does, since when
execute store result storage switch:npc start int 1 run scoreboard players get @s switch.npc.start
execute if score @s switch.npc.tick matches ..16 run function switch:lobby/npc/talk/read_moment with storage switch:npc

