
#> switch:maps/survival/jn_countries_castle/regeneration_on_marker
#
# @within	switch:maps/survival/jn_countries_castle/regenerate
#

execute store result entity @s Pos[1] double 1 run scoreboard players get #rg_jn_countries_castle_y switch.data

execute if score #rg_jn_countries_castle_mod switch.data matches 0 at @s in switch:game run particle cloud -1996 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 0 at @s run clone from minecraft:overworld -2000 ~ 10000 -1992 ~ 10120 to switch:game -2000 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 1 at @s in switch:game run particle cloud -1987 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 1 at @s run clone from minecraft:overworld -1991 ~ 10000 -1983 ~ 10120 to switch:game -1991 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 2 at @s in switch:game run particle cloud -1978 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 2 at @s run clone from minecraft:overworld -1982 ~ 10000 -1973 ~ 10120 to switch:game -1982 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 3 at @s in switch:game run particle cloud -1968 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 3 at @s run clone from minecraft:overworld -1972 ~ 10000 -1964 ~ 10120 to switch:game -1972 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 4 at @s in switch:game run particle cloud -1959 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 4 at @s run clone from minecraft:overworld -1963 ~ 10000 -1955 ~ 10120 to switch:game -1963 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 5 at @s in switch:game run particle cloud -1950 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 5 at @s run clone from minecraft:overworld -1954 ~ 10000 -1946 ~ 10120 to switch:game -1954 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 6 at @s in switch:game run particle cloud -1941 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 6 at @s run clone from minecraft:overworld -1945 ~ 10000 -1936 ~ 10120 to switch:game -1945 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 7 at @s in switch:game run particle cloud -1931 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 7 at @s run clone from minecraft:overworld -1935 ~ 10000 -1927 ~ 10120 to switch:game -1935 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 8 at @s in switch:game run particle cloud -1922 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 8 at @s run clone from minecraft:overworld -1926 ~ 10000 -1918 ~ 10120 to switch:game -1926 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 9 at @s in switch:game run particle cloud -1913 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 9 at @s run clone from minecraft:overworld -1917 ~ 10000 -1909 ~ 10120 to switch:game -1917 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 10 at @s in switch:game run particle cloud -1904 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 10 at @s run clone from minecraft:overworld -1908 ~ 10000 -1899 ~ 10120 to switch:game -1908 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 11 at @s in switch:game run particle cloud -1894 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 11 at @s run clone from minecraft:overworld -1898 ~ 10000 -1890 ~ 10120 to switch:game -1898 ~0 10000 strict replace force

execute if score #rg_jn_countries_castle_mod switch.data matches 12 at @s in switch:game run particle cloud -1885 ~0.5 10060 4 0 30 0 250 force
execute if score #rg_jn_countries_castle_mod switch.data matches 12 at @s run clone from minecraft:overworld -1889 ~ 10000 -1880 ~ 10120 to switch:game -1889 ~0 10000 strict replace force

scoreboard players add #rg_jn_countries_castle_mod switch.data 1
execute if score #rg_jn_countries_castle_mod switch.data matches 13 in switch:game run kill @e[type=item,x=-1940,y=100,z=10060,distance=..1000]
execute if score #rg_jn_countries_castle_mod switch.data matches 13 run scoreboard players add #rg_jn_countries_castle_y switch.data 1
execute if score #rg_jn_countries_castle_mod switch.data matches 13 run scoreboard players set #rg_jn_countries_castle_mod switch.data 0

kill @s

