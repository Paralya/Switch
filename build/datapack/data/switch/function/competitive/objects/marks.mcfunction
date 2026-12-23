
#> switch:competitive/objects/marks
#
# @within	switch:competitive/board/next_group with storage switch:competitive temp.row
#
# @args		group (unknown)
#

data modify storage switch:competitive temp.row.marks set value [{text:""}]
$execute if score #sign_lang switch.competitive matches 0 run execute if score #group_$(group) switch.competitive.hexed matches 1 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耫","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Maudit 1   ", "color": "#B56BFF"}]
$execute if score #sign_lang switch.competitive matches 1 run execute if score #group_$(group) switch.competitive.hexed matches 1 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耫","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Cursed 1   ", "color": "#B56BFF"}]
$execute if score #sign_lang switch.competitive matches 0 run execute if score #group_$(group) switch.competitive.hexed matches 2 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耫","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Maudit 2   ", "color": "#B56BFF"}]
$execute if score #sign_lang switch.competitive matches 1 run execute if score #group_$(group) switch.competitive.hexed matches 2 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耫","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Cursed 2   ", "color": "#B56BFF"}]
$execute if score #sign_lang switch.competitive matches 0 run execute if score #group_$(group) switch.competitive.hexed matches 3 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耫","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Maudit 3   ", "color": "#B56BFF"}]
$execute if score #sign_lang switch.competitive matches 1 run execute if score #group_$(group) switch.competitive.hexed matches 3 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耫","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Cursed 3   ", "color": "#B56BFF"}]
$execute if score #sign_lang switch.competitive matches 0 run execute if score #group_$(group) switch.competitive.blessed matches 1 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耬","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Béni 1   ", "color": "#FFE04A"}]
$execute if score #sign_lang switch.competitive matches 1 run execute if score #group_$(group) switch.competitive.blessed matches 1 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耬","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Blessed 1   ", "color": "#FFE04A"}]
$execute if score #sign_lang switch.competitive matches 0 run execute if score #group_$(group) switch.competitive.blessed matches 2 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耬","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Béni 2   ", "color": "#FFE04A"}]
$execute if score #sign_lang switch.competitive matches 1 run execute if score #group_$(group) switch.competitive.blessed matches 2 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耬","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Blessed 2   ", "color": "#FFE04A"}]
$execute if score #sign_lang switch.competitive matches 0 run execute if score #group_$(group) switch.competitive.blessed matches 3 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耬","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Béni 3   ", "color": "#FFE04A"}]
$execute if score #sign_lang switch.competitive matches 1 run execute if score #group_$(group) switch.competitive.blessed matches 3 run data modify storage switch:competitive temp.row.marks append value ["", {"text": "耬","font": "switch:renders",  "color": "#FFFFFF", "shadow_color": 0}, {"text": " Blessed 3   ", "color": "#FFE04A"}]

