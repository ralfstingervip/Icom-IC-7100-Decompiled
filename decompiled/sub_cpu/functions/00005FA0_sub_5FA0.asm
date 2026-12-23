; ============================================================================
; Function: sub_5FA0
; Address:  0x00005FA0 - 0x00005FA6 (size=6 bytes, chunks=1)
; Callers (2):
;   <- 0x00004458 (sub_4418) [Code_Near_Call]
;   <- 0x00005D7E (sub_5CC0) [Code_Near_Call]
; ============================================================================

sub_5FA0:
  ; XREF IN: 0x00004458(Code_Near_Call), 0x00005D7E(Code_Near_Call), 0x00005FA2(Code_Near_Jump)
  00005FA0  1B50              dec.w   #1, r0
  00005FA2  46FC              bne     sub_5FA0:8  ; XREF OUT: 0x00005FA0:sub_5FA0
  00005FA4  5470              rts
