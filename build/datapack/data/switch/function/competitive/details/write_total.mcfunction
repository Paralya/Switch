
#> switch:competitive/details/write_total
#
# @executed	as @e[type=text_display,tag=switch.details.number]
#
# @within	switch:competitive/details/conclude with storage switch:competitive temp
#
# @args		color (unknown)
#

$data modify entity @s text set value ["", {"text": "", "bold": true, "color": "$(color)", "extra": [{"score": {"name": "@s", "objective": "switch.competitive.key"}}, {"text": " pts"}]}, {"nbt": "temp.filler", "storage": "switch:competitive", "interpret": true}]

