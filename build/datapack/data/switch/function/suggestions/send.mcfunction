
#> switch:suggestions/send
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/sign with storage switch:suggestions temp
#
# @args		id (unknown)
#

$data remove storage switch:suggestions drafts[{id:$(id)}]
scoreboard players set #sent switch.data 1
scoreboard players add #suggestions switch.id 1
data modify storage switch:suggestions list append value {done:0b}
execute store result storage switch:suggestions list[-1].n int 1 run scoreboard players get #suggestions switch.id
data modify storage switch:suggestions list[-1].id set from storage switch:suggestions temp.id
data modify storage switch:suggestions list[-1].author set from storage switch:suggestions temp.author
data modify storage switch:suggestions list[-1].title set from storage switch:suggestions temp.title
data modify storage switch:suggestions list[-1].pages set from storage switch:suggestions temp.pages

playsound entity.experience_orb.pickup ambient @s
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Merci, votre suggestion est envoyée : ", {"nbt": "temp.title", "storage": "switch:suggestions", "interpret": true, "color": "#FFE60A"}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Thank you, your suggestion is sent: ", {"nbt": "temp.title", "storage": "switch:suggestions", "interpret": true, "color": "#FFE60A"}]
function switch:suggestions/notify with storage switch:suggestions list[-1]

