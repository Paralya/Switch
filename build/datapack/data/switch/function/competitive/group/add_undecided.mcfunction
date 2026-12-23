
#> switch:competitive/group/add_undecided
#
# @executed	as @a[tag=!detached]
#
# @within	switch:competitive/group/name_undecided with storage switch:competitive temp
#
# @args		name (unknown)
#

$data modify storage switch:competitive temp.names append value ["",{object:"player",player:{name:"$(name)"}},{text:"\u00a0$(name)   ",color:"yellow"}]

