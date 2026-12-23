; ============================================================================
; Function: sub_FFF6D22D
; Address:  0xFFF6D22D - 0xFFF6D38E (size=353 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6D1B3 (sub_FFF6D174) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF6E387 (sub_FFF6E387) [Code_Near_Call]
;   -> 0xFFF6D8F9 (sub_FFF6D8F9) [Code_Near_Call]
;   -> 0xFFF6E3A3 (sub_FFF6E3A3) [Code_Near_Call]
; ============================================================================

sub_FFF6D22D:
  ; XREF IN: 0xFFF6D1B3(Code_Near_Call)
  FFF6D22D  6E6A              pushm   r6-r10
  FFF6D22F  7100F0            add     #-10h, sp, sp
  FFF6D232  EF01              mov.l   sp, r1
  FFF6D234  057693FF          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6D238  5801              movu.b  10h+var_10[sp], r1
  FFF6D23A  FBA2B9200100      mov.l   #byte_120B9, r10  ; XREF OUT: 0x000120B9:byte_120B9
  FFF6D240  0518D7FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6D244  7215D007          add     #7D0h, r1, r5
  FFF6D248  B009              movu.b  10h+var_F[sp], r1
  FFF6D24A  918D              mov.w   r5, 10h+var_2[sp]
  FFF6D24C  050CD7FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6D250  8301              mov.b   r1, 10h+var_4[sp]
  FFF6D252  B081              movu.b  10h+var_E[sp], r1
  FFF6D254  0504D7FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6D258  8289              mov.b   r1, 10h+var_5[sp]
  FFF6D25A  B101              movu.b  10h+var_C[sp], r1
  FFF6D25C  05FCD6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6D260  8281              mov.b   r1, 10h+var_6[sp]
  FFF6D262  B109              movu.b  10h+var_B[sp], r1
  FFF6D264  05F4D6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6D268  8209              mov.b   r1, 10h+var_7[sp]
  FFF6D26A  B181              movu.b  10h+var_A[sp], r1
  FFF6D26C  05ECD6FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6D270  8201              mov.b   r1, 10h+var_8[sp]
  FFF6D272  710108            add     #10h+var_8, sp, r1
  FFF6D275  0521D800          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6D279  FB5298250000      mov.l   #byte_2598, r5  ; XREF OUT: 0x00002598:byte_2598
  FFF6D27F  A85B              mov.l   4[r5], r3
  FFF6D281  58A8              movu.b  [r10], r8
  FFF6D283  7503FF            cmp     #-1, r3
  FFF6D286  210F              bne.b   loc_FFF6D295  ; XREF OUT: 0xFFF6D295:loc_FFF6D295
  FFF6D288  FB42A0250000      mov.l   #byte_25A0, r4  ; XREF OUT: 0x000025A0:byte_25A0
  FFF6D28E  A84D              mov.l   4[r4], r5
  FFF6D290  7505FF            cmp     #-1, r5
  FFF6D293  2073              beq.b   loc_FFF6D306  ; XREF OUT: 0xFFF6D306:loc_FFF6D306
loc_FFF6D295:
  ; XREF IN: 0xFFF6D286(Code_Near_Jump)
  FFF6D295  6108              cmp     #0, r8
  FFF6D297  216F              bne.b   loc_FFF6D306  ; XREF OUT: 0xFFF6D306:loc_FFF6D306
  FFF6D299  7503FF            cmp     #-1, r3
  FFF6D29C  2011              beq.b   loc_FFF6D2AD  ; XREF OUT: 0xFFF6D2AD:loc_FFF6D2AD
  FFF6D29E  4713              cmp     r1, r3
  FFF6D2A0  250D              bleu.b  loc_FFF6D2AD  ; XREF OUT: 0xFFF6D2AD:loc_FFF6D2AD
  FFF6D2A2  FB9260260000      mov.l   #byte_2660, r9  ; XREF OUT: 0x00002660:byte_2660
  FFF6D2A8  F89600            mov.l   #0, [r9]
  FFF6D2AB  2E57              bra.b   loc_FFF6D302  ; XREF OUT: 0xFFF6D302:loc_FFF6D302
loc_FFF6D2AD:
  ; XREF IN: 0xFFF6D29C(Code_Near_Jump), 0xFFF6D2A0(Code_Near_Jump)
  FFF6D2AD  FB72A0250000      mov.l   #byte_25A0, r7  ; XREF OUT: 0x000025A0:byte_25A0
  FFF6D2B3  FB9260260000      mov.l   #byte_2660, r9  ; XREF OUT: 0x00002660:byte_2660
  FFF6D2B9  717604            add     #4, r7, r6
  FFF6D2BC  EC93              mov.l   [r9], r3
  FFF6D2BE  6602              mov.l   #0, r2
  FFF6D2C0  2E1A              bra.b   loc_FFF6D2DA  ; XREF OUT: 0xFFF6D2DA:loc_FFF6D2DA
loc_FFF6D2C2:
  ; XREF IN: 0xFFF6D2E6(Code_Near_Jump)
  FFF6D2C2  6182              cmp     #8, r2
  FFF6D2C4  2824              bge.b   loc_FFF6D2E8  ; XREF OUT: 0xFFF6D2E8:loc_FFF6D2E8
  FFF6D2C6  4715              cmp     r1, r5
  FFF6D2C8  2210              bgeu.b  loc_FFF6D2D8  ; XREF OUT: 0xFFF6D2D8:loc_FFF6D2D8
  FFF6D2CA  EF13              mov.l   r1, r3
  FFF6D2CC  6102              cmp     #0, r2
  FFF6D2CE  12                beq.s   loc_FFF6D2D8  ; XREF OUT: 0xFFF6D2D8:loc_FFF6D2D8
  FFF6D2CF  7125FF            add     #-1, r2, r5
  FFF6D2D2  6C35              shll    #3, r5
  FFF6D2D4  4B65              add     r6, r5
  FFF6D2D6  EC53              mov.l   [r5], r3
loc_FFF6D2D8:
  ; XREF IN: 0xFFF6D2C8(Code_Near_Jump), 0xFFF6D2CE(Code_Near_Jump)
  FFF6D2D8  6212              add     #1, r2
loc_FFF6D2DA:
  ; XREF IN: 0xFFF6D2C0(Code_Near_Jump)
  FFF6D2DA  5B22              movu.b  r2, r2
  FFF6D2DC  FDC325            shll    #3, r2, r5
  FFF6D2DF  4B65              add     r6, r5
  FFF6D2E1  EC55              mov.l   [r5], r5
  FFF6D2E3  7505FF            cmp     #-1, r5
  FFF6D2E6  21DC              bne.b   loc_FFF6D2C2  ; XREF OUT: 0xFFF6D2C2:loc_FFF6D2C2
loc_FFF6D2E8:
  ; XREF IN: 0xFFF6D2C4(Code_Near_Jump)
  FFF6D2E8  E393              mov.l   r3, [r9]
  FFF6D2EA  6182              cmp     #8, r2
  FFF6D2EC  211A              bne.b   loc_FFF6D306  ; XREF OUT: 0xFFF6D306:loc_FFF6D306
  FFF6D2EE  06857101          cmp     4[r7].l, r1
  FFF6D2F2  2514              bleu.b  loc_FFF6D306  ; XREF OUT: 0xFFF6D306:loc_FFF6D306
  FFF6D2F4  ABFD              mov.l   3Ch[r7], r5
  FFF6D2F6  4715              cmp     r1, r5
  FFF6D2F8  230A              bltu.b  loc_FFF6D302  ; XREF OUT: 0xFFF6D302:loc_FFF6D302
  FFF6D2FA  4315              sub     r1, r5
  FFF6D2FC  7605100E          cmp     #0E10h, r5
  FFF6D300  2206              bgeu.b  loc_FFF6D306  ; XREF OUT: 0xFFF6D306:loc_FFF6D306
loc_FFF6D302:
  ; XREF IN: 0xFFF6D2AB(Code_Near_Jump), 0xFFF6D2F8(Code_Near_Jump)
  FFF6D302  F8A401            mov.b   #1, [r10]
  FFF6D305  0D                bra.s   loc_FFF6D30A  ; XREF OUT: 0xFFF6D30A:loc_FFF6D30A
loc_FFF6D306:
  ; XREF IN: 0xFFF6D293(Code_Near_Jump), 0xFFF6D297(Code_Near_Jump), 0xFFF6D2EC(Code_Near_Jump), 0xFFF6D2F2(Code_Near_Jump), 0xFFF6D300(Code_Near_Jump)
  FFF6D306  6118              cmp     #1, r8
  FFF6D308  2125              bne.b   loc_FFF6D32D  ; XREF OUT: 0xFFF6D32D:loc_FFF6D32D
loc_FFF6D30A:
  ; XREF IN: 0xFFF6D305(Code_Near_Jump)
  FFF6D30A  FB9260260000      mov.l   #byte_2660, r9  ; XREF OUT: 0x00002660:byte_2660
  FFF6D310  068491            cmp     [r9].l, r1
  FFF6D313  221A              bgeu.b  loc_FFF6D32D  ; XREF OUT: 0xFFF6D32D:loc_FFF6D32D
  FFF6D315  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D31B  5845              movu.b  [r4], r5
  FFF6D31D  6125              cmp     #2, r5
  FFF6D31F  290E              blt.b   loc_FFF6D32D  ; XREF OUT: 0xFFF6D32D:loc_FFF6D32D
  FFF6D321  FB125C260000      mov.l   #byte_265C, r1  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D327  6622              mov.l   #2, r2
  FFF6D329  055E1000          bsr.a   sub_FFF6E387  ; XREF OUT: 0xFFF6E387:sub_FFF6E387
loc_FFF6D32D:
  ; XREF IN: 0xFFF6D308(Code_Near_Jump), 0xFFF6D313(Code_Near_Jump), 0xFFF6D31F(Code_Near_Jump)
  FFF6D32D  FB42B6200100      mov.l   #byte_120B6, r4  ; XREF OUT: 0x000120B6:byte_120B6
  FFF6D333  5845              movu.b  [r4], r5
  FFF6D335  6125              cmp     #2, r5
  FFF6D337  2154              bne.b   loc_FFF6D38B  ; XREF OUT: 0xFFF6D38B:loc_FFF6D38B
  FFF6D339  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF6D33F  B345              movu.b  0Ch[r4], r5
  FFF6D341  61A5              cmp     #0Ah, r5
  FFF6D343  2B48              ble.b   loc_FFF6D38B  ; XREF OUT: 0xFFF6D38B:loc_FFF6D38B
  FFF6D345  58A5              movu.b  [r10], r5
  FFF6D347  3C4C00            mov.b   #0, 0Ch[r4]
  FFF6D34A  6115              cmp     #1, r5
  FFF6D34C  2124              bne.b   loc_FFF6D370  ; XREF OUT: 0xFFF6D370:loc_FFF6D370
  FFF6D34E  FB125C260000      mov.l   #byte_265C, r1  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D354  6612              mov.l   #1, r2
  FFF6D356  05311000          bsr.a   sub_FFF6E387  ; XREF OUT: 0xFFF6E387:sub_FFF6E387
  FFF6D35A  FB425C260000      mov.l   #byte_265C, r4  ; XREF OUT: 0x0000265C:byte_265C
  FFF6D360  EC45              mov.l   [r4], r5
  FFF6D362  7505FF            cmp     #-1, r5
  FFF6D365  2126              bne.b   loc_FFF6D38B  ; XREF OUT: 0xFFF6D38B:loc_FFF6D38B
  FFF6D367  F8A400            mov.b   #0, [r10]
  FFF6D36A  398F05            bsr.w   sub_FFF6D8F9  ; XREF OUT: 0xFFF6D8F9:sub_FFF6D8F9
  FFF6D36D  3F6A09            rtsd    #24h, r6-r10 ; '$'
loc_FFF6D370:
  ; XREF IN: 0xFFF6D34C(Code_Near_Jump)
  FFF6D370  FB42E0250000      mov.l   #byte_25E0, r4  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D376  59452C            movu.b  2Ch[r4], r5
  FFF6D379  6125              cmp     #2, r5
  FFF6D37B  2010              beq.b   loc_FFF6D38B  ; XREF OUT: 0xFFF6D38B:loc_FFF6D38B
  FFF6D37D  6135              cmp     #3, r5
  FFF6D37F  200C              beq.b   loc_FFF6D38B  ; XREF OUT: 0xFFF6D38B:loc_FFF6D38B
  FFF6D381  FB12E0250000      mov.l   #byte_25E0, r1  ; XREF OUT: 0x000025E0:byte_25E0
  FFF6D387  051C1000          bsr.a   sub_FFF6E3A3  ; XREF OUT: 0xFFF6E3A3:sub_FFF6E3A3
loc_FFF6D38B:
  ; XREF IN: 0xFFF6D337(Code_Near_Jump), 0xFFF6D343(Code_Near_Jump), 0xFFF6D365(Code_Near_Jump), 0xFFF6D37B(Code_Near_Jump), 0xFFF6D37F(Code_Near_Jump)
  FFF6D38B  3F6A09            rtsd    #24h, r6-r10
