
#> switch:suggestions/list/add
#
# @within	switch:suggestions/list/next with storage switch:suggestions view.rest[0]
#
# @args		n (unknown)
#

$data modify storage switch:suggestions dialog.actions append value {"label": ["", {"object": "player", "player": {"name": ""}}, "  ", {"text": ""}, "  ", {"text": "", "color": "#00E5FF"}], "width": 200, "action": {"type": "run_command", "command": "/trigger switch.trigger.suggestions set $(n)0"}, "tooltip": {"text": ""}}
data modify storage switch:suggestions dialog.actions[-1].label[1].player.name set from storage switch:suggestions view.rest[0].author
data modify storage switch:suggestions dialog.actions[-1].label[3].text set from storage switch:suggestions view.rest[0].title
data modify storage switch:suggestions dialog.actions[-1].label[5].text set from storage switch:suggestions view.rest[0].author
data modify storage switch:suggestions dialog.actions[-1].tooltip.text set from storage switch:suggestions view.rest[0].pages[0].raw

