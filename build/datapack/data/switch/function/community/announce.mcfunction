
#> switch:community/announce
#
# @executed	as @a[scores={switch.lang=0..}] & at @s
#
# @within	switch:community/announce_ready [ as @a[scores={switch.lang=0..}] & at @s ]
#

data modify storage switch:community start set value {fr:"La communauté ",en:"The community "}
execute if function switch:community/receive_all run return 1

data modify storage switch:community told set from storage switch:community announced
function switch:community/tell
playsound minecraft:ui.toast.challenge_complete master @s

