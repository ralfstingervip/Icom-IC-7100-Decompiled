; ============================================================================
; Function: sub_FFF3822C
; Address:  0xFFF3822C - 0xFFF382CC (size=160 bytes, chunks=1)
; ============================================================================

sub_FFF3822C:
  ; XREF IN: 0xFFF80354(Data_Offset)
  FFF3822C  6E6B              pushm   r6-r11
  FFF3822E  FB42AC070000      mov.l   #byte_7AC, r4  ; XREF OUT: 0x000007AC:byte_7AC
  FFF38234  5845              movu.b  [r4], r5
  FFF38236  FBA204FEF7FF      mov.l   #unk_FFF7FE04, r10  ; XREF OUT: 0xFFF7FE04:unk_FFF7FE04
  FFF3823C  751530            mul     #30h, r5 ; '0'
  FFF3823F  4B5A              add     r5, r10
  FFF38241  594B02            movu.b  2[r4], r11
  FFF38244  FB92B0070000      mov.l   #byte_7B0, r9  ; XREF OUT: 0x000007B0:byte_7B0
  FFF3824A  6607              mov.l   #0, r7
loc_FFF3824C:
  ; XREF IN: 0xFFF3827C(Code_Near_Jump)
  FFF3824C  6606              mov.l   #0, r6
  FFF3824E  6608              mov.l   #0, r8
loc_FFF38250:
  ; XREF IN: 0xFFF38276(Code_Near_Jump)
  FFF38250  5B77              movu.b  r7, r7
  FFF38252  45A701            cmp     1[r10], r7
  FFF38255  2B0A              ble.b   loc_FFF3825F  ; XREF OUT: 0xFFF3825F:loc_FFF3825F
  FFF38257  7545FF            mov.l   #-1, r5
  FFF3825A  FE0695            mov.b   r5, [r6, r9]
  FFF3825D  2E0F              bra.b   loc_FFF3826C  ; XREF OUT: 0xFFF3826C:loc_FFF3826C
loc_FFF3825F:
  ; XREF IN: 0xFFF38255(Code_Near_Jump)
  FFF3825F  EDA505            mov.l   14h[r10], r5
  FFF38262  EF71              mov.l   r7, r1
  FFF38264  7F15              jsr     r5
  FFF38266  6101              cmp     #0, r1
  FFF38268  1A                bne.s   loc_FFF38272  ; XREF OUT: 0xFFF38272:loc_FFF38272
  FFF38269  FE0697            mov.b   r7, [r6, r9]
loc_FFF3826C:
  ; XREF IN: 0xFFF3825D(Code_Near_Jump)
  FFF3826C  6216              add     #1, r6
  FFF3826E  5B66              movu.b  r6, r6
  FFF38270  EF68              mov.l   r6, r8
loc_FFF38272:
  ; XREF IN: 0xFFF38268(Code_Near_Jump)
  FFF38272  6217              add     #1, r7
  FFF38274  6148              cmp     #4, r8
  FFF38276  29DA              blt.b   loc_FFF38250  ; XREF OUT: 0xFFF38250:loc_FFF38250
  FFF38278  5B77              movu.b  r7, r7
  FFF3827A  47B7              cmp     r11, r7
  FFF3827C  2BD0              ble.b   loc_FFF3824C  ; XREF OUT: 0xFFF3824C:loc_FFF3824C
  FFF3827E  6648              mov.l   #4, r8
  FFF38280  FB7234080000      mov.l   #byte_834, r7  ; XREF OUT: 0x00000834:byte_834
  FFF38286  FB62B4070000      mov.l   #byte_7B4, r6  ; XREF OUT: 0x000007B4:byte_7B4
loc_FFF3828C:
  ; XREF IN: 0xFFF382C7(Code_Near_Jump)
  FFF3828C  EF61              mov.l   r6, r1
  FFF3828E  754318            mov.l   #18h, r3
  FFF38291  754220            mov.l   #20h, r2 ; ' '
  FFF38294  7F88              sstr.b
  FFF38296  F87400            mov.b   #0, [r7]
  FFF38299  5895              movu.b  [r9], r5
  FFF3829B  6105              cmp     #0, r5
  FFF3829D  17                beq.s   loc_FFF382A4  ; XREF OUT: 0xFFF382A4:loc_FFF382A4
  FFF3829E  6115              cmp     #1, r5
  FFF382A0  2012              beq.b   loc_FFF382B2  ; XREF OUT: 0xFFF382B2:loc_FFF382B2
  FFF382A2  2E1C              bra.b   loc_FFF382BE  ; XREF OUT: 0xFFF382BE:loc_FFF382BE
loc_FFF382A4:
  ; XREF IN: 0xFFF3829D(Code_Near_Jump)
  FFF382A4  EF61              mov.l   r6, r1
  FFF382A6  FB22A6340000      mov.l   #byte_34A6, r2  ; XREF OUT: 0x000034A6:byte_34A6
  FFF382AC  6683              mov.l   #8, r3
  FFF382AE  7F8F              smovf
  FFF382B0  2E0E              bra.b   loc_FFF382BE  ; XREF OUT: 0xFFF382BE:loc_FFF382BE
loc_FFF382B2:
  ; XREF IN: 0xFFF382A0(Code_Near_Jump)
  FFF382B2  EF61              mov.l   r6, r1
  FFF382B4  FB22C2340000      mov.l   #byte_34C2, r2  ; XREF OUT: 0x000034C2:byte_34C2
  FFF382BA  6683              mov.l   #8, r3
  FFF382BC  7F8F              smovf
loc_FFF382BE:
  ; XREF IN: 0xFFF382A2(Code_Near_Jump), 0xFFF382B0(Code_Near_Jump)
  FFF382BE  716618            add     #18h, r6, r6
  FFF382C1  6217              add     #1, r7
  FFF382C3  6219              add     #1, r9
  FFF382C5  6018              sub     #1, r8
  FFF382C7  21C5              bne.b   loc_FFF3828C  ; XREF OUT: 0xFFF3828C:loc_FFF3828C
  FFF382C9  3F6B06            rtsd    #18h, r6-r11
