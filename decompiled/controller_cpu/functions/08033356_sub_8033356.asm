; ============================================================================
; Function: sub_8033356
; Address:  0x08033356 - 0x08033374 (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0x080315BE (sub_8031584) [Code_Near_Call]
;   <- 0x08033582 (sub_8033536) [Code_Near_Call]
;   <- 0x08040BD4 (sub_8040BB4) [Code_Near_Jump]
; Callees (1):
;   -> 0x08033282 (sub_8033282) [Code_Near_Call]
; ============================================================================

sub_8033356:
  ; XREF IN: 0x080315BE(Code_Near_Call), 0x08033582(Code_Near_Call), 0x08040BD4(Code_Near_Jump)
  08033356  10B5              PUSH    {R4,LR}
  08033358  0446              MOV     R4, R0
  0803335A  0220              MOVS    R0, #2
  0803335C  A071              STRB    R0, [R4,#6]
  0803335E  607A              LDRB    R0, [R4,#9]
  08033360  FFF78FFF          BL      sub_8033282  ; XREF OUT: 0x08033282:sub_8033282
  08033364  0348              LDR     R0, =dword_20013440  ; XREF OUT: 0x08033374:off_8033374, 0x20013440:dword_20013440
  08033366  617A              LDRB    R1, [R4,#9]
  08033368  427A              LDRB    R2, [R0,#(byte_20013449 - 0x20013440)]  ; XREF OUT: 0x20013449:byte_20013449
  0803336A  9142              CMP     R1, R2
  0803336C  3CBF              ITT CC
  0803336E  0121              MOVCC   R1, #1
  08033370  C171              STRBCC  R1, [R0,#(byte_20013447 - 0x20013440)]  ; XREF OUT: 0x20013447:byte_20013447
  08033372  10BD              POP     {R4,PC}
