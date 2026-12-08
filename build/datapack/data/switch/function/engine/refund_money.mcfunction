
#> switch:engine/refund_money
#
# @executed	as @a[team=switch.tutorial] & at @s
#
# @within	switch:shop/pitchout {amount:40}
#			switch:shop/pitchout {amount:80}
#			switch:shop/pitchout {amount:120}
#			switch:shop/pitchout {amount:160}
#			switch:shop/pitchout {amount:200}
#			switch:shop/pitchout {amount:64}
#			switch:shop/pitchout {amount:128}
#			switch:shop/infected {amount:40}
#			switch:shop/infected {amount:80}
#			switch:shop/infected {amount:120}
#			switch:shop/infected {amount:160}
#			switch:shop/infected {amount:200}
#			switch:shop/infected {amount:240}
#			switch:shop/infected {amount:280}
#			switch:shop/infected {amount:320}
#			switch:shop/infected {amount:360}
#			switch:shop/infected {amount:400}
#			switch:shop/spleef {amount:40}
#			switch:shop/spleef {amount:80}
#			switch:shop/spleef {amount:120}
#			switch:shop/spleef {amount:160}
#			switch:shop/spleef {amount:200}
#			switch:shop/spleef {amount:240}
#			switch:shop/spleef {amount:280}
#			switch:shop/spleef {amount:320}
#			switch:shop/spleef {amount:360}
#			switch:shop/spleef {amount:400}
#			switch:shop/sheepwars {amount:80}
#			switch:shop/sheepwars {amount:120}
#			switch:shop/sheepwars {amount:160}
#			switch:shop/sheepwars {amount:200}
#			switch:shop/spectres_game {amount:40}
#			switch:shop/spectres_game {amount:80}
#			switch:shop/spectres_game {amount:120}
#			switch:shop/spectres_game {amount:160}
#			switch:shop/spectres_game {amount:200}
#			switch:shop/spectres_game {amount:240}
#			switch:shop/spectres_game {amount:280}
#			switch:shop/spectres_game {amount:320}
#			switch:shop/spectres_game {amount:360}
#			switch:shop/de_a_coudre {amount:80}
#			switch:shop/de_a_coudre {amount:240}
#			switch:shop/de_a_coudre {amount:400}
#			switch:shop/de_a_coudre {amount:160}
#			switch:shop/de_a_coudre {amount:320}
#			switch:shop/fish_fight {amount:80}
#			switch:shop/fish_fight {amount:160}
#			switch:shop/fish_fight {amount:240}
#			switch:shop/fish_fight {amount:320}
#			switch:shop/fish_fight {amount:400}
#			switch:shop/murder_mystery {amount:40}
#			switch:shop/murder_mystery {amount:80}
#			switch:shop/murder_mystery {amount:120}
#			switch:shop/murder_mystery {amount:160}
#			switch:shop/murder_mystery {amount:200}
#			switch:shop/murder_mystery {amount:240}
#			switch:shop/murder_mystery {amount:280}
#			switch:shop/murder_mystery {amount:320}
#			switch:shop/murder_mystery {amount:360}
#			switch:shop/murder_mystery {amount:400}
#			switch:shop/race {amount:80}
#			switch:shop/race {amount:200}
#			switch:shop/race {amount:400}
#			switch:shop/cosmetics {amount:200}
#			switch:shop/cosmetics {amount:400}
#			switch:shop/cosmetics {amount:80}
#			switch:shop/cosmetics {amount:240}
#			switch:shop/cosmetics {amount:160}
#			switch:shop/cosmetics {amount:320}
#
# @args		amount (int)
#

$scoreboard players add @s switch.money $(amount)
$scoreboard players remove #sapphires_spent switch.community $(amount)
return 1

