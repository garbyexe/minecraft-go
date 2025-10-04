tag @s remove board-init
tag @s add board
rotate @s facing entity @p[advancements={garby.go:place_board=true}]
execute at @s as @s[y_rotation=-45..45] run tp @s ~ ~ ~ 0 0
execute at @s as @s[y_rotation=45..134] run tp @s ~ ~ ~ 90 0
execute at @s as @s[y_rotation=135..180] run tp @s ~ ~ ~ 180 0
execute at @s as @s[y_rotation=-180..-135] run tp @s ~ ~ ~ 180 0
execute at @s as @s[y_rotation=-134..-45] run tp @s ~ ~ ~ 270 0

execute as @s at @s run function garby.go:board_creator_generated

execute as @e[tag=board_segment,tag=garby.go,type=minecraft:block_display,distance=..0.01] run data modify entity @s Rotation set from entity @e[tag=board,tag=garby.go,type=minecraft:block_display,distance=..0.01,limit=1,sort=nearest] Rotation

execute rotated as @s run summon minecraft:interaction ^0.5 ^ ^0.5 {height:0.1f,width:1.75, Tags:["garby.go","board_interaction"],data:{"garby.go.board":1b}}
