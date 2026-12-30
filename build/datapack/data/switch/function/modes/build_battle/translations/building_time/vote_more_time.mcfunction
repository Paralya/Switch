
#> switch:modes/build_battle/translations/building_time/vote_more_time
#
# @executed	as @a[tag=!detached,scores={switch.temp.theme_vote=1}] & at @s
#
# @within	switch:modes/build_battle/building_time/vote_more_time
#

# French
tellraw @a[scores={switch.lang=0},tag=!detached] [{"selector":"@s","color":"#2EFF8B"},{"text":" veut 2 minutes de plus ["},{"score":{"name":"#votes","objective":"switch.data"},"color":"#00E5FF"},{"text":"/"},{"score":{"name":"#votes_max","objective":"switch.data"},"color":"#00E5FF"},{"text":"]"}]

# English
tellraw @a[scores={switch.lang=1},tag=!detached] [{"selector":"@s","color":"#2EFF8B"},{"text":" wants 2 more minutes ["},{"score":{"name":"#votes","objective":"switch.data"},"color":"#00E5FF"},{"text":"/"},{"score":{"name":"#votes_max","objective":"switch.data"},"color":"#00E5FF"},{"text":"]"}]

