
#> switch:engine/spend_money
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/coupdetat/launch_vote {amount:100}
#			switch:shop/pitchout {amount:50}
#			switch:shop/pitchout {amount:100}
#			switch:shop/pitchout {amount:150}
#			switch:shop/pitchout {amount:200}
#			switch:shop/pitchout {amount:250}
#			switch:shop/pitchout {amount:80}
#			switch:shop/pitchout {amount:160}
#			switch:shop/infected {amount:50}
#			switch:shop/infected {amount:100}
#			switch:shop/infected {amount:150}
#			switch:shop/infected {amount:200}
#			switch:shop/infected {amount:250}
#			switch:shop/infected {amount:300}
#			switch:shop/infected {amount:350}
#			switch:shop/infected {amount:400}
#			switch:shop/infected {amount:450}
#			switch:shop/infected {amount:500}
#			switch:shop/spleef {amount:50}
#			switch:shop/spleef {amount:100}
#			switch:shop/spleef {amount:150}
#			switch:shop/spleef {amount:200}
#			switch:shop/spleef {amount:250}
#			switch:shop/spleef {amount:300}
#			switch:shop/spleef {amount:350}
#			switch:shop/spleef {amount:400}
#			switch:shop/spleef {amount:450}
#			switch:shop/spleef {amount:500}
#			switch:shop/sheepwars {amount:100}
#			switch:shop/sheepwars {amount:150}
#			switch:shop/sheepwars {amount:200}
#			switch:shop/sheepwars {amount:250}
#			switch:shop/spectres_game {amount:50}
#			switch:shop/spectres_game {amount:100}
#			switch:shop/spectres_game {amount:150}
#			switch:shop/spectres_game {amount:200}
#			switch:shop/spectres_game {amount:250}
#			switch:shop/spectres_game {amount:300}
#			switch:shop/spectres_game {amount:350}
#			switch:shop/spectres_game {amount:400}
#			switch:shop/spectres_game {amount:450}
#			switch:shop/de_a_coudre {amount:100}
#			switch:shop/de_a_coudre {amount:300}
#			switch:shop/de_a_coudre {amount:500}
#			switch:shop/de_a_coudre {amount:200}
#			switch:shop/de_a_coudre {amount:400}
#			switch:shop/fish_fight {amount:100}
#			switch:shop/fish_fight {amount:200}
#			switch:shop/fish_fight {amount:300}
#			switch:shop/fish_fight {amount:400}
#			switch:shop/fish_fight {amount:500}
#			switch:shop/murder_mystery {amount:50}
#			switch:shop/murder_mystery {amount:100}
#			switch:shop/murder_mystery {amount:150}
#			switch:shop/murder_mystery {amount:200}
#			switch:shop/murder_mystery {amount:250}
#			switch:shop/murder_mystery {amount:300}
#			switch:shop/murder_mystery {amount:350}
#			switch:shop/murder_mystery {amount:400}
#			switch:shop/murder_mystery {amount:450}
#			switch:shop/murder_mystery {amount:500}
#			switch:shop/race {amount:100}
#			switch:shop/race {amount:250}
#			switch:shop/race {amount:500}
#			switch:shop/cosmetics {amount:250}
#			switch:shop/cosmetics {amount:500}
#			switch:shop/cosmetics {amount:100}
#			switch:shop/cosmetics {amount:300}
#			switch:shop/cosmetics {amount:200}
#			switch:shop/cosmetics {amount:400}
#
# @args		amount (int)
#

$scoreboard players remove @s switch.money $(amount)
$scoreboard players add #sapphires_spent switch.community $(amount)
return 1

