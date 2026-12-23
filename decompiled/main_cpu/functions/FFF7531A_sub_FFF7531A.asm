; ============================================================================
; Function: sub_FFF7531A
; Address:  0xFFF7531A - 0xFFF75337 (size=29 bytes, chunks=1)
; ============================================================================

sub_FFF7531A:
  ; XREF IN: 0xFFF7534C(Data_Offset)
  FFF7531A  EF35              mov.l   r3, r5
  FFF7531C  75251F            and     #1Fh, r5
  FFF7531F  2113              bne.b   loc_FFF75332  ; XREF OUT: 0xFFF75332:loc_FFF75332
  FFF75321  FF2513            add     r1, r3, r5
  FFF75324  0F                bra.s   loc_FFF7532B  ; XREF OUT: 0xFFF7532B:loc_FFF7532B
loc_FFF75325:
  ; XREF IN: 0xFFF7532D(Code_Near_Jump)
  FFF75325  F814E5            mov.b   #-1Bh, [r1]
  FFF75328  711120            add     #20h, r1, r1 ; ' '
loc_FFF7532B:
  ; XREF IN: 0xFFF75324(Code_Near_Jump)
  FFF7532B  4751              cmp     r5, r1
  FFF7532D  23F8              bltu.b  loc_FFF75325  ; XREF OUT: 0xFFF75325:loc_FFF75325
  FFF7532F  EF31              mov.l   r3, r1
  FFF75331  02                rts
loc_FFF75332:
  ; XREF IN: 0xFFF7531F(Code_Near_Jump)
  FFF75332  FB1AFFB9          mov.l   #-4601h, r1
  FFF75336  02                rts
