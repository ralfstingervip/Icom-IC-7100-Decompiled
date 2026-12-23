; ============================================================================
; Function: sub_FFF05691
; Address:  0xFFF05691 - 0xFFF056B3 (size=34 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF056B6 (sub_FFF056B3) [Code_Near_Call]
;   <- 0xFFF05735 (sub_FFF056C2) [Code_Near_Call]
; ============================================================================

sub_FFF05691:
  ; XREF IN: 0xFFF056B6(Code_Near_Call), 0xFFF05735(Code_Near_Call)
  FFF05691  5B15              movu.b  r1, r5
  FFF05693  FB4252890000      mov.l   #byte_8952, r4  ; XREF OUT: 0x00008952:byte_8952
  FFF05699  75151B            mul     #1Bh, r5
  FFF0569C  4B54              add     r5, r4
  FFF0569E  6602              mov.l   #0, r2
  FFF056A0  6633              mov.l   #3, r3
loc_FFF056A2:
  ; XREF IN: 0xFFF056AE(Code_Near_Jump)
  FFF056A2  5845              movu.b  [r4], r5
  FFF056A4  6105              cmp     #0, r5
  FFF056A6  14                beq.s   loc_FFF056AA  ; XREF OUT: 0xFFF056AA:loc_FFF056AA
  FFF056A7  6612              mov.l   #1, r2
  FFF056A9  0F                bra.s   loc_FFF056B0  ; XREF OUT: 0xFFF056B0:loc_FFF056B0
loc_FFF056AA:
  ; XREF IN: 0xFFF056A6(Code_Near_Jump)
  FFF056AA  6294              add     #9, r4
  FFF056AC  6013              sub     #1, r3
  FFF056AE  21F4              bne.b   loc_FFF056A2  ; XREF OUT: 0xFFF056A2:loc_FFF056A2
loc_FFF056B0:
  ; XREF IN: 0xFFF056A9(Code_Near_Jump)
  FFF056B0  EF21              mov.l   r2, r1
  FFF056B2  02                rts
