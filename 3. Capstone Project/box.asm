// Custom Box Program for Roll No. 2501730120 (K = 20)
// Start address = 16384 + (20 * 32) = 17024
// Box dimensions = 20 rows high x 32 pixels (2 consecutive 16-bit words) wide
// Key pressed (KBD != 0): draws black box; Key released (KBD == 0): clears box

(MAIN_LOOP)
    @KBD
    D=M
    @DRAW_BOX
    D;JNE
    @CLEAR_BOX
    0;JMP

(DRAW_BOX)
    // row = 0 (stored in R0)
    @0
    M=0
    // curAddr = 17024 (stored in R1)
    @17024
    D=A
    @1
    M=D

(DRAW_ROW_LOOP)
    // if row == 20, done drawing
    @0
    D=M
    @20
    D=D-A
    @MAIN_LOOP
    D;JEQ

    // Fill left 16-bit word at curAddr with -1 (all 1s)
    @1
    A=M
    M=-1

    // Fill right 16-bit word at curAddr + 1 with -1 (all 1s)
    @1
    A=M
    A=A+1
    M=-1

    // Advance curAddr by 32 words (one screen row)
    @32
    D=A
    @1
    M=D+M

    // row = row + 1
    @0
    M=M+1

    @DRAW_ROW_LOOP
    0;JMP

(CLEAR_BOX)
    // row = 0 (stored in R0)
    @0
    M=0
    // curAddr = 17024 (stored in R1)
    @17024
    D=A
    @1
    M=D

(CLEAR_ROW_LOOP)
    // if row == 20, done clearing
    @0
    D=M
    @20
    D=D-A
    @MAIN_LOOP
    D;JEQ

    // Clear left 16-bit word at curAddr with 0
    @1
    A=M
    M=0

    // Clear right 16-bit word at curAddr + 1 with 0
    @1
    A=M
    A=A+1
    M=0

    // Advance curAddr by 32 words (one screen row)
    @32
    D=A
    @1
    M=D+M

    // row = row + 1
    @0
    M=M+1

    @CLEAR_ROW_LOOP
    0;JMP