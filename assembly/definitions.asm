

# condition codes
.def true,    @0   ; always true (unconditional JMP)

# signed conditions (use N ⊕ OV)
.def slo,     @2   ; (N ^ V) = 1 → signed less than
.def shieq,   @3   ; (!N & V | N & !V) = 0 → signed greater or equal
.def shi,     @7   ; !Z & !N & !V → signed greater than
.def sloeq,   @8   ; Z | (N ^ V) → signed less or equal

# zero flag
.def z,       @1   ; Z = 1 → equal
.def eq,      @1   ; alias
.def nz,      @6   ; Z = 0 → not equal
.def neq,     @6   ; alias

# carry flag (unsigned)
.def cs,      @4   ; C = 1 → carry set / unsigned higher or equal
.def cc,      @5   ; C = 0 → carry clear / unsigned lower

# combined unsigned conditions
.def uhi,     @9   ; C & !Z → unsigned greater
.def uhieq,   @5   ; alias → C = 1 (≥)
.def ulo,     @4   ; alias → C = 0 (<)
.def uloeq,   @10  ; !C | Z → unsigned less or equal

# overflow flag
.def vs,      @11  ; V = 1 → overflow set
.def vc,      @12  ; V = 0 → overflow clear

# negative flags
.def ns,     @13  ; negative set
.def nc,     @14  ; negative clear

# registers
.def sp, r13
.def flags, r14
.def pc, r15

# mem mappings
.def text_disp,      0xf7f0
.def buttons,        0xf7f1
.def keyboard,       0xf7f2
.def rom_controller, 0xf7f3
.def speaker_freq,   0xf7f4
.def speaker_vol,    0xf7f5

.def screen,         0xf800

.def screen_width,   64
.def screen_height,  32

# flags
.def flag_I,         0x8000
.def flag_H,         0x4000
.def flag_G,         0x2000
.def flag_F,         0x1000
.def flag_E,         0x0800
.def flag_D,         0x0400
.def flag_C,         0x0200
.def flag_B,         0x0100
.def flag_A,         0x0080
.def exception,      0x0040
.def kernel,         0x0020
.def int_enable,     0x0010
.def overflow,       0x0008
.def carry,          0x0004
.def negativ,        0x0002
.def zero,           0x0001

# inverse 
.def not_flag_I,     0x7FFF
.def not_flag_H,     0xBFFF
.def not_flag_G,     0xDFFF
.def not_flag_F,     0xEFFF
.def not_flag_E,     0xF7FF
.def not_flag_D,     0xFBFF
.def not_flag_C,     0xFDFF
.def not_flag_B,     0xFEFF
.def not_flag_A,     0xFF7F
.def not_exception,  0xFFBF
.def not_kernel,     0xFFDF
.def not_int_enable, 0xFFEF
.def not_overflow,   0xFFF7
.def not_carry,      0xFFFB
.def not_negativ,    0xFFFD
.def not_zero,       0xFFFE

