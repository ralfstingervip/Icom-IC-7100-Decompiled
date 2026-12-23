; ============================================================================
; Function: sub_FFF65155
; Address:  0xFFF65155 - 0xFFF6515E (size=9 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF66AFA (sub_FFF66AF0) [Code_Near_Call]
;   <- 0xFFF6ED42 (sub_FFF6ED05) [Code_Near_Call]
;   <- 0xFFF6EDBD (sub_FFF6ED05) [Code_Near_Call]
; ============================================================================

sub_FFF65155:
  ; XREF IN: 0xFFF66AFA(Code_Near_Call), 0xFFF6ED42(Code_Near_Call), 0xFFF6EDBD(Code_Near_Call)
  FFF65155  FB42CF1A0100      mov.l   #byte_11ACF, r4  ; XREF OUT: 0x00011ACF:byte_11ACF
  FFF6515B  5841              movu.b  [r4], r1
  FFF6515D  02                rts
