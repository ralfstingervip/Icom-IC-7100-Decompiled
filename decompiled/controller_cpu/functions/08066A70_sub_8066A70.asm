; ============================================================================
; Function: sub_8066A70
; Address:  0x08066A70 - 0x08066A9C (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0x08066AA8 (sub_8066A9C) [Code_Near_Call]
;   <- 0x08066C00 (sub_8066B96) [Code_Near_Call]
;   <- 0x08066C3C (sub_8066C2E) [Code_Near_Call]
; Callees (2):
;   -> 0x0800234A (sub_800234A) [Code_Near_Call]
;   -> 0x08002346 (sub_8002346) [Code_Near_Jump]
; ============================================================================

sub_8066A70:
  ; XREF IN: 0x08066AA8(Code_Near_Call), 0x08066C00(Code_Near_Call), 0x08066C3C(Code_Near_Call)
  08066A70  80B5              PUSH    {R7,LR}
  08066A72  7948              LDR     R0, =byte_20013464  ; XREF OUT: 0x08066C58:off_8066C58, 0x20013464:byte_20013464
  08066A74  8178              LDRB    R1, [R0,#(byte_20013466 - 0x20013464)]  ; XREF OUT: 0x20013466:byte_20013466
  08066A76  10F81100          LDRB.W  R0, [R0,R1,LSL#1]
  08066A7A  0FF21021          ADR.W   R1, sub_8066C8C  ; XREF OUT: 0x08066C8C:sub_8066C8C
  08066A7E  01EB4000          ADD.W   R0, R1, R0,LSL#1
  08066A82  30F8121C          LDRH.W  R1, [R0,#-0x12]
  08066A86  4FF08040          MOV.W   R0, #0x40000000
  08066A8A  9BF75EFC          BL      sub_800234A  ; XREF OUT: 0x0800234A:sub_800234A
  08066A8E  0021              MOVS    R1, #0
  08066A90  4FF08040          MOV.W   R0, #0x40000000
  08066A94  BDE80440          POP.W   {R2,LR}
  08066A98  9BF755BC          B.W     sub_8002346  ; XREF OUT: 0x08002346:sub_8002346
