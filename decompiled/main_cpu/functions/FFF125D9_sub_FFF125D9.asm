; ============================================================================
; Function: sub_FFF125D9
; Address:  0xFFF125D9 - 0xFFF125FB (size=34 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF356D9 (sub_FFF356D7) [Code_Near_Call]
; ============================================================================

sub_FFF125D9:
  ; XREF IN: 0xFFF356D9(Code_Near_Call)
  FFF125D9  FB42D0040000      mov.l   #byte_4D0, r4  ; XREF OUT: 0x000004D0:byte_4D0
  FFF125DF  6601              mov.l   #0, r1
  FFF125E1  F54701            btst    #7, 1[r4].b
  FFF125E4  2016              beq.b   loc_FFF125FA  ; XREF OUT: 0xFFF125FA:loc_FFF125FA
  FFF125E6  B34D              movu.b  0Dh[r4], r5
  FFF125E8  6105              cmp     #0, r5
  FFF125EA  15                beq.s   loc_FFF125EF  ; XREF OUT: 0xFFF125EF:loc_FFF125EF
  FFF125EB  6115              cmp     #1, r5
  FFF125ED  210D              bne.b   loc_FFF125FA  ; XREF OUT: 0xFFF125FA:loc_FFF125FA
loc_FFF125EF:
  ; XREF IN: 0xFFF125EA(Code_Near_Jump)
  FFF125EF  594521            movu.b  21h[r4], r5
  FFF125F2  FD78C5FF00        tst     #0FFh, r5
  FFF125F7  13                beq.s   loc_FFF125FA  ; XREF OUT: 0xFFF125FA:loc_FFF125FA
  FFF125F8  6611              mov.l   #1, r1
loc_FFF125FA:
  ; XREF IN: 0xFFF125E4(Code_Near_Jump), 0xFFF125ED(Code_Near_Jump), 0xFFF125F7(Code_Near_Jump)
  FFF125FA  02                rts
