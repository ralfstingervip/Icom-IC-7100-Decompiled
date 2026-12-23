; ============================================================================
; Function: sub_FFF1632A
; Address:  0xFFF1632A - 0xFFF16403 (size=217 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF16207 (sub_FFF16207) [Code_Near_Call]
;   -> 0xFFF17430 (sub_FFF17430) [Code_Near_Call]
;   -> 0xFFF146B0 (sub_FFF146B0) [Code_Near_Call]
;   -> 0xFFF14717 (sub_FFF14717) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
;   -> 0xFFF1746F (sub_FFF1746F) [Code_Near_Call]
;   -> 0xFFF16403 (sub_FFF16403) [Code_Near_Call]
;   -> 0xFFF1647D (sub_FFF1647D) [Code_Near_Call]
; ============================================================================

sub_FFF1632A:
  ; XREF IN: 0xFFF23EB7(Data_Offset)
  FFF1632A  6E68              pushm   r6-r8
  FFF1632C  6040              sub     #4, sp
  FFF1632E  FB82E0050000      mov.l   #byte_5E0, r8  ; XREF OUT: 0x000005E0:byte_5E0
  FFF16334  EC87              mov.l   [r8], r7
  FFF16336  598511            movu.b  11h[r8], r5
  FFF16339  498705            add     5[r8], r7
  FFF1633C  6105              cmp     #0, r5
  FFF1633E  2155              bne.b   loc_FFF16393  ; XREF OUT: 0xFFF16393:loc_FFF16393
  FFF16340  39C7FE            bsr.w   sub_FFF16207  ; XREF OUT: 0xFFF16207:sub_FFF16207
  FFF16343  FDA116            shar    #1, r1, r6
  FFF16346  71612F            add     #2Fh, r6, r1 ; '/'
  FFF16349  5B11              movu.b  r1, r1
  FFF1634B  39E510            bsr.w   sub_FFF17430  ; XREF OUT: 0xFFF17430:sub_FFF17430
  FFF1634E  6121              cmp     #2, r1
  FFF16350  2805              bge.b   loc_FFF16355  ; XREF OUT: 0xFFF16355:loc_FFF16355
  FFF16352  38AC00            bra.w   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
loc_FFF16355:
  ; XREF IN: 0xFFF16350(Code_Near_Jump)
  FFF16355  71652F            add     #2Fh, r6, r5 ; '/'
  FFF16358  C78509            mov.b   r5, 9[r8]
  FFF1635B  6605              mov.l   #0, r5
  FFF1635D  F9850501          mov.w   #1, 0Ah[r8]
  FFF16361  F9840802          mov.b   #2, 8[r8]
  FFF16365  C78510            mov.b   r5, 10h[r8]
  FFF16368  C7850C            mov.b   r5, 0Ch[r8]
  FFF1636B  3945E3            bsr.w   sub_FFF146B0  ; XREF OUT: 0xFFF146B0:sub_FFF146B0
  FFF1636E  39A9E3            bsr.w   sub_FFF14717  ; XREF OUT: 0xFFF14717:sub_FFF14717
  FFF16371  5D8305            movu.w  0Ah[r8], r3
  FFF16374  FB221FA80000      mov.l   #byte_A81F, r2  ; XREF OUT: 0x0000A81F:byte_A81F
  FFF1637A  0B                bra.s   loc_FFF1637D  ; XREF OUT: 0xFFF1637D:loc_FFF1637D
loc_FFF1637B:
  ; XREF IN: 0xFFF16388(Code_Near_Jump)
  FFF1637B  6213              add     #1, r3
loc_FFF1637D:
  ; XREF IN: 0xFFF1637A(Code_Near_Jump)
  FFF1637D  5F33              movu.w  r3, r3
  FFF1637F  EF34              mov.l   r3, r4
  FFF16381  6334              mul     #3, r4
  FFF16383  FEC425            movu.b  [r4, r2], r5
  FFF16386  6105              cmp     #0, r5
  FFF16388  20F3              beq.b   loc_FFF1637B  ; XREF OUT: 0xFFF1637B:loc_FFF1637B
  FFF1638A  D78305            mov.w   r3, 0Ah[r8]
  FFF1638D  057B7A03          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF16391  2E6D              bra.b   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
loc_FFF16393:
  ; XREF IN: 0xFFF1633E(Code_Near_Jump)
  FFF16393  6115              cmp     #1, r5
  FFF16395  214B              bne.b   loc_FFF163E0  ; XREF OUT: 0xFFF163E0:loc_FFF163E0
  FFF16397  3970FE            bsr.w   sub_FFF16207  ; XREF OUT: 0xFFF16207:sub_FFF16207
  FFF1639A  6A11              shar    #1, r1
  FFF1639C  5B16              movu.b  r1, r6
  FFF1639E  EF61              mov.l   r6, r1
  FFF163A0  399010            bsr.w   sub_FFF17430  ; XREF OUT: 0xFFF17430:sub_FFF17430
  FFF163A3  6121              cmp     #2, r1
  FFF163A5  2959              blt.b   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
  FFF163A7  598508            movu.b  8[r8], r5
  FFF163AA  6105              cmp     #0, r5
  FFF163AC  1D                bne.s   loc_FFF163B1  ; XREF OUT: 0xFFF163B1:loc_FFF163B1
  FFF163AD  F9850500          mov.w   #0, 0Ah[r8]
loc_FFF163B1:
  ; XREF IN: 0xFFF163AC(Code_Near_Jump)
  FFF163B1  5D8205            movu.w  0Ah[r8], r2
  FFF163B4  6011              sub     #1, r1
  FFF163B6  6212              add     #1, r2
  FFF163B8  D78205            mov.w   r2, 0Ah[r8]
  FFF163BB  5F22              movu.w  r2, r2
  FFF163BD  4712              cmp     r1, r2
  FFF163BF  2B07              ble.b   loc_FFF163C6  ; XREF OUT: 0xFFF163C6:loc_FFF163C6
  FFF163C1  6602              mov.l   #0, r2
  FFF163C3  D78205            mov.w   r2, 0Ah[r8]
loc_FFF163C6:
  ; XREF IN: 0xFFF163BF(Code_Near_Jump)
  FFF163C6  EF03              mov.l   sp, r3
  FFF163C8  EF61              mov.l   r6, r1
  FFF163CA  39A510            bsr.w   sub_FFF1746F  ; XREF OUT: 0xFFF1746F:sub_FFF1746F
  FFF163CD  EF02              mov.l   sp, r2
  FFF163CF  EF13              mov.l   r1, r3
  FFF163D1  EF71              mov.l   r7, r1
  FFF163D3  7F8F              smovf
  FFF163D5  5D8505            movu.w  0Ah[r8], r5
  FFF163D8  6105              cmp     #0, r5
  FFF163DA  FCD18108          scne.b  8[r8]
  FFF163DE  2E20              bra.b   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
loc_FFF163E0:
  ; XREF IN: 0xFFF16395(Code_Near_Jump)
  FFF163E0  598508            movu.b  8[r8], r5
  FFF163E3  6105              cmp     #0, r5
  FFF163E5  210F              bne.b   loc_FFF163F4  ; XREF OUT: 0xFFF163F4:loc_FFF163F4
  FFF163E7  391C00            bsr.w   sub_FFF16403  ; XREF OUT: 0xFFF16403:sub_FFF16403
  FFF163EA  6101              cmp     #0, r1
  FFF163EC  2112              bne.b   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
  FFF163EE  F9840801          mov.b   #1, 8[r8]
  FFF163F2  2E0C              bra.b   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
loc_FFF163F4:
  ; XREF IN: 0xFFF163E5(Code_Near_Jump)
  FFF163F4  398900            bsr.w   sub_FFF1647D  ; XREF OUT: 0xFFF1647D:sub_FFF1647D
  FFF163F7  6101              cmp     #0, r1
  FFF163F9  1D                bne.s   loc_FFF163FE  ; XREF OUT: 0xFFF163FE:loc_FFF163FE
  FFF163FA  F9840800          mov.b   #0, 8[r8]
loc_FFF163FE:
  ; XREF IN: 0xFFF16352(Code_Near_Jump), 0xFFF16391(Code_Near_Jump), 0xFFF163A5(Code_Near_Jump), 0xFFF163DE(Code_Near_Jump), 0xFFF163EC(Code_Near_Jump), 0xFFF163F2(Code_Near_Jump), 0xFFF163F9(Code_Near_Jump)
  FFF163FE  6601              mov.l   #0, r1
  FFF16400  3F6804            rtsd    #10h, r6-r8
