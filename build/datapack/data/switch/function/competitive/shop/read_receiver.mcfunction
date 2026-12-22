
#> switch:competitive/shop/read_receiver
#
# @executed	as @a[sort=random] & at @s
#
# @within	switch:competitive/shop/show_amounts with storage switch:competitive temp
#
# @args		receiver (unknown)
#

$data modify storage switch:competitive temp.gift set from storage switch:competitive groups.$(receiver)

