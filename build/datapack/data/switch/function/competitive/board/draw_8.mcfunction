
#> switch:competitive/board/draw_8
#
# @executed	in switch:game
#
# @within	switch:competitive/board/build [ in switch:game ]
#

execute if data storage switch:competitive temp.rows[0] positioned -8.500 112.550 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[0]
execute if data storage switch:competitive temp.rows[1] positioned -8.500 111.520 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[1]
execute if data storage switch:competitive temp.rows[2] positioned -8.500 110.490 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[2]
execute if data storage switch:competitive temp.rows[3] positioned -8.500 109.460 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[3]
execute if data storage switch:competitive temp.rows[4] positioned -8.500 108.430 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[4]
execute if data storage switch:competitive temp.rows[5] positioned -8.500 107.400 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[5]
execute if data storage switch:competitive temp.rows[6] positioned -8.500 106.370 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[6]
execute if data storage switch:competitive temp.rows[7] positioned -8.500 105.340 -2035.9 run function switch:competitive/board/row_8 with storage switch:competitive temp.rows[7]
schedule function switch:competitive/board/grow_8_0 5t replace

