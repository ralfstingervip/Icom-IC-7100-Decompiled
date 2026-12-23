; ============================================================================
; Function: sub_FFF512F7
; Address:  0xFFF512F7 - 0xFFF51310 (size=25 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3B899 (sub_FFF3B899) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF51D49 (sub_FFF51D49) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4C9CA (sub_FFF4C9CA) [Code_Near_Jump]
; ============================================================================

sub_FFF512F7:
  ; XREF IN: 0xFFF3B899(Code_Near_Call)
  FFF512F7  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF512FD  D5440105          mov.w   2[r4], 0Ah[r4]
  FFF51301  39480A            bsr.w   sub_FFF51D49  ; XREF OUT: 0xFFF51D49:sub_FFF51D49
  FFF51304  6611              mov.l   #1, r1
  FFF51306  058132FC          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF5130A  6601              mov.l   #0, r1
  FFF5130C  04BEB6FF          bra.a   sub_FFF4C9CA  ; XREF OUT: 0xFFF4C9CA:sub_FFF4C9CA
