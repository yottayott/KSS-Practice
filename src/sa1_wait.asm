pushpc
; Jump to SA-1 custom wait loop from SA-1 wait routine
ORG $008C93
    JMP sa1_wait_for_snes
pullpc

; Only SA-1 can access its stack pointer, so save and restore it here

sa1_wait_for_snes:

    PHA
    TSC
    STA !sa1_stack_pointer      ; Save current SA-1 stack pointer

    .wait_for_snes:

        LDA !sa1_stack_pointer_restore      ; Restore requested?
        BEQ +
        LDA !sa1_stack_pointer_state        ; Load stack pointer from state
        TCS
        LDA #$0000
        STA !sa1_stack_pointer_restore      ; Clear restore flag
        +
        BIT $300A
        BPL +
        PLA
        JMP $8CA1
        + BIT $300E
        BMI .wait_for_snes
        PLA
        STZ $2209
        RTL
