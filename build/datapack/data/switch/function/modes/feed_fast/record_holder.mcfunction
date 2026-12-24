
#> switch:modes/feed_fast/record_holder
#
# @executed	as @a[tag=switch.temp.record,limit=1]
#
# @within	switch:modes/feed_fast/record_save [ as @a[tag=switch.temp.record,limit=1] ]
#

function switch:utils/read_profile
data modify storage switch:records feed_fast.player set from storage switch:temp profile.name

