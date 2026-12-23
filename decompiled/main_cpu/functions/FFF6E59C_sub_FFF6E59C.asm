; ============================================================================
; Function: sub_FFF6E59C
; Address:  0xFFF6E59C - 0xFFF6E6FD (size=353 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6E522 (sub_FFF6E4E3) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF665AA (sub_FFF665AA) [Code_Near_Call]
;   -> 0xFFF1A958 (sub_FFF1A958) [Code_Near_Call]
;   -> 0xFFF7AA96 (sub_FFF7AA96) [Code_Near_Call]
;   -> 0xFFF6E38E (sub_FFF6E38E) [Code_Near_Call]
;   -> 0xFFF6EC68 (sub_FFF6EC68) [Code_Near_Call]
;   -> 0xFFF6E3AE (sub_FFF6E3AE) [Code_Near_Call]
; ============================================================================

sub_FFF6E59C:
  ; XREF IN: 0xFFF6E522(Code_Near_Call)
  FFF6E59C  6E6A              pushm   r6-r10
  FFF6E59E  7100F0            add     #-10h, sp, sp
  FFF6E5A1  EF01              mov.l   sp, r1
  FFF6E5A3  050780FF          bsr.a   sub_FFF665AA  ; XREF OUT: 0xFFF665AA:sub_FFF665AA
  FFF6E5A7  5801              movu.b  10h+var_10[sp], r1
  FFF6E5A9  FBA27F270100      mov.l   #byte_1277F, r10  ; XREF OUT: 0x0001277F:byte_1277F
  FFF6E5AF  05A9C3FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E5B3  7215D007          add     #7D0h, r1, r5
  FFF6E5B7  B009              movu.b  10h+var_F[sp], r1
  FFF6E5B9  918D              mov.w   r5, 10h+var_2[sp]
  FFF6E5BB  059DC3FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E5BF  8301              mov.b   r1, 10h+var_4[sp]
  FFF6E5C1  B081              movu.b  10h+var_E[sp], r1
  FFF6E5C3  0595C3FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E5C7  8289              mov.b   r1, 10h+var_5[sp]
  FFF6E5C9  B101              movu.b  10h+var_C[sp], r1
  FFF6E5CB  058DC3FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E5CF  8281              mov.b   r1, 10h+var_6[sp]
  FFF6E5D1  B109              movu.b  10h+var_B[sp], r1
  FFF6E5D3  0585C3FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E5D7  8209              mov.b   r1, 10h+var_7[sp]
  FFF6E5D9  B181              movu.b  10h+var_A[sp], r1
  FFF6E5DB  057DC3FA          bsr.a   sub_FFF1A958  ; XREF OUT: 0xFFF1A958:sub_FFF1A958
  FFF6E5DF  8201              mov.b   r1, 10h+var_8[sp]
  FFF6E5E1  710108            add     #10h+var_8, sp, r1
  FFF6E5E4  05B2C400          bsr.a   sub_FFF7AA96  ; XREF OUT: 0xFFF7AA96:sub_FFF7AA96
  FFF6E5E8  FB52D0260000      mov.l   #byte_26D0, r5  ; XREF OUT: 0x000026D0:byte_26D0
  FFF6E5EE  A85B              mov.l   4[r5], r3
  FFF6E5F0  58A8              movu.b  [r10], r8
  FFF6E5F2  7503FF            cmp     #-1, r3
  FFF6E5F5  210F              bne.b   loc_FFF6E604  ; XREF OUT: 0xFFF6E604:loc_FFF6E604
  FFF6E5F7  FB42D8260000      mov.l   #byte_26D8, r4  ; XREF OUT: 0x000026D8:byte_26D8
  FFF6E5FD  A84D              mov.l   4[r4], r5
  FFF6E5FF  7505FF            cmp     #-1, r5
  FFF6E602  2073              beq.b   loc_FFF6E675  ; XREF OUT: 0xFFF6E675:loc_FFF6E675
loc_FFF6E604:
  ; XREF IN: 0xFFF6E5F5(Code_Near_Jump)
  FFF6E604  6108              cmp     #0, r8
  FFF6E606  216F              bne.b   loc_FFF6E675  ; XREF OUT: 0xFFF6E675:loc_FFF6E675
  FFF6E608  7503FF            cmp     #-1, r3
  FFF6E60B  2011              beq.b   loc_FFF6E61C  ; XREF OUT: 0xFFF6E61C:loc_FFF6E61C
  FFF6E60D  4713              cmp     r1, r3
  FFF6E60F  250D              bleu.b  loc_FFF6E61C  ; XREF OUT: 0xFFF6E61C:loc_FFF6E61C
  FFF6E611  FB9298270000      mov.l   #byte_2798, r9  ; XREF OUT: 0x00002798:byte_2798
  FFF6E617  F89600            mov.l   #0, [r9]
  FFF6E61A  2E57              bra.b   loc_FFF6E671  ; XREF OUT: 0xFFF6E671:loc_FFF6E671
loc_FFF6E61C:
  ; XREF IN: 0xFFF6E60B(Code_Near_Jump), 0xFFF6E60F(Code_Near_Jump)
  FFF6E61C  FB72D8260000      mov.l   #byte_26D8, r7  ; XREF OUT: 0x000026D8:byte_26D8
  FFF6E622  FB9298270000      mov.l   #byte_2798, r9  ; XREF OUT: 0x00002798:byte_2798
  FFF6E628  717604            add     #4, r7, r6
  FFF6E62B  EC93              mov.l   [r9], r3
  FFF6E62D  6602              mov.l   #0, r2
  FFF6E62F  2E1A              bra.b   loc_FFF6E649  ; XREF OUT: 0xFFF6E649:loc_FFF6E649
loc_FFF6E631:
  ; XREF IN: 0xFFF6E655(Code_Near_Jump)
  FFF6E631  6182              cmp     #8, r2
  FFF6E633  2824              bge.b   loc_FFF6E657  ; XREF OUT: 0xFFF6E657:loc_FFF6E657
  FFF6E635  4715              cmp     r1, r5
  FFF6E637  2210              bgeu.b  loc_FFF6E647  ; XREF OUT: 0xFFF6E647:loc_FFF6E647
  FFF6E639  EF13              mov.l   r1, r3
  FFF6E63B  6102              cmp     #0, r2
  FFF6E63D  12                beq.s   loc_FFF6E647  ; XREF OUT: 0xFFF6E647:loc_FFF6E647
  FFF6E63E  7125FF            add     #-1, r2, r5
  FFF6E641  6C35              shll    #3, r5
  FFF6E643  4B65              add     r6, r5
  FFF6E645  EC53              mov.l   [r5], r3
loc_FFF6E647:
  ; XREF IN: 0xFFF6E637(Code_Near_Jump), 0xFFF6E63D(Code_Near_Jump)
  FFF6E647  6212              add     #1, r2
loc_FFF6E649:
  ; XREF IN: 0xFFF6E62F(Code_Near_Jump)
  FFF6E649  5B22              movu.b  r2, r2
  FFF6E64B  FDC325            shll    #3, r2, r5
  FFF6E64E  4B65              add     r6, r5
  FFF6E650  EC55              mov.l   [r5], r5
  FFF6E652  7505FF            cmp     #-1, r5
  FFF6E655  21DC              bne.b   loc_FFF6E631  ; XREF OUT: 0xFFF6E631:loc_FFF6E631
loc_FFF6E657:
  ; XREF IN: 0xFFF6E633(Code_Near_Jump)
  FFF6E657  E393              mov.l   r3, [r9]
  FFF6E659  6182              cmp     #8, r2
  FFF6E65B  211A              bne.b   loc_FFF6E675  ; XREF OUT: 0xFFF6E675:loc_FFF6E675
  FFF6E65D  06857101          cmp     4[r7].l, r1
  FFF6E661  2514              bleu.b  loc_FFF6E675  ; XREF OUT: 0xFFF6E675:loc_FFF6E675
  FFF6E663  ABFD              mov.l   3Ch[r7], r5
  FFF6E665  4715              cmp     r1, r5
  FFF6E667  230A              bltu.b  loc_FFF6E671  ; XREF OUT: 0xFFF6E671:loc_FFF6E671
  FFF6E669  4315              sub     r1, r5
  FFF6E66B  7605100E          cmp     #0E10h, r5
  FFF6E66F  2206              bgeu.b  loc_FFF6E675  ; XREF OUT: 0xFFF6E675:loc_FFF6E675
loc_FFF6E671:
  ; XREF IN: 0xFFF6E61A(Code_Near_Jump), 0xFFF6E667(Code_Near_Jump)
  FFF6E671  F8A401            mov.b   #1, [r10]
  FFF6E674  0D                bra.s   loc_FFF6E679  ; XREF OUT: 0xFFF6E679:loc_FFF6E679
loc_FFF6E675:
  ; XREF IN: 0xFFF6E602(Code_Near_Jump), 0xFFF6E606(Code_Near_Jump), 0xFFF6E65B(Code_Near_Jump), 0xFFF6E661(Code_Near_Jump), 0xFFF6E66F(Code_Near_Jump)
  FFF6E675  6118              cmp     #1, r8
  FFF6E677  2125              bne.b   loc_FFF6E69C  ; XREF OUT: 0xFFF6E69C:loc_FFF6E69C
loc_FFF6E679:
  ; XREF IN: 0xFFF6E674(Code_Near_Jump)
  FFF6E679  FB9298270000      mov.l   #byte_2798, r9  ; XREF OUT: 0x00002798:byte_2798
  FFF6E67F  068491            cmp     [r9].l, r1
  FFF6E682  221A              bgeu.b  loc_FFF6E69C  ; XREF OUT: 0xFFF6E69C:loc_FFF6E69C
  FFF6E684  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E68A  5845              movu.b  [r4], r5
  FFF6E68C  6125              cmp     #2, r5
  FFF6E68E  290E              blt.b   loc_FFF6E69C  ; XREF OUT: 0xFFF6E69C:loc_FFF6E69C
  FFF6E690  FB1294270000      mov.l   #byte_2794, r1  ; XREF OUT: 0x00002794:byte_2794
  FFF6E696  6622              mov.l   #2, r2
  FFF6E698  05F6FCFF          bsr.a   sub_FFF6E38E  ; XREF OUT: 0xFFF6E38E:sub_FFF6E38E
loc_FFF6E69C:
  ; XREF IN: 0xFFF6E677(Code_Near_Jump), 0xFFF6E682(Code_Near_Jump), 0xFFF6E68E(Code_Near_Jump)
  FFF6E69C  FB427C270100      mov.l   #byte_1277C, r4  ; XREF OUT: 0x0001277C:byte_1277C
  FFF6E6A2  5845              movu.b  [r4], r5
  FFF6E6A4  6125              cmp     #2, r5
  FFF6E6A6  2154              bne.b   loc_FFF6E6FA  ; XREF OUT: 0xFFF6E6FA:loc_FFF6E6FA
  FFF6E6A8  FB4202DA0000      mov.l   #byte_DA02, r4  ; XREF OUT: 0x0000DA02:byte_DA02
  FFF6E6AE  B34D              movu.b  0Dh[r4], r5
  FFF6E6B0  61A5              cmp     #0Ah, r5
  FFF6E6B2  2B48              ble.b   loc_FFF6E6FA  ; XREF OUT: 0xFFF6E6FA:loc_FFF6E6FA
  FFF6E6B4  58A5              movu.b  [r10], r5
  FFF6E6B6  3C4D00            mov.b   #0, 0Dh[r4]
  FFF6E6B9  6115              cmp     #1, r5
  FFF6E6BB  2124              bne.b   loc_FFF6E6DF  ; XREF OUT: 0xFFF6E6DF:loc_FFF6E6DF
  FFF6E6BD  FB1294270000      mov.l   #byte_2794, r1  ; XREF OUT: 0x00002794:byte_2794
  FFF6E6C3  6612              mov.l   #1, r2
  FFF6E6C5  05C9FCFF          bsr.a   sub_FFF6E38E  ; XREF OUT: 0xFFF6E38E:sub_FFF6E38E
  FFF6E6C9  FB4294270000      mov.l   #byte_2794, r4  ; XREF OUT: 0x00002794:byte_2794
  FFF6E6CF  EC45              mov.l   [r4], r5
  FFF6E6D1  7505FF            cmp     #-1, r5
  FFF6E6D4  2126              bne.b   loc_FFF6E6FA  ; XREF OUT: 0xFFF6E6FA:loc_FFF6E6FA
  FFF6E6D6  F8A400            mov.b   #0, [r10]
  FFF6E6D9  398F05            bsr.w   sub_FFF6EC68  ; XREF OUT: 0xFFF6EC68:sub_FFF6EC68
  FFF6E6DC  3F6A09            rtsd    #24h, r6-r10 ; '$'
loc_FFF6E6DF:
  ; XREF IN: 0xFFF6E6BB(Code_Near_Jump)
  FFF6E6DF  FB4218270000      mov.l   #byte_2718, r4  ; XREF OUT: 0x00002718:byte_2718
  FFF6E6E5  59452C            movu.b  2Ch[r4], r5
  FFF6E6E8  6125              cmp     #2, r5
  FFF6E6EA  2010              beq.b   loc_FFF6E6FA  ; XREF OUT: 0xFFF6E6FA:loc_FFF6E6FA
  FFF6E6EC  6135              cmp     #3, r5
  FFF6E6EE  200C              beq.b   loc_FFF6E6FA  ; XREF OUT: 0xFFF6E6FA:loc_FFF6E6FA
  FFF6E6F0  FB1218270000      mov.l   #byte_2718, r1  ; XREF OUT: 0x00002718:byte_2718
  FFF6E6F6  05B8FCFF          bsr.a   sub_FFF6E3AE  ; XREF OUT: 0xFFF6E3AE:sub_FFF6E3AE
loc_FFF6E6FA:
  ; XREF IN: 0xFFF6E6A6(Code_Near_Jump), 0xFFF6E6B2(Code_Near_Jump), 0xFFF6E6D4(Code_Near_Jump), 0xFFF6E6EA(Code_Near_Jump), 0xFFF6E6EE(Code_Near_Jump)
  FFF6E6FA  3F6A09            rtsd    #24h, r6-r10
