; ============================================================================
; Function: sub_FFF3AD60
; Address:  0xFFF3AD60 - 0xFFF3ADF7 (size=151 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF28D75 (sub_FFF28C7C) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF3AD28 (sub_FFF3AD28) [Code_Near_Call]
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF3AD03 (sub_FFF3AD03) [Code_Near_Call]
;   -> 0xFFF357BA (sub_FFF357BA) [Code_Near_Call]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF3ADF7 (sub_FFF3ADF7) [Code_Near_Call]
;   -> 0xFFF3AE1C (sub_FFF3AE1C) [Code_Near_Call]
; ============================================================================

sub_FFF3AD60:
  ; XREF IN: 0xFFF28D75(Code_Near_Call)
  FFF3AD60  7EA6              push.l  r6
  FFF3AD62  FB62AC080000      mov.l   #byte_8AC, r6  ; XREF OUT: 0x000008AC:byte_8AC
  FFF3AD68  59654E            movu.b  4Eh[r6], r5
  FFF3AD6B  6105              cmp     #0, r5
  FFF3AD6D  2010              beq.b   loc_FFF3AD7D  ; XREF OUT: 0xFFF3AD7D:loc_FFF3AD7D
  FFF3AD6F  0567C0FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF3AD73  6101              cmp     #0, r1
  FFF3AD75  18                bne.s   loc_FFF3AD7D  ; XREF OUT: 0xFFF3AD7D:loc_FFF3AD7D
  FFF3AD76  39B2FF            bsr.w   sub_FFF3AD28  ; XREF OUT: 0xFFF3AD28:sub_FFF3AD28
  FFF3AD79  F9644E00          mov.b   #0, 4Eh[r6]
loc_FFF3AD7D:
  ; XREF IN: 0xFFF3AD6D(Code_Near_Jump), 0xFFF3AD75(Code_Near_Jump)
  FFF3AD7D  5865              movu.b  [r6], r5
  FFF3AD7F  6105              cmp     #0, r5
  FFF3AD81  2073              beq.b   loc_FFF3ADF4  ; XREF OUT: 0xFFF3ADF4:loc_FFF3ADF4
  FFF3AD83  0553C0FF          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF3AD87  6101              cmp     #0, r1
  FFF3AD89  2163              bne.b   loc_FFF3ADEC  ; XREF OUT: 0xFFF3ADEC:loc_FFF3ADEC
  FFF3AD8B  6611              mov.l   #1, r1
  FFF3AD8D  059D8A00          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF3AD91  6101              cmp     #0, r1
  FFF3AD93  2159              bne.b   loc_FFF3ADEC  ; XREF OUT: 0xFFF3ADEC:loc_FFF3ADEC
  FFF3AD95  59654D            movu.b  4Dh[r6], r5
  FFF3AD98  6105              cmp     #0, r5
  FFF3AD9A  18                bne.s   loc_FFF3ADA2  ; XREF OUT: 0xFFF3ADA2:loc_FFF3ADA2
  FFF3AD9B  6611              mov.l   #1, r1
  FFF3AD9D  3966FF            bsr.w   sub_FFF3AD03  ; XREF OUT: 0xFFF3AD03:sub_FFF3AD03
  FFF3ADA0  2E46              bra.b   loc_FFF3ADE6  ; XREF OUT: 0xFFF3ADE6:loc_FFF3ADE6
loc_FFF3ADA2:
  ; XREF IN: 0xFFF3AD9A(Code_Near_Jump)
  FFF3ADA2  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF3ADA8  5845              movu.b  [r4], r5
  FFF3ADAA  456504            cmp     4[r6], r5
  FFF3ADAD  2947              blt.b   loc_FFF3ADF4  ; XREF OUT: 0xFFF3ADF4:loc_FFF3ADF4
  FFF3ADAF  050BAAFF          bsr.a   sub_FFF357BA  ; XREF OUT: 0xFFF357BA:sub_FFF357BA
  FFF3ADB3  B0ED              movu.b  3[r6], r5
  FFF3ADB5  FB42BC080000      mov.l   #byte_8BC, r4  ; XREF OUT: 0x000008BC:byte_8BC
  FFF3ADBB  FE0541            mov.b   r1, [r5, r4]
  FFF3ADBE  6215              add     #1, r5
  FFF3ADC0  FB42ABD50000      mov.l   #byte_D5AB, r4  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF3ADC6  80ED              mov.b   r5, 3[r6]
  FFF3ADC8  5B55              movu.b  r5, r5
  FFF3ADCA  F044              bset    #4, [r4].b
  FFF3ADCC  3C6200            mov.b   #0, 2[r6]
  FFF3ADCF  75553C            cmp     #3Ch, r5 ; '<'
  FFF3ADD2  2B14              ble.b   loc_FFF3ADE6  ; XREF OUT: 0xFFF3ADE6:loc_FFF3ADE6
  FFF3ADD4  B06D              movu.b  1[r6], r5
  FFF3ADD6  6105              cmp     #0, r5
  FFF3ADD8  1F                bne.s   loc_FFF3ADDF  ; XREF OUT: 0xFFF3ADDF:loc_FFF3ADDF
  FFF3ADD9  39FEFE            bsr.w   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF3ADDC  3F6601            rtsd    #4, r6-r6
loc_FFF3ADDF:
  ; XREF IN: 0xFFF3ADD8(Code_Near_Jump)
  FFF3ADDF  6601              mov.l   #0, r1
  FFF3ADE1  391600            bsr.w   sub_FFF3ADF7  ; XREF OUT: 0xFFF3ADF7:sub_FFF3ADF7
  FFF3ADE4  2E10              bra.b   loc_FFF3ADF4  ; XREF OUT: 0xFFF3ADF4:loc_FFF3ADF4
loc_FFF3ADE6:
  ; XREF IN: 0xFFF3ADA0(Code_Near_Jump), 0xFFF3ADD2(Code_Near_Jump)
  FFF3ADE6  393600            bsr.w   sub_FFF3AE1C  ; XREF OUT: 0xFFF3AE1C:sub_FFF3AE1C
  FFF3ADE9  3F6601            rtsd    #4, r6-r6
loc_FFF3ADEC:
  ; XREF IN: 0xFFF3AD89(Code_Near_Jump), 0xFFF3AD93(Code_Near_Jump)
  FFF3ADEC  6601              mov.l   #0, r1
  FFF3ADEE  3915FF            bsr.w   sub_FFF3AD03  ; XREF OUT: 0xFFF3AD03:sub_FFF3AD03
  FFF3ADF1  3F6601            rtsd    #4, r6-r6
loc_FFF3ADF4:
  ; XREF IN: 0xFFF3AD81(Code_Near_Jump), 0xFFF3ADAD(Code_Near_Jump), 0xFFF3ADE4(Code_Near_Jump)
  FFF3ADF4  3F6601            rtsd    #4, r6-r6
