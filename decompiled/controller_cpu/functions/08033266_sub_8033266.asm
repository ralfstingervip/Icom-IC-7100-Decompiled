; ============================================================================
; Function: sub_8033266
; Address:  0x08033266 - 0x08033282 (size=28 bytes, chunks=1)
; Callers (6):
;   <- 0x08032E20 (sub_8032DC8) [Code_Near_Call]
;   <- 0x080332B4 (sub_80332A0) [Code_Near_Call]
;   <- 0x0803356E (sub_8033536) [Code_Near_Call]
;   <- 0x08066CF2 (sub_8066C8C) [Code_Near_Call]
;   <- 0x08066FF2 (sub_8066FC0) [Code_Near_Call]
;   <- 0x08067034 (sub_8066FC0) [Code_Near_Call]
; ============================================================================

sub_8033266:
  ; XREF IN: 0x08032E20(Code_Near_Call), 0x080332B4(Code_Near_Call), 0x0803356E(Code_Near_Call), 0x08066CF2(Code_Near_Call), 0x08066FF2(Code_Near_Call), 0x08067034(Code_Near_Call)
  08033266  4449              LDR     R1, =off_8066FA4  ; XREF OUT: 0x08033378:off_8033378, 0x08066FA4:off_8066FA4
  08033268  0969              LDR     R1, [R1,#(off_8066FB4 - 0x8066FA4)]; byte_20013464  ; XREF OUT: 0x08066FB4:off_8066FB4, 0x20013464:byte_20013464
  0803326A  01EB4000          ADD.W   R0, R1, R0,LSL#1
  0803326E  4278              LDRB    R2, [R0,#1]
  08033270  0378              LDRB    R3, [R0]
  08033272  01F81230          STRB.W  R3, [R1,R2,LSL#1]
  08033276  0278              LDRB    R2, [R0]
  08033278  01EB4201          ADD.W   R1, R1, R2,LSL#1
  0803327C  4078              LDRB    R0, [R0,#1]
  0803327E  4870              STRB    R0, [R1,#1]
  08033280  7047              BX      LR
