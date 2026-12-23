; ============================================================================
; Function: sub_FFF5FAB7
; Address:  0xFFF5FAB7 - 0xFFF5FAC8 (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF5D61E (sub_FFF5D613) [Code_Near_Call]
; ============================================================================

sub_FFF5FAB7:
  ; XREF IN: 0xFFF5D61E(Code_Near_Call)
  FFF5FAB7  5B15              movu.b  r1, r5
  FFF5FAB9  6601              mov.l   #0, r1
  FFF5FABB  755514            cmp     #14h, r5
  FFF5FABE  19                bne.s   loc_FFF5FAC7  ; XREF OUT: 0xFFF5FAC7:loc_FFF5FAC7
  FFF5FABF  FB42DC2B0000      mov.l   #byte_2BDC, r4  ; XREF OUT: 0x00002BDC:byte_2BDC
  FFF5FAC5  EC41              mov.l   [r4], r1
loc_FFF5FAC7:
  ; XREF IN: 0xFFF5FABE(Code_Near_Jump)
  FFF5FAC7  02                rts
