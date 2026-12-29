
#> switch:suggestions/take_draft
#
# @executed	as the player & at current position
#
# @within	switch:suggestions/give with storage switch:suggestions given
#
# @args		id (int)
#

$data modify storage switch:suggestions given.pages set from storage switch:suggestions drafts[{id:$(id)}].pages

