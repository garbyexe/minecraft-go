lines = 19
offset = -0.375
board_size = 1.75
gap_size = board_size/(lines+1)
additional_nbt= "Tags:[\"garby.go\",\"board_segment\"], block_state:{Name:\"minecraft:black_concrete\"}"
for i in range(0,lines):
    print(f"summon minecraft:block_display ~ ~ ~ {{transformation:{{translation:[ {round(offset+gap_size*(i+1),3)}f,0.1f,{round(offset+gap_size,3)}f],left_rotation:[0f,0f,0f,1f],scale:[0.004f,0.001f,{round(board_size-gap_size*2,3)}f],right_rotation:[0f,0f,0f,1f]}},{additional_nbt}}}")
print()
for i in range(0,lines):
    print(f"summon minecraft:block_display ~ ~ ~ {{transformation:{{translation:[ {round(offset+gap_size,3)}f,0.1f,{round(offset+gap_size*(i+1),3)}f],left_rotation:[0f,0f,0f,1f],scale:[{round(board_size-gap_size*2,3)}f,0.001f,0.004f],right_rotation:[0f,0f,0f,1f]}},{additional_nbt}}}")
print('\n')
dots = {(3,3),(3,9),(3,15),(9,3),(9,9),(9,15),(15,3),(15,9),(15,15)}
dot_thickness = 0.02
dot_offset = (dot_thickness/2) - (0.002/2)
for dot in dots:
    print(f"summon minecraft:block_display ~ ~ ~ {{transformation:{{translation:[ {round(offset+gap_size*(dot[0]+1)-dot_offset,3)}f,0.1f,{round(offset+gap_size*(dot[1]+1)-dot_offset,3)}f],left_rotation:[0f,0f,0f,1f],scale:[{dot_thickness}f,0.001f,{dot_thickness}f],right_rotation:[0f,0f,0f,1f]}},{additional_nbt}}}")
print()

interact_offset = offset+gap_size-(0.002/2)
for r in range(0,lines):
    for c in range(0,lines):
        print(f"summon minecraft:interaction ^{round(interact_offset+r*gap_size,3)} ^0.1 ^{round(interact_offset+c*gap_size,3)} {{height:0.003f,width:{gap_size},Tags:[\"garby.go\",\"board_segment\",\"tile_interaction\"],response:1b}}")
