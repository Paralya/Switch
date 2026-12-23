
#> switch:competitive/board/add_name
#
# @executed	positioned -8.500 112.550 -2035.9
#
# @within	switch:competitive/board/row_8 with storage switch:competitive temp.members[0]
#			switch:competitive/board/row_16 with storage switch:competitive temp.members[0]
#			switch:competitive/board/row_24 with storage switch:competitive temp.members[0]
#			switch:competitive/board/add_name with storage switch:competitive temp.members[0]
#
# @args		name (unknown)
#

$data modify storage switch:competitive temp.names append value [{object:"player",player:{name:"$(name)"}},{text:" $(name)  ",color:"white"}]
data remove storage switch:competitive temp.members[0]
execute if data storage switch:competitive temp.members[0] run function switch:competitive/board/add_name with storage switch:competitive temp.members[0]

