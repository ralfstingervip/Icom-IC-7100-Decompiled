; ============================================================================
; Function: sub_FFF190F0
; Address:  0xFFF190F0 - 0xFFF1922B (size=315 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1BE47 (sub_FFF1B9B1) [Code_Near_Call]
;   <- 0xFFF1CE44 (sub_FFF1CD23) [Code_Near_Call]
;   <- 0xFFF28DF7 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F74 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290D9 (sub_FFF28FBC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF3F726 (sub_FFF3F726) [Code_Near_Call]
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Call]
;   -> 0xFFF19352 (sub_FFF19352) [Code_Near_Call]
;   -> 0xFFF365A3 (sub_FFF365A3) [Code_Near_Call]
; ============================================================================

sub_FFF190F0:
  ; XREF IN: 0xFFF1BE47(Code_Near_Call), 0xFFF1CE44(Code_Near_Call), 0xFFF28DF7(Code_Near_Call), 0xFFF28F74(Code_Near_Call), 0xFFF290D9(Code_Near_Call)
  FFF190F0  6E68              pushm   r6-r8
  FFF190F2  FB42E8D50000      mov.l   #byte_D5E8, r4  ; XREF OUT: 0x0000D5E8:byte_D5E8
  FFF190F8  5841              movu.b  [r4], r1
  FFF190FA  FB52DE73F8FF      mov.l   #unk_FFF873DE, r5  ; XREF OUT: 0xFFF873DE:unk_FFF873DE
  FFF19100  FDC414            shll    #4, r1, r4
  FFF19103  FEC458            movu.b  [r4, r5], r8
  FFF19106  FB42B7D50000      mov.l   #byte_D5B7, r4  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1910C  5845              movu.b  [r4], r5
  FFF1910E  6606              mov.l   #0, r6
  FFF19110  EF67              mov.l   r6, r7
  FFF19112  6115              cmp     #1, r5
  FFF19114  211E              bne.b   loc_FFF19132  ; XREF OUT: 0xFFF19132:loc_FFF19132
  FFF19116  FB42BCD50000      mov.l   #byte_D5BC, r4  ; XREF OUT: 0x0000D5BC:byte_D5BC
  FFF1911C  5842              movu.b  [r4], r2
  FFF1911E  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF19124  B3CD              movu.b  0Fh[r4], r5
  FFF19126  64F5              and     #0Fh, r5
  FFF19128  6165              cmp     #6, r5
  FFF1912A  3B9B00            bne.w   loc_FFF191C5  ; XREF OUT: 0xFFF191C5:loc_FFF191C5
  FFF1912D  6616              mov.l   #1, r6
  FFF1912F  389600            bra.w   loc_FFF191C5  ; XREF OUT: 0xFFF191C5:loc_FFF191C5
loc_FFF19132:
  ; XREF IN: 0xFFF19114(Code_Near_Jump)
  FFF19132  05F46502          bsr.a   sub_FFF3F726  ; XREF OUT: 0xFFF3F726:sub_FFF3F726
  FFF19136  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF1913C  EF14              mov.l   r1, r4
  FFF1913E  F456              btst    #6, [r5].b
  FFF19140  210F              bne.b   loc_FFF1914F  ; XREF OUT: 0xFFF1914F:loc_FFF1914F
  FFF19142  FB123EAA0000      mov.l   #byte_AA3E, r1  ; XREF OUT: 0x0000AA3E:byte_AA3E
  FFF19148  5815              movu.b  [r1], r5
  FFF1914A  6105              cmp     #0, r5
  FFF1914C  1B                bne.s   loc_FFF1914F  ; XREF OUT: 0xFFF1914F:loc_FFF1914F
  FFF1914D  6617              mov.l   #1, r7
loc_FFF1914F:
  ; XREF IN: 0xFFF19140(Code_Near_Jump), 0xFFF1914C(Code_Near_Jump)
  FFF1914F  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF19155  F457              btst    #7, [r5].b
  FFF19157  200D              beq.b   loc_FFF19164  ; XREF OUT: 0xFFF19164:loc_FFF19164
  FFF19159  FB52A7D40000      mov.l   #byte_D4A7, r5  ; XREF OUT: 0x0000D4A7:byte_D4A7
  FFF1915F  FEC851            movu.b  [r8, r5], r1
  FFF19162  2E31              bra.b   loc_FFF19193  ; XREF OUT: 0xFFF19193:loc_FFF19193
loc_FFF19164:
  ; XREF IN: 0xFFF19157(Code_Near_Jump)
  FFF19164  FB32E42C0000      mov.l   #byte_2CE4, r3  ; XREF OUT: 0x00002CE4:byte_2CE4
  FFF1916A  FDC385            shll    #3, r8, r5
  FFF1916D  4B53              add     r5, r3
  FFF1916F  FB52E1C20000      mov.l   #byte_C2E1, r5  ; XREF OUT: 0x0000C2E1:byte_C2E1
  FFF19175  FEC451            movu.b  [r4, r5], r1
  FFF19178  FB22208BF8FF      mov.l   #unk_FFF88B20, r2  ; XREF OUT: 0xFFF88B20:unk_FFF88B20
  FFF1917E  6644              mov.l   #4, r4
  FFF19180  051A1A00          bsr.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
  FFF19184  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1918A  B3CD              movu.b  0Fh[r4], r5
  FFF1918C  64F5              and     #0Fh, r5
  FFF1918E  6165              cmp     #6, r5
  FFF19190  1B                bne.s   loc_FFF19193  ; XREF OUT: 0xFFF19193:loc_FFF19193
  FFF19191  6616              mov.l   #1, r6
loc_FFF19193:
  ; XREF IN: 0xFFF19162(Code_Near_Jump), 0xFFF19190(Code_Near_Jump)
  FFF19193  5B11              movu.b  r1, r1
  FFF19195  39BD01            bsr.w   sub_FFF19352  ; XREF OUT: 0xFFF19352:sub_FFF19352
  FFF19198  FB52AAD50000      mov.l   #byte_D5AA, r5  ; XREF OUT: 0x0000D5AA:byte_D5AA
  FFF1919E  EF12              mov.l   r1, r2
  FFF191A0  F457              btst    #7, [r5].b
  FFF191A2  2015              beq.b   loc_FFF191B7  ; XREF OUT: 0xFFF191B7:loc_FFF191B7
  FFF191A4  FB32AAD40000      mov.l   #byte_D4AA, r3  ; XREF OUT: 0x0000D4AA:byte_D4AA
  FFF191AA  FEC835            movu.b  [r8, r3], r5
  FFF191AD  EF24              mov.l   r2, r4
  FFF191AF  FF3245            mul     r4, r5, r2
  FFF191B2  FD7882FF00        div     #0FFh, r2
loc_FFF191B7:
  ; XREF IN: 0xFFF191A2(Code_Near_Jump)
  FFF191B7  FB5255D40000      mov.l   #byte_D455, r5  ; XREF OUT: 0x0000D455:byte_D455
  FFF191BD  4B85              add     r8, r5
  FFF191BF  5B22              movu.b  r2, r2
  FFF191C1  FC115216          max     16h[r5], r2
loc_FFF191C5:
  ; XREF IN: 0xFFF1912A(Code_Near_Jump), 0xFFF1912F(Code_Near_Jump)
  FFF191C5  5B22              movu.b  r2, r2
  FFF191C7  6107              cmp     #0, r7
  FFF191C9  2019              beq.b   loc_FFF191E2  ; XREF OUT: 0xFFF191E2:loc_FFF191E2
  FFF191CB  FB123CAA0000      mov.l   #byte_AA3C, r1  ; XREF OUT: 0x0000AA3C:byte_AA3C
  FFF191D1  5813              movu.b  [r1], r3
  FFF191D3  4732              cmp     r3, r2
  FFF191D5  2B06              ble.b   loc_FFF191DB  ; XREF OUT: 0xFFF191DB:loc_FFF191DB
  FFF191D7  713201            add     #1, r3, r2
  FFF191DA  08                bra.s   loc_FFF191E2  ; XREF OUT: 0xFFF191E2:loc_FFF191E2
loc_FFF191DB:
  ; XREF IN: 0xFFF191D5(Code_Near_Jump)
  FFF191DB  4732              cmp     r3, r2
  FFF191DD  2805              bge.b   loc_FFF191E2  ; XREF OUT: 0xFFF191E2:loc_FFF191E2
  FFF191DF  7132FF            add     #-1, r3, r2
loc_FFF191E2:
  ; XREF IN: 0xFFF191C9(Code_Near_Jump), 0xFFF191DA(Code_Near_Jump), 0xFFF191DD(Code_Near_Jump)
  FFF191E2  FB123CAA0000      mov.l   #byte_AA3C, r1  ; XREF OUT: 0x0000AA3C:byte_AA3C
  FFF191E8  C312              mov.b   r2, [r1]
  FFF191EA  5B22              movu.b  r2, r2
  FFF191EC  EF23              mov.l   r2, r3
  FFF191EE  6106              cmp     #0, r6
  FFF191F0  2015              beq.b   loc_FFF19205  ; XREF OUT: 0xFFF19205:loc_FFF19205
  FFF191F2  FB42AFD40000      mov.l   #byte_D4AF, r4  ; XREF OUT: 0x0000D4AF:byte_D4AF
  FFF191F8  FEC845            movu.b  [r8, r4], r5
  FFF191FB  FF3235            mul     r3, r5, r2
  FFF191FE  FD7882FF00        div     #0FFh, r2
  FFF19203  5B22              movu.b  r2, r2
loc_FFF19205:
  ; XREF IN: 0xFFF191F0(Code_Near_Jump)
  FFF19205  FB5285DA0000      mov.l   #byte_DA85, r5  ; XREF OUT: 0x0000DA85:byte_DA85
  FFF1920B  F456              btst    #6, [r5].b
  FFF1920D  FCDB52            scgeu.l r5
  FFF19210  FB123EAA0000      mov.l   #byte_AA3E, r1  ; XREF OUT: 0x0000AA3E:byte_AA3E
  FFF19216  FB4250340000      mov.l   #byte_3450, r4  ; XREF OUT: 0x00003450:byte_3450
  FFF1921C  C315              mov.b   r5, [r1]
  FFF1921E  454208            cmp     8[r4], r2
  FFF19221  17                beq.s   loc_FFF19228  ; XREF OUT: 0xFFF19228:loc_FFF19228
  FFF19222  6681              mov.l   #8, r1
  FFF19224  057FD301          bsr.a   sub_FFF365A3  ; XREF OUT: 0xFFF365A3:sub_FFF365A3
loc_FFF19228:
  ; XREF IN: 0xFFF19221(Code_Near_Jump)
  FFF19228  3F6803            rtsd    #0Ch, r6-r8
