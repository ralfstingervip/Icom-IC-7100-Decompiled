; ============================================================================
; Function: sub_FFF6C533
; Address:  0xFFF6C533 - 0xFFF6C561 (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6C57A (sub_FFF6C561) [Code_Near_Call]
; ============================================================================

sub_FFF6C533:
  ; XREF IN: 0xFFF6C57A(Code_Near_Call)
  FFF6C533  EF14              mov.l   r1, r4
  FFF6C535  B01A              movu.b  1[r1], r2
  FFF6C537  6601              mov.l   #0, r1
  FFF6C539  755221            cmp     #21h, r2 ; '!'
  FFF6C53C  2924              blt.b   loc_FFF6C560  ; XREF OUT: 0xFFF6C560:loc_FFF6C560
  FFF6C53E  75527E            cmp     #7Eh, r2 ; '~'
  FFF6C541  2A1F              bgt.b   loc_FFF6C560  ; XREF OUT: 0xFFF6C560:loc_FFF6C560
  FFF6C543  5845              movu.b  [r4], r5
  FFF6C545  FB329C3DF8FF      mov.l   #unk_FFF83D9C, r3  ; XREF OUT: 0xFFF83D9C:unk_FFF83D9C
  FFF6C54B  75552F            cmp     #2Fh, r5 ; '/'
  FFF6C54E  FCDB41            scne.l  r4
  FFF6C551  7125DF            add     #-21h, r2, r5
  FFF6C554  76146804          mul     #468h, r4
  FFF6C558  63C5              mul     #0Ch, r5
  FFF6C55A  4B54              add     r5, r4
  FFF6C55C  4B43              add     r4, r3
  FFF6C55E  A839              mov.l   4[r3], r1
loc_FFF6C560:
  ; XREF IN: 0xFFF6C53C(Code_Near_Jump), 0xFFF6C541(Code_Near_Jump)
  FFF6C560  02                rts
