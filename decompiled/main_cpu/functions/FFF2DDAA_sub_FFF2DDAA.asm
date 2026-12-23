; ============================================================================
; Function: sub_FFF2DDAA
; Address:  0xFFF2DDAA - 0xFFF2DE06 (size=92 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF15698 (sub_FFF15698) [Code_Near_Call]
; ============================================================================

sub_FFF2DDAA:
  ; XREF IN: 0xFFF517D5(Data_Offset), 0xFFF554A2(Data_Offset), 0xFFF85D20(Data_Offset)
  FFF2DDAA  6E68              pushm   r6-r8
  FFF2DDAC  F84404            mov.b   #4, [r4]
  FFF2DDAF  EF48              mov.l   r4, r8
  FFF2DDB1  B09C              movu.b  3[r1], r4
  FFF2DDB3  EF16              mov.l   r1, r6
  FFF2DDB5  6607              mov.l   #0, r7
  FFF2DDB7  6154              cmp     #5, r4
  FFF2DDB9  2A30              bgt.b   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDBB  5865              movu.b  [r6], r5
  FFF2DDBD  6115              cmp     #1, r5
  FFF2DDBF  2A2A              bgt.b   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDC1  6115              cmp     #1, r5
  FFF2DDC3  212B              bne.b   loc_FFF2DDEE  ; XREF OUT: 0xFFF2DDEE:loc_FFF2DDEE
  FFF2DDC5  B06D              movu.b  1[r6], r5
  FFF2DDC7  6185              cmp     #8, r5
  FFF2DDC9  2A20              bgt.b   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDCB  6185              cmp     #8, r5
  FFF2DDCD  2121              bne.b   loc_FFF2DDEE  ; XREF OUT: 0xFFF2DDEE:loc_FFF2DDEE
  FFF2DDCF  B0E5              movu.b  2[r6], r5
  FFF2DDD1  6105              cmp     #0, r5
  FFF2DDD3  2116              bne.b   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDD5  6104              cmp     #0, r4
  FFF2DDD7  2112              bne.b   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDD9  B165              movu.b  4[r6], r5
  FFF2DDDB  6105              cmp     #0, r5
  FFF2DDDD  210C              bne.b   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDDF  B16D              movu.b  5[r6], r5
  FFF2DDE1  6105              cmp     #0, r5
  FFF2DDE3  1E                bne.s   loc_FFF2DDE9  ; XREF OUT: 0xFFF2DDE9:loc_FFF2DDE9
  FFF2DDE4  B1E5              movu.b  6[r6], r5
  FFF2DDE6  6105              cmp     #0, r5
  FFF2DDE8  16                beq.s   loc_FFF2DDEE  ; XREF OUT: 0xFFF2DDEE:loc_FFF2DDEE
loc_FFF2DDE9:
  ; XREF IN: 0xFFF2DDB9(Code_Near_Jump), 0xFFF2DDBF(Code_Near_Jump), 0xFFF2DDC9(Code_Near_Jump), 0xFFF2DDD3(Code_Near_Jump), 0xFFF2DDD7(Code_Near_Jump), 0xFFF2DDDD(Code_Near_Jump), 0xFFF2DDE3(Code_Near_Jump)
  FFF2DDE9  6617              mov.l   #1, r7
  FFF2DDEB  F88402            mov.b   #2, [r8]
loc_FFF2DDEE:
  ; XREF IN: 0xFFF2DDC3(Code_Near_Jump), 0xFFF2DDCD(Code_Near_Jump), 0xFFF2DDE8(Code_Near_Jump)
  FFF2DDEE  05AA78FE          bsr.a   sub_FFF15698  ; XREF OUT: 0xFFF15698:sub_FFF15698
  FFF2DDF2  6111              cmp     #1, r1
  FFF2DDF4  210D              bne.b   loc_FFF2DE01  ; XREF OUT: 0xFFF2DE01:loc_FFF2DE01
  FFF2DDF6  B16D              movu.b  5[r6], r5
  FFF2DDF8  6155              cmp     #5, r5
  FFF2DDFA  2B07              ble.b   loc_FFF2DE01  ; XREF OUT: 0xFFF2DE01:loc_FFF2DE01
  FFF2DDFC  6617              mov.l   #1, r7
  FFF2DDFE  F88402            mov.b   #2, [r8]
loc_FFF2DE01:
  ; XREF IN: 0xFFF2DDF4(Code_Near_Jump), 0xFFF2DDFA(Code_Near_Jump)
  FFF2DE01  EF71              mov.l   r7, r1
  FFF2DE03  3F6803            rtsd    #0Ch, r6-r8
