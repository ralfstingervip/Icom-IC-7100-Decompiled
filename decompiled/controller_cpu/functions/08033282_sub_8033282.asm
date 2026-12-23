; ============================================================================
; Function: sub_8033282
; Address:  0x08033282 - 0x080332A0 (size=30 bytes, chunks=1)
; Callers (3):
;   <- 0x08032E28 (sub_8032DC8) [Code_Near_Call]
;   <- 0x080332CE (sub_80332A0) [Code_Near_Call]
;   <- 0x08033360 (sub_8033356) [Code_Near_Call]
; ============================================================================

sub_8033282:
  ; XREF IN: 0x08032E28(Code_Near_Call), 0x080332CE(Code_Near_Call), 0x08033360(Code_Near_Call)
  08033282  10B5              PUSH    {R4,LR}
  08033284  3C4A              LDR     R2, =off_8066FA4  ; XREF OUT: 0x08033378:off_8033378, 0x08066FA4:off_8066FA4
  08033286  1269              LDR     R2, [R2,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  08033288  02EB4003          ADD.W   R3, R2, R0,LSL#1
  0803328C  02EB4104          ADD.W   R4, R2, R1,LSL#1
  08033290  2070              STRB    R0, [R4]
  08033292  5878              LDRB    R0, [R3,#1]
  08033294  6070              STRB    R0, [R4,#1]
  08033296  5878              LDRB    R0, [R3,#1]
  08033298  02F81010          STRB.W  R1, [R2,R0,LSL#1]
  0803329C  5970              STRB    R1, [R3,#1]
  0803329E  10BD              POP     {R4,PC}
