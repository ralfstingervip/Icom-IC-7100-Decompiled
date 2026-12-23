; ============================================================================
; Function: sub_FFF4DCB9
; Address:  0xFFF4DCB9 - 0xFFF4DCCF (size=22 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF46330 (sub_FFF46310) [Code_Near_Call]
;   <- 0xFFF4E93F (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4E9A4 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EA15 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EA64 (sub_FFF4E93D) [Code_Near_Call]
;   <- 0xFFF4EB2B (sub_FFF4EB2B) [Code_Near_Call]
;   <- 0xFFF4EE03 (sub_FFF4EE03) [Code_Near_Call]
;   <- 0xFFF505BD (sub_FFF505AE) [Code_Near_Call]
;   <- 0xFFF505D7 (sub_FFF505CB) [Code_Near_Call]
; ============================================================================

sub_FFF4DCB9:
  ; XREF IN: 0xFFF46330(Code_Near_Call), 0xFFF4E93F(Code_Near_Call), 0xFFF4E9A4(Code_Near_Call), 0xFFF4EA15(Code_Near_Call), 0xFFF4EA64(Code_Near_Call), 0xFFF4EB2B(Code_Near_Call), 0xFFF4EE03(Code_Near_Call), 0xFFF505BD(Code_Near_Call), ... (+1)
  FFF4DCB9  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF4DCBF  6601              mov.l   #0, r1
  FFF4DCC1  F5570E            btst    #7, 0Eh[r5].b
  FFF4DCC4  1A                bne.s   loc_FFF4DCCE  ; XREF OUT: 0xFFF4DCCE:loc_FFF4DCCE
  FFF4DCC5  B3DC              movu.b  0Fh[r5], r4
  FFF4DCC7  64F4              and     #0Fh, r4
  FFF4DCC9  6184              cmp     #8, r4
  FFF4DCCB  1B                bne.s   loc_FFF4DCCE  ; XREF OUT: 0xFFF4DCCE:loc_FFF4DCCE
  FFF4DCCC  6611              mov.l   #1, r1
loc_FFF4DCCE:
  ; XREF IN: 0xFFF4DCC4(Code_Near_Jump), 0xFFF4DCCB(Code_Near_Jump)
  FFF4DCCE  02                rts
