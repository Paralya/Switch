
#> switch:community/announce_ready
#
# @within	switch:community/announce_ready
#			switch:community/second
#			switch:community/announce_in_lobby
#

function switch:community/announce with storage switch:community ready[0]
data remove storage switch:community ready[0]
execute if data storage switch:community ready[0] run function switch:community/announce_ready

