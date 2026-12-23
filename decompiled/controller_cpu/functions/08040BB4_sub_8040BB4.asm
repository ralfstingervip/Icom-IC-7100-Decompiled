; ============================================================================
; Function: sub_8040BB4
; Address:  0x08040BB4 - 0x08040BD8 (size=36 bytes, chunks=1)
; Callers (3):
;   <- 0x080331FE (sub_8033114) [Code_Near_Call]
;   <- 0x08040C02 (sub_8040BD8) [Code_Near_Call]
;   <- 0x08040E6C (sub_8040E68) [Code_Near_Call]
; Callees (1):
;   -> 0x08033356 (sub_8033356) [Code_Near_Jump]
; ============================================================================

sub_8040BB4:
  ; XREF IN: 0x080331FE(Code_Near_Call), 0x08040C02(Code_Near_Call), 0x08040E6C(Code_Near_Call)
  08040BB4  10B5              PUSH    {R4,LR}
  08040BB6  0B46              MOV     R3, R1
  08040BB8  D168              LDR     R1, [R2,#0xC]
  08040BBA  9468              LDR     R4, [R2,#8]
  08040BBC  6118              ADDS    R1, R4, R1
  08040BBE  D960              STR     R1, [R3,#0xC]
  08040BC0  117D              LDRB    R1, [R2,#0x14]
  08040BC2  5972              STRB    R1, [R3,#9]
  08040BC4  0021              MOVS    R1, #0
  08040BC6  9972              STRB    R1, [R3,#0xA]
  08040BC8  0321              MOVS    R1, #3
  08040BCA  D971              STRB    R1, [R3,#7]
  08040BCC  0146              MOV     R1, R0
  08040BCE  1846              MOV     R0, R3
  08040BD0  BDE81040          POP.W   {R4,LR}
  08040BD4  F2F7BFBB          B.W     sub_8033356  ; XREF OUT: 0x08033356:sub_8033356
