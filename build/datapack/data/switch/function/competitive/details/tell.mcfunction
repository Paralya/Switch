
#> switch:competitive/details/tell
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/final_rank with storage switch:competitive temp
#
# @args		group (unknown)
#

data modify storage switch:competitive temp.parts_fr set value []
data modify storage switch:competitive temp.parts_en set value []
$execute if score #group_$(group) switch.competitive.won matches 1.. run data modify storage switch:competitive temp.parts_fr append value {text:"+",color:"#8FC7E8",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.won"}},{text:" gagnés en jeu",color:"white"}]}
$execute if score #group_$(group) switch.competitive.won matches 1.. run data modify storage switch:competitive temp.parts_en append value {text:"+",color:"#8FC7E8",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.won"}},{text:" won in games",color:"white"}]}
$execute if score #group_$(group) switch.competitive.taken matches 1.. run data modify storage switch:competitive temp.parts_fr append value {text:"+",color:"#8CF03C",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.taken"}},{text:" volés",color:"white"}]}
$execute if score #group_$(group) switch.competitive.taken matches 1.. run data modify storage switch:competitive temp.parts_en append value {text:"+",color:"#8CF03C",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.taken"}},{text:" stolen",color:"white"}]}
$execute if score #group_$(group) switch.competitive.purchased matches 1.. run data modify storage switch:competitive temp.parts_fr append value {text:"+",color:"#FF9A3C",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.purchased"}},{text:" achetés",color:"white"}]}
$execute if score #group_$(group) switch.competitive.purchased matches 1.. run data modify storage switch:competitive temp.parts_en append value {text:"+",color:"#FF9A3C",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.purchased"}},{text:" bought",color:"white"}]}
$execute if score #group_$(group) switch.competitive.converted matches 1.. run data modify storage switch:competitive temp.parts_fr append value {text:"+",color:"#FFE04A",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.converted"}},{text:" convertis",color:"white"}]}
$execute if score #group_$(group) switch.competitive.converted matches 1.. run data modify storage switch:competitive temp.parts_en append value {text:"+",color:"#FFE04A",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.converted"}},{text:" converted",color:"white"}]}
$execute if score #group_$(group) switch.competitive.lost matches 1.. run data modify storage switch:competitive temp.parts_fr append value {text:"-",color:"#FF8A8A",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.lost"}},{text:" perdus",color:"white"}]}
$execute if score #group_$(group) switch.competitive.lost matches 1.. run data modify storage switch:competitive temp.parts_en append value {text:"-",color:"#FF8A8A",extra:[{score:{name:"#group_$(group)",objective:"switch.competitive.lost"}},{text:" lost",color:"white"}]}
tellraw @s[scores={switch.lang=0}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Vos points : ", {"nbt": "temp.parts_fr[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}]
tellraw @s[scores={switch.lang=1}] ["", {"nbt": "Paralya", "storage": "switch:main", "interpret": true}, " ", "Your points: ", {"nbt": "temp.parts_en[]", "storage": "switch:competitive", "interpret": true, "separator": ", "}]

