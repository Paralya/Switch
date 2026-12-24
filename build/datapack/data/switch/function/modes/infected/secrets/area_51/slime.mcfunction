
#> switch:modes/infected/secrets/area_51/slime
#
# @within	switch:modes/infected/secrets/area_51/_load
#

execute positioned 92 122 2087 as @e[type=slime,distance=..500] run function switch:utils/safe_kill
summon slime 92 122 2087 {Size:5,Silent:true,Tags:["switch.infected.slime"]}

