
#> switch:competitive/reveal/winner/say
#
# @within	switch:competitive/reveal/winner/open {index:$(index)}
#
# @args		index (unknown)
#

$execute if score @s switch.lang matches 0 run title @s actionbar ["",{text:"Prochain jeu : ",color:"#FFD24A"},{nbt:"selections[$(index)].display_name_fr",storage:"switch:main",interpret:true,bold:true}]
$execute if score @s switch.lang matches 1 run title @s actionbar ["",{text:"Next game: ",color:"#FFD24A"},{nbt:"selections[$(index)].display_name_en",storage:"switch:main",interpret:true,bold:true}]

