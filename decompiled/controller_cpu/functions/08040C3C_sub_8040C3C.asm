; ============================================================================
; Function: sub_8040C3C
; Address:  0x08040C3C - 0x08040C7A (size=62 bytes, chunks=1)
; Callers (2):
;   <- 0x08033424 (sub_803340E) [Code_Near_Call]
;   <- 0x08045114 (sub_80450E4) [Code_Near_Call]
; Callees (1):
;   -> 0x08040C7A (sub_8040C7A) [Code_Near_Jump]
; ============================================================================

sub_8040C3C:
  ; XREF IN: 0x08033424(Code_Near_Call), 0x08045114(Code_Near_Call)
  08040C3C  7346              MOV     R3, LR
  08040C3E  4FF0807C          MOV.W   R12, #0x1000000
  08040C42  23F00103          BIC.W   R3, R3, #1
  08040C46  2DE90810          PUSH.W  {R3,R12}
  08040C4A  2DE90F50          PUSH.W  {R0-R3,R12,LR}
  08040C4E  6FF0060E          MOV     LR, #0xFFFFFFF9
  08040C52  9649              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08040EAC:off_8040EAC, 0x08066FA4:off_8066FA4
  08040C54  9648              LDR     R0, =dword_20013440  ; XREF OUT: 0x08040EB0:off_8040EB0, 0x20013440:dword_20013440
  08040C56  00B5              PUSH    {LR}
  08040C58  4A69              LDR     R2, [R1,#(off_8066FB8 - 0x8066FA4)]; off_8066F70  ; XREF OUT: 0x08066F70:off_8066F70, 0x08066FB8:off_8066FB8
  08040C5A  81B0              SUB     SP, SP, #4
  08040C5C  B0F80AC0          LDRH.W  R12, [R0,#(word_2001344A - 0x20013440)]  ; XREF OUT: 0x2001344A:word_2001344A
  08040C60  2DE9F00F          PUSH.W  {R4-R11}
  08040C64  52F82C10          LDR.W   R1, [R2,R12,LSL#2]
  08040C68  6B46              MOV     R3, SP
  08040C6A  4FF0FF02          MOV.W   R2, #0xFF
  08040C6E  CB60              STR     R3, [R1,#0xC]
  08040C70  4FF00003          MOV.W   R3, #0
  08040C74  4272              STRB    R2, [R0,#(byte_20013449 - 0x20013440)]  ; XREF OUT: 0x20013449:byte_20013449
  08040C76  CB71              STRB    R3, [R1,#7]
  08040C78  FFE7              B       sub_8040C7A  ; XREF OUT: 0x08040C7A:sub_8040C7A
