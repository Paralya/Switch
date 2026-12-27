
#> switch:player/jump_timer/migrate
#
# @within	switch:load
#

data modify storage switch:temp jt_mig set value {jump:"green"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.green
data modify storage switch:jumps practice.green set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"white"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.white
data modify storage switch:jumps practice.white set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"blue"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.blue
data modify storage switch:jumps practice.blue set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"yellow"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.yellow
data modify storage switch:jumps practice.yellow set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"red"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.red
data modify storage switch:jumps practice.red set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"brown"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.brown
data modify storage switch:jumps practice.brown set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"purple"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.purple
data modify storage switch:jumps practice.purple set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"dripstone"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.dripstone
data modify storage switch:jumps practice.dripstone set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"pink"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.pink
data modify storage switch:jumps practice.pink set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"bricks"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.bricks
data modify storage switch:jumps practice.bricks set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"obsidian"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.obsidian
data modify storage switch:jumps practice.obsidian set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"duality"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.duality
data modify storage switch:jumps practice.duality set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

data modify storage switch:temp jt_mig set value {jump:"graviglitch"}
data modify storage switch:temp jt_mig_src set from storage switch:jumps practice.graviglitch
data modify storage switch:jumps practice.graviglitch set value []
execute if data storage switch:temp jt_mig_src[0] run function switch:player/jump_timer/migrate_loop

