; ============================================================================
; Function: sub_FFF053E5
; Address:  0xFFF053E5 - 0xFFF0546D (size=136 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF04EF7 (sub_FFF04EE7) [Code_Near_Jump]
; ============================================================================

sub_FFF053E5:
  ; XREF IN: 0xFFF04EF7(Code_Near_Jump)
  FFF053E5  FB422BDA0000      mov.l   #byte_DA2B, r4  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF053EB  B2CD              movu.b  0Bh[r4], r5
  FFF053ED  75557D            cmp     #7Dh, r5 ; '}'
  FFF053F0  230A              bltu.b  loc_FFF053FA  ; XREF OUT: 0xFFF053FA:loc_FFF053FA
  FFF053F2  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF053F8  F058              bclr    #0, [r5].b
loc_FFF053FA:
  ; XREF IN: 0xFFF053F0(Code_Near_Jump)
  FFF053FA  FB5212890000      mov.l   #byte_8912, r5  ; XREF OUT: 0x00008912:byte_8912
  FFF05400  F456              btst    #6, [r5].b
  FFF05402  2161              bne.b   loc_FFF05463  ; XREF OUT: 0xFFF05463:loc_FFF05463
  FFF05404  FB3213890000      mov.l   #byte_8913, r3  ; XREF OUT: 0x00008913:byte_8913
  FFF0540A  5834              movu.b  [r3], r4
  FFF0540C  6104              cmp     #0, r4
  FFF0540E  204B              beq.b   loc_FFF05459  ; XREF OUT: 0xFFF05459:loc_FFF05459
  FFF05410  FB323C890000      mov.l   #byte_893C, r3  ; XREF OUT: 0x0000893C:byte_893C
  FFF05416  5834              movu.b  [r3], r4
  FFF05418  6114              cmp     #1, r4
  FFF0541A  17                beq.s   loc_FFF05421  ; XREF OUT: 0xFFF05421:loc_FFF05421
  FFF0541B  6124              cmp     #2, r4
  FFF0541D  200E              beq.b   loc_FFF0542B  ; XREF OUT: 0xFFF0542B:loc_FFF0542B
  FFF0541F  2E16              bra.b   loc_FFF05435  ; XREF OUT: 0xFFF05435:loc_FFF05435
loc_FFF05421:
  ; XREF IN: 0xFFF0541A(Code_Near_Jump)
  FFF05421  FB4211890000      mov.l   #byte_8911, r4  ; XREF OUT: 0x00008911:byte_8911
  FFF05427  F84404            mov.b   #4, [r4]
  FFF0542A  02                rts
loc_FFF0542B:
  ; XREF IN: 0xFFF0541D(Code_Near_Jump)
  FFF0542B  FB4211890000      mov.l   #byte_8911, r4  ; XREF OUT: 0x00008911:byte_8911
  FFF05431  F84402            mov.b   #2, [r4]
  FFF05434  02                rts
loc_FFF05435:
  ; XREF IN: 0xFFF0541F(Code_Near_Jump)
  FFF05435  F450              btst    #0, [r5].b
  FFF05437  2118              bne.b   loc_FFF0544F  ; XREF OUT: 0xFFF0544F:loc_FFF0544F
  FFF05439  FB4237890000      mov.l   #byte_8937, r4  ; XREF OUT: 0x00008937:byte_8937
  FFF0543F  B0CD              movu.b  3[r4], r5
  FFF05441  6105              cmp     #0, r5
  FFF05443  210C              bne.b   loc_FFF0544F  ; XREF OUT: 0xFFF0544F:loc_FFF0544F
  FFF05445  FB4211890000      mov.l   #byte_8911, r4  ; XREF OUT: 0x00008911:byte_8911
  FFF0544B  F84403            mov.b   #3, [r4]
  FFF0544E  02                rts
loc_FFF0544F:
  ; XREF IN: 0xFFF05437(Code_Near_Jump), 0xFFF05443(Code_Near_Jump)
  FFF0544F  FB4211890000      mov.l   #byte_8911, r4  ; XREF OUT: 0x00008911:byte_8911
  FFF05455  F84401            mov.b   #1, [r4]
  FFF05458  02                rts
loc_FFF05459:
  ; XREF IN: 0xFFF0540E(Code_Near_Jump)
  FFF05459  FB4211890000      mov.l   #byte_8911, r4  ; XREF OUT: 0x00008911:byte_8911
  FFF0545F  F84400            mov.b   #0, [r4]
  FFF05462  02                rts
loc_FFF05463:
  ; XREF IN: 0xFFF05402(Code_Near_Jump)
  FFF05463  FB4211890000      mov.l   #byte_8911, r4  ; XREF OUT: 0x00008911:byte_8911
  FFF05469  F84405            mov.b   #5, [r4]
  FFF0546C  02                rts
