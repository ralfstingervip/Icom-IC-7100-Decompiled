; ============================================================================
; Function: sub_FFF6BF11
; Address:  0xFFF6BF11 - 0xFFF6BF31 (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF33D84 (sub_FFF33C9F) [Code_Near_Call]
; ============================================================================

sub_FFF6BF11:
  ; XREF IN: 0xFFF33D84(Code_Near_Call)
  FFF6BF11  FB5218210000      mov.l   #byte_2118, r5  ; XREF OUT: 0x00002118:byte_2118
  FFF6BF17  ED5423            mov.l   8Ch[r5], r4
  FFF6BF1A  FD7893E803        divu    #3E8h, r3
  FFF6BF1F  4734              cmp     r3, r4
  FFF6BF21  2504              bleu.b  loc_FFF6BF25  ; XREF OUT: 0xFFF6BF25:loc_FFF6BF25
  FFF6BF23  EF34              mov.l   r3, r4
loc_FFF6BF25:
  ; XREF IN: 0xFFF6BF21(Code_Near_Jump)
  FFF6BF25  EF45              mov.l   r4, r5
  FFF6BF27  7615803E          mul     #3E80h, r5
  FFF6BF2B  E315              mov.l   r5, [r1]
  FFF6BF2D  F82600            mov.l   #0, [r2]
  FFF6BF30  02                rts
