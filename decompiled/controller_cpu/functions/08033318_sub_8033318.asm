; ============================================================================
; Function: sub_8033318
; Address:  0x08033318 - 0x08033356 (size=62 bytes, chunks=1)
; Callers (3):
;   <- 0x08031588 (sub_8031584) [Code_Near_Call]
;   <- 0x080409C0 (sub_80409A8) [Code_Near_Call]
;   <- 0x08040BDC (sub_8040BD8) [Code_Near_Call]
; ============================================================================

sub_8033318:
  ; XREF IN: 0x08031588(Code_Near_Call), 0x080409C0(Code_Near_Call), 0x08040BDC(Code_Near_Call)
  08033318  30B5              PUSH    {R4,R5,LR}
  0803331A  0146              MOV     R1, R0
  0803331C  6FF01102          MOV     R2, #0xFFFFFFEE
  08033320  0028              CMP     R0, #0
  08033322  15D4              BMI     loc_8033350  ; XREF OUT: 0x08033350:loc_8033350
  08033324  144B              LDR     R3, =off_8066FA4  ; XREF OUT: 0x08033378:off_8033378, 0x08066FA4:off_8066FA4
  08033326  DC7E              LDRB    R4, [R3,#(byte_8066FBF - 0x8066FA4)]  ; XREF OUT: 0x08066FBF:byte_8066FBF
  08033328  8442              CMP     R4, R0
  0803332A  11DB              BLT     loc_8033350  ; XREF OUT: 0x08033350:loc_8033350
  0803332C  114C              LDR     R4, =dword_20013440  ; XREF OUT: 0x08033374:off_8033374, 0x20013440:dword_20013440
  0803332E  6579              LDRB    R5, [R4,#(word_20013444+1 - 0x20013440)]  ; XREF OUT: 0x20013445
  08033330  15B9              CBNZ    R5, loc_8033338  ; XREF OUT: 0x08033338:loc_8033338
  08033332  E578              LDRB    R5, [R4,#(dword_20013440+3 - 0x20013440)]  ; XREF OUT: 0x20013443
  08033334  012D              CMP     R5, #1
  08033336  01D1              BNE     loc_803333C  ; XREF OUT: 0x0803333C:loc_803333C
loc_8033338:
  ; XREF IN: 0x08033330(Code_Near_Jump)
  08033338  20B9              CBNZ    R0, loc_8033344  ; XREF OUT: 0x08033344:loc_8033344
  0803333A  09E0              B       loc_8033350  ; XREF OUT: 0x08033350:loc_8033350
loc_803333C:
  ; XREF IN: 0x08033336(Code_Near_Jump)
  0803333C  10B9              CBNZ    R0, loc_8033344  ; XREF OUT: 0x08033344:loc_8033344
  0803333E  6089              LDRH    R0, [R4,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08033340  0100              MOVS    R1, R0
  08033342  06D4              BMI     loc_8033352  ; XREF OUT: 0x08033352:loc_8033352
loc_8033344:
  ; XREF IN: 0x08033338(Code_Near_Jump), 0x0803333C(Code_Near_Jump)
  08033344  1B68              LDR     R3, [R3]; unk_8066F14  ; XREF OUT: 0x08066F14:unk_8066F14, 0x08066FA4:off_8066FA4
  08033346  C05C              LDRB    R0, [R0,R3]
  08033348  00F0F000          AND.W   R0, R0, #0xF0
  0803334C  4028              CMP     R0, #0x40 ; '@'
  0803334E  00D0              BEQ     loc_8033352  ; XREF OUT: 0x08033352:loc_8033352
loc_8033350:
  ; XREF IN: 0x08033322(Code_Near_Jump), 0x0803332A(Code_Near_Jump), 0x0803333A(Code_Near_Jump)
  08033350  1146              MOV     R1, R2
loc_8033352:
  ; XREF IN: 0x08033342(Code_Near_Jump), 0x0803334E(Code_Near_Jump)
  08033352  0846              MOV     R0, R1
  08033354  30BD              POP     {R4,R5,PC}
