execute positioned ^0.5 ^ ^0.5 positioned ~-1 ~ ~-1 run kill @e[dx=1,dy=1,dz=1,tag=garby.go,tag=board_tile]
execute positioned ^0.5 ^ ^0.5 positioned ~-1 ~ ~-1 run kill @e[dx=1,dy=1,dz=1,tag=garby.go,tag=board_segment]
kill @e[distance=..0.01,tag=board_segment]
kill @n[tag=board_interaction,distance=..1]
kill @s

