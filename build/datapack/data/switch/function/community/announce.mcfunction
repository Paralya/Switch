
#> switch:community/announce
#
# @within	switch:community/announce_ready with storage switch:community ready[0]
#
# @args		id (unknown)
#			frozen (unknown)
#			fr (unknown)
#			reward (unknown)
#			en (unknown)
#

$scoreboard players set #frozen_$(id) switch.community $(frozen)

$tellraw @a[scores={switch.lang=0}] [{"text":"★ ","color":"#FFA600"},{"text":"La communauté $(fr) !","color":"#FFE60A"},{"text":"\nLes $(frozen) premiers inscrits reçoivent ","color":"#AEBBD0"},{"text":"$(reward) Saphirs","color":"#00E5FF"},{"text":". ","color":"#AEBBD0"},{"text":"[Voir les paliers]","color":"#FF8FD8","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":"Ouvrir les objectifs communautaires"}}]
$tellraw @a[scores={switch.lang=1}] [{"text":"★ ","color":"#FFA600"},{"text":"The community $(en)!","color":"#FFE60A"},{"text":"\nThe first $(frozen) registered players receive ","color":"#AEBBD0"},{"text":"$(reward) Sapphires","color":"#00E5FF"},{"text":". ","color":"#AEBBD0"},{"text":"[See the tiers]","color":"#FF8FD8","click_event":{"action":"run_command","command":"/trigger switch.trigger.succes set 401"},"hover_event":{"action":"show_text","value":"Open the community goals"}}]

# The advancement toast plays the challenge sound for those who receive it
$execute as @a[scores={switch.lang=0..}] unless score @s switch.id matches ..$(frozen) at @s run playsound minecraft:ui.toast.challenge_complete master @s
$execute as @a if score @s switch.id matches ..$(frozen) run advancement grant @s only switch:community/$(id)

