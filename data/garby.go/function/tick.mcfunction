execute as @e[tag=garby.go,tag=board-init,type=block_display] at @s run function garby.go:compute_board


execute as @a[advancements={garby.go:place_board=true}] run advancement revoke @s only garby.go:place_board

execute as @e[tag=garby.go,tag=tile_interaction,type=minecraft:interaction,nbt={interaction:{}}] at @s run function garby.go:place_black
execute as @e[tag=garby.go,tag=tile_interaction,type=minecraft:interaction,nbt={attack:{}}] at @s run function garby.go:place_white
execute as @e[tag=garby.go,tag=board_interaction,type=interaction,nbt={attack:{}}] at @s run function garby.go:board_interaction