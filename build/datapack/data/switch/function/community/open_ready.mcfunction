
#> switch:community/open_ready
#
# @within	switch:community/announce_ready
#			switch:community/open_ready
#

function switch:community/open with storage switch:community ready[0]
data remove storage switch:community ready[0]
execute if data storage switch:community ready[0] run function switch:community/open_ready

