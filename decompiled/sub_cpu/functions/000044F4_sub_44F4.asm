; ============================================================================
; Function: sub_44F4
; Address:  0x000044F4 - 0x000044FA (size=6 bytes, chunks=1)
; Callers (2):
;   <- 0x00005774 (sub_5738) [Code_Near_Call]
;   <- 0x00005B56 (sub_5B48) [Code_Near_Call]
; ============================================================================

sub_44F4:
  ; XREF IN: 0x00005774(Code_Near_Call), 0x00005B56(Code_Near_Call)
  000044F4  6A08E285          mov.b   @0xFFFFE285:16, r0l  ; XREF OUT: 0xFFFFE285
  000044F8  5470              rts
