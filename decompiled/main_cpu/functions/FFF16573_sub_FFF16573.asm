; ============================================================================
; Function: sub_FFF16573
; Address:  0xFFF16573 - 0xFFF16628 (size=181 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF240DE (sub_FFF240BF) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF146B0 (sub_FFF146B0) [Code_Near_Call]
;   -> 0xFFF14717 (sub_FFF14717) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF1671C (sub_FFF1671C) [Code_Near_Call]
; ============================================================================

sub_FFF16573:
  ; XREF IN: 0xFFF240DE(Code_Near_Call)
  FFF16573  7EA6              push.l  r6
  FFF16575  FBF2E0050000      mov.l   #byte_5E0, r15  ; XREF OUT: 0x000005E0:byte_5E0
  FFF1657B  59F104            movu.b  4[r15], r1
  FFF1657E  ECF4              mov.l   [r15], r4
  FFF16580  59F217            movu.b  17h[r15], r2
  FFF16583  FF2341            add     r4, r1, r3
  FFF16586  6616              mov.l   #1, r6
  FFF16588  6013              sub     #1, r3
  FFF1658A  755210            cmp     #10h, r2
  FFF1658D  2158              bne.b   loc_FFF165E5  ; XREF OUT: 0xFFF165E5:loc_FFF165E5
  FFF1658F  5835              movu.b  [r3], r5
  FFF16591  755520            cmp     #20h, r5 ; ' '
  FFF16594  3B8F00            bne.w   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
  FFF16597  59F507            movu.b  7[r15], r5
  FFF1659A  F9F40803          mov.b   #3, 8[r15]
  FFF1659E  6105              cmp     #0, r5
  FFF165A0  200C              beq.b   loc_FFF165AC  ; XREF OUT: 0xFFF165AC:loc_FFF165AC
  FFF165A2  6115              cmp     #1, r5
  FFF165A4  201B              beq.b   loc_FFF165BF  ; XREF OUT: 0xFFF165BF:loc_FFF165BF
  FFF165A6  6125              cmp     #2, r5
  FFF165A8  201C              beq.b   loc_FFF165C4  ; XREF OUT: 0xFFF165C4:loc_FFF165C4
  FFF165AA  2E79              bra.b   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
loc_FFF165AC:
  ; XREF IN: 0xFFF165A0(Code_Near_Jump)
  FFF165AC  FD3C35            movu.b  [-r3], r5
  FFF165AF  755520            cmp     #20h, r5 ; ' '
  FFF165B2  210D              bne.b   loc_FFF165BF  ; XREF OUT: 0xFFF165BF:loc_FFF165BF
  FFF165B4  6011              sub     #1, r1
  FFF165B6  45F105            cmp     5[r15], r1
  FFF165B9  16                beq.s   loc_FFF165BF  ; XREF OUT: 0xFFF165BF:loc_FFF165BF
  FFF165BA  F9F4095F          mov.b   #5Fh, 9[r15] ; '_'
  FFF165BE  0A                bra.s   loc_FFF165C8  ; XREF OUT: 0xFFF165C8:loc_FFF165C8
loc_FFF165BF:
  ; XREF IN: 0xFFF165A4(Code_Near_Jump), 0xFFF165B2(Code_Near_Jump), 0xFFF165B9(Code_Near_Jump)
  FFF165BF  F9F4095E          mov.b   #5Eh, 9[r15] ; '^'
  FFF165C3  0D                bra.s   loc_FFF165C8  ; XREF OUT: 0xFFF165C8:loc_FFF165C8
loc_FFF165C4:
  ; XREF IN: 0xFFF165A8(Code_Near_Jump)
  FFF165C4  F9F40960          mov.b   #60h, 9[r15] ; '`'
loc_FFF165C8:
  ; XREF IN: 0xFFF165BE(Code_Near_Jump), 0xFFF165C3(Code_Near_Jump)
  FFF165C8  6606              mov.l   #0, r6
  FFF165CA  D7F605            mov.w   r6, 0Ah[r15]
  FFF165CD  C7F610            mov.b   r6, 10h[r15]
  FFF165D0  C7F619            mov.b   r6, 19h[r15]
  FFF165D3  C7F218            mov.b   r2, 18h[r15]
  FFF165D6  C7F60C            mov.b   r6, 0Ch[r15]
  FFF165D9  39D7E0            bsr.w   sub_FFF146B0  ; XREF OUT: 0xFFF146B0:sub_FFF146B0
  FFF165DC  393BE1            bsr.w   sub_FFF14717  ; XREF OUT: 0xFFF14717:sub_FFF14717
  FFF165DF  05297803          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF165E3  2E40              bra.b   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
loc_FFF165E5:
  ; XREF IN: 0xFFF1658D(Code_Near_Jump)
  FFF165E5  755211            cmp     #11h, r2
  FFF165E8  2130              bne.b   loc_FFF16618  ; XREF OUT: 0xFFF16618:loc_FFF16618
  FFF165EA  5835              movu.b  [r3], r5
  FFF165EC  755520            cmp     #20h, r5 ; ' '
  FFF165EF  2134              bne.b   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
  FFF165F1  FD3C35            movu.b  [-r3], r5
  FFF165F4  755520            cmp     #20h, r5 ; ' '
  FFF165F7  212C              bne.b   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
  FFF165F9  6011              sub     #1, r1
  FFF165FB  45F105            cmp     5[r15], r1
  FFF165FE  2025              beq.b   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
  FFF16600  391C01            bsr.w   sub_FFF1671C  ; XREF OUT: 0xFFF1671C:sub_FFF1671C
  FFF16603  FBF2E0050000      mov.l   #byte_5E0, r15  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16609  6606              mov.l   #0, r6
  FFF1660B  C7F619            mov.b   r6, 19h[r15]
  FFF1660E  F9F40805          mov.b   #5, 8[r15]
  FFF16612  C5FF1718          mov.b   17h[r15], 18h[r15]
  FFF16616  2E0D              bra.b   loc_FFF16623  ; XREF OUT: 0xFFF16623:loc_FFF16623
loc_FFF16618:
  ; XREF IN: 0xFFF165E8(Code_Near_Jump)
  FFF16618  6606              mov.l   #0, r6
  FFF1661A  C7F619            mov.b   r6, 19h[r15]
  FFF1661D  C7F211            mov.b   r2, 11h[r15]
  FFF16620  C7F218            mov.b   r2, 18h[r15]
loc_FFF16623:
  ; XREF IN: 0xFFF16594(Code_Near_Jump), 0xFFF165AA(Code_Near_Jump), 0xFFF165E3(Code_Near_Jump), 0xFFF165EF(Code_Near_Jump), 0xFFF165F7(Code_Near_Jump), 0xFFF165FE(Code_Near_Jump), 0xFFF16616(Code_Near_Jump)
  FFF16623  5B61              movu.b  r6, r1
  FFF16625  3F6601            rtsd    #4, r6-r6
