
#> switch:player/translations/trigger_coupdetat_player_vote
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:player/trigger/coupdetat/player_vote
#

# French
tellraw @a[scores={switch.lang=0},tag=!detached] [{"selector":"@s","color":"#2EFF8B"},{"text":" soutient le coup d'état ["},{"score":{"name":"#votes","objective":"switch.data"},"color":"#00E5FF"},{"text":"/"},{"score":{"name":"#votes_max","objective":"switch.data"},"color":"#00E5FF"},{"text":"], verdict en fin de partie"}]

# English
tellraw @a[scores={switch.lang=1},tag=!detached] [{"selector":"@s","color":"#2EFF8B"},{"text":" supports the coup d'état ["},{"score":{"name":"#votes","objective":"switch.data"},"color":"#00E5FF"},{"text":"/"},{"score":{"name":"#votes_max","objective":"switch.data"},"color":"#00E5FF"},{"text":"], result after the game"}]

