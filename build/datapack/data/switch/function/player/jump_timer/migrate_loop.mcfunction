
#> switch:player/jump_timer/migrate_loop
#
# @within	switch:player/jump_timer/migrate
#			switch:player/jump_timer/migrate_loop
#

data modify storage switch:temp jt_mig.name set from storage switch:temp jt_mig_src[0].name
function switch:player/jump_timer/migrate_entry with storage switch:temp jt_mig
data remove storage switch:temp jt_mig_src[0]
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

