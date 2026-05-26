# py assemblers\assembler.py custom_assembly\superscalar_cpu\test.asm isa_files\superscalar_cpu.json -f lgsm -d

.import "definitions.asm"

.org 0
start:
    .def x, r0
    .def y, r1
    .def x_vel, r2
    .def y_vel, r3
    .def pos, r4
    .def prev_pos, r5

    ldi true, x_vel, 3
    ldi true, y_vel, 2
    ldi true, x, 30
    ldi true, y, 10
    ldi true, prev_pos, screen

    loop:
        stoid true, prev_pos, 0

        add true, x, x_vel, x
        add true, y, y_vel, y

        cmpi true, x, screen_width
        ldi shi, x, screen_width 
        neg shi, x_vel, x_vel

        cmpi true, x, 0
        clr slo, x
        neg slo, x_vel, x_vel

        cmpi true, y, screen_height
        ldi shi, y, screen_height
        neg shi, y_vel, y_vel

        cmpi true, y, 0
        clr slo, y
        neg slo, y_vel, y_vel

        ldi true, r6, 6
        mov true, y, pos
        shift_loop:
            lsh true, pos, pos
            for r6, shift_loop
        
        addi pos, screen, pos
        add true, pos, x, pos
        
        stoid true, pos, 0xffff

        mov true, pos, prev_pos
        jmp true, loop

