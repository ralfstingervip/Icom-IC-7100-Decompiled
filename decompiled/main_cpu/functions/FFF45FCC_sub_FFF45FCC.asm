; ============================================================================
; Function: sub_FFF45FCC
; Address:  0xFFF45FCC - 0xFFF45FD5 (size=9 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4419D (sub_FFF44187) [Code_Near_Call]
;   <- 0xFFF65C60 (sub_FFF65B7E) [Code_Near_Call]
; ============================================================================

sub_FFF45FCC:
  ; XREF IN: 0xFFF4419D(Code_Near_Call), 0xFFF65C60(Code_Near_Call)
  FFF45FCC  FB42D1DB0000      mov.l   #byte_DBD1, r4  ; XREF OUT: 0x0000DBD1:byte_DBD1
  FFF45FD2  5841              movu.b  [r4], r1
  FFF45FD4  02                rts
