
#> switch:player/jump_timer/migrate_entry
#
# @within	switch:player/jump_timer/migrate_loop with storage switch:temp jt_mig
#
# @args		jump (unknown)
#			name (unknown)
#

$execute unless data storage switch:jumps $(jump)[{name:"$(name)"}] run data modify storage switch:jumps practice.$(jump) append from storage switch:temp jt_mig_src[0]

