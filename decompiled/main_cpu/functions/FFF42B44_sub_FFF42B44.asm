; ============================================================================
; Function: sub_FFF42B44
; Address:  0xFFF42B44 - 0xFFF42BFE (size=186 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B94D (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF42B44:
  ; XREF IN: 0xFFF1B94D(Code_Near_Call)
  FFF42B44  FB5297DA0000      mov.l   #byte_DA97, r5  ; XREF OUT: 0x0000DA97:byte_DA97
  FFF42B4A  F05F              bclr    #7, [r5].b
  FFF42B4C  6605              mov.l   #0, r5
  FFF42B4E  FB42D4DA0000      mov.l   #byte_DAD4, r4  ; XREF OUT: 0x0000DAD4:byte_DAD4
  FFF42B54  C345              mov.b   r5, [r4]
  FFF42B56  FB42D5DA0000      mov.l   #byte_DAD5, r4  ; XREF OUT: 0x0000DAD5:byte_DAD5
  FFF42B5C  5B11              movu.b  r1, r1
  FFF42B5E  C345              mov.b   r5, [r4]
  FFF42B60  6101              cmp     #0, r1
  FFF42B62  3A9B00            beq.w   loc_FFF42BFD  ; XREF OUT: 0xFFF42BFD:loc_FFF42BFD
  FFF42B65  FBFE002008        mov.l   #byte_82000, r15  ; XREF OUT: 0x00082000:byte_82000
  FFF42B6A  FB12D6DA0000      mov.l   #byte_DAD6, r1  ; XREF OUT: 0x0000DAD6:byte_DAD6
  FFF42B70  66A3              mov.l   #0Ah, r3
  FFF42B72  6602              mov.l   #0, r2
  FFF42B74  FAF9C430FF04      mov.w   #4FFh, 6188h[r15]
  FFF42B7A  FAF4806121        mov.b   #21h, 6180h[r15] ; '!'
  FFF42B7F  7F88              sstr.b
  FFF42B81  FBFE002008        mov.l   #byte_82000, r15  ; XREF OUT: 0x00082000:byte_82000
  FFF42B86  F2F80704          bclr    #0, 407h[r15].b
  FFF42B8A  EDF503            mov.l   0Ch[r15], r5
  FFF42B8D  FB3E007008        mov.l   #ICU_IR_BASE, r3  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF42B92  7625FFF8          and     #-701h, r5
  FFF42B96  E7F503            mov.l   r5, 0Ch[r15]
  FFF42B99  EDF503            mov.l   0Ch[r15], r5
  FFF42B9C  7625FF8F          and     #-7001h, r5
  FFF42BA0  78C5              bset    #0Ch, r5
  FFF42BA2  E7F503            mov.l   r5, 0Ch[r15]
  FFF42BA5  EDF503            mov.l   0Ch[r15], r5
  FFF42BA8  7725FFFFF8        and     #-70001h, r5
  FFF42BAD  E7F503            mov.l   r5, 0Ch[r15]
  FFF42BB0  EDF503            mov.l   0Ch[r15], r5
  FFF42BB3  7425FFFFFFF0      and     #-0F000001h, r5
  FFF42BB9  E7F503            mov.l   r5, 0Ch[r15]
  FFF42BBC  EEF50001          mov.l   400h[r15], r5
  FFF42BC0  7525C0            and     #-40h, r5
  FFF42BC3  753513            or      #13h, r5
  FFF42BC6  EBF50001          mov.l   r5, 400h[r15]
  FFF42BCA  EEF50001          mov.l   400h[r15], r5
  FFF42BCE  7425FFFFFFFC      and     #-3000001h, r5
  FFF42BD4  EBF50001          mov.l   r5, 400h[r15]
  FFF42BD8  FB5E022508        mov.l   #byte_82502, r5  ; XREF OUT: 0x00082502:byte_82502
  FFF42BDD  F2F80704          bclr    #0, 407h[r15].b
  FFF42BE1  F2F00504          bset    #0, 405h[r15].b
  FFF42BE5  F15709            bset    #7, 9[r5].b
  FFF42BE8  F138C6            bclr    #0, 0C6h[r3].b
  FFF42BEB  5A357003          movu.b  370h[r3], r5
  FFF42BEF  7625F800          and     #0F8h, r5
  FFF42BF3  6535              or      #3, r5
  FFF42BF5  CB357003          mov.b   r5, 370h[r3]
  FFF42BF9  F2361802          bset    #6, 218h[r3].b
loc_FFF42BFD:
  ; XREF IN: 0xFFF42B62(Code_Near_Jump)
  FFF42BFD  02                rts
