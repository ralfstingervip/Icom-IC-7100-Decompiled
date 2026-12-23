; ============================================================================
; Function: sub_FFF158E9
; Address:  0xFFF158E9 - 0xFFF15BB9 (size=720 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF15701 (sub_FFF156E3) [Code_Near_Call]
;   <- 0xFFF15774 (sub_FFF15742) [Code_Near_Call]
;   <- 0xFFF23C4F (sub_FFF23C03) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF16403 (sub_FFF16403) [Code_Near_Call]
;   -> 0xFFF1647D (sub_FFF1647D) [Code_Near_Call]
;   -> 0xFFF162F9 (sub_FFF162F9) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF1623B (sub_FFF1623B) [Code_Near_Call]
;   -> 0xFFF15D58 (sub_FFF15D58) [Code_Near_Call]
;   -> 0xFFF160AD (sub_FFF160AD) [Code_Near_Call]
;   -> 0xFFF15C65 (sub_FFF15C65) [Code_Near_Call]
; ============================================================================

sub_FFF158E9:
  ; XREF IN: 0xFFF15701(Code_Near_Call), 0xFFF15774(Code_Near_Call), 0xFFF23C4F(Code_Near_Call)
  FFF158E9  6E69              pushm   r6-r9
  FFF158EB  FB521EADF9FF      mov.l   #unk_FFF9AD1E, r5  ; XREF OUT: 0xFFF9AD1E:unk_FFF9AD1E
  FFF158F1  5B11              movu.b  r1, r1
  FFF158F3  FEC154            movu.b  [r1, r5], r4
  FFF158F6  6616              mov.l   #1, r6
  FFF158F8  FB9250050000      mov.l   #byte_550, r9  ; XREF OUT: 0x00000550:byte_550
  FFF158FE  EF68              mov.l   r6, r8
  FFF15900  6637              mov.l   #3, r7
  FFF15902  C794A3            mov.b   r4, 0A3h[r9]
  FFF15905  6194              cmp     #9, r4
  FFF15907  200F              beq.b   loc_FFF15916  ; XREF OUT: 0xFFF15916:loc_FFF15916
  FFF15909  61A4              cmp     #0Ah, r4
  FFF1590B  3AAC00            beq.w   loc_FFF159B7  ; XREF OUT: 0xFFF159B7:loc_FFF159B7
  FFF1590E  61B4              cmp     #0Bh, r4
  FFF15910  3AE901            beq.w   loc_FFF15AF9  ; XREF OUT: 0xFFF15AF9:loc_FFF15AF9
  FFF15913  380D02            bra.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15916:
  ; XREF IN: 0xFFF15907(Code_Near_Jump)
  FFF15916  5995A1            movu.b  0A1h[r9], r5
  FFF15919  6125              cmp     #2, r5
  FFF1591B  201D              beq.b   loc_FFF15938  ; XREF OUT: 0xFFF15938:loc_FFF15938
  FFF1591D  6135              cmp     #3, r5
  FFF1591F  2019              beq.b   loc_FFF15938  ; XREF OUT: 0xFFF15938:loc_FFF15938
  FFF15921  6155              cmp     #5, r5
  FFF15923  2015              beq.b   loc_FFF15938  ; XREF OUT: 0xFFF15938:loc_FFF15938
  FFF15925  6165              cmp     #6, r5
  FFF15927  2011              beq.b   loc_FFF15938  ; XREF OUT: 0xFFF15938:loc_FFF15938
  FFF15929  6195              cmp     #9, r5
  FFF1592B  201C              beq.b   loc_FFF15947  ; XREF OUT: 0xFFF15947:loc_FFF15947
  FFF1592D  61B5              cmp     #0Bh, r5
  FFF1592F  2018              beq.b   loc_FFF15947  ; XREF OUT: 0xFFF15947:loc_FFF15947
  FFF15931  61D5              cmp     #0Dh, r5
  FFF15933  2014              beq.b   loc_FFF15947  ; XREF OUT: 0xFFF15947:loc_FFF15947
  FFF15935  38EB01            bra.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15938:
  ; XREF IN: 0xFFF1591B(Code_Near_Jump), 0xFFF1591F(Code_Near_Jump), 0xFFF15923(Code_Near_Jump), 0xFFF15927(Code_Near_Jump)
  FFF15938  599396            movu.b  96h[r9], r3
  FFF1593B  6103              cmp     #0, r3
  FFF1593D  210F              bne.b   loc_FFF1594C  ; XREF OUT: 0xFFF1594C:loc_FFF1594C
  FFF1593F  6125              cmp     #2, r5
  FFF15941  202F              beq.b   loc_FFF15970  ; XREF OUT: 0xFFF15970:loc_FFF15970
  FFF15943  6135              cmp     #3, r5
  FFF15945  202B              beq.b   loc_FFF15970  ; XREF OUT: 0xFFF15970:loc_FFF15970
loc_FFF15947:
  ; XREF IN: 0xFFF1592B(Code_Near_Jump), 0xFFF1592F(Code_Near_Jump), 0xFFF15933(Code_Near_Jump)
  FFF15947  6626              mov.l   #2, r6
  FFF15949  38D201            bra.w   loc_FFF15B1B  ; XREF OUT: 0xFFF15B1B:loc_FFF15B1B
loc_FFF1594C:
  ; XREF IN: 0xFFF1593D(Code_Near_Jump)
  FFF1594C  6125              cmp     #2, r5
  FFF1594E  15                beq.s   loc_FFF15953  ; XREF OUT: 0xFFF15953:loc_FFF15953
  FFF1594F  6135              cmp     #3, r5
  FFF15951  210F              bne.b   loc_FFF15960  ; XREF OUT: 0xFFF15960:loc_FFF15960
loc_FFF15953:
  ; XREF IN: 0xFFF1594E(Code_Near_Jump)
  FFF15953  5994A4            movu.b  0A4h[r9], r4
  FFF15956  61B4              cmp     #0Bh, r4
  FFF15958  18                bne.s   loc_FFF15960  ; XREF OUT: 0xFFF15960:loc_FFF15960
  FFF15959  F994A30B          mov.b   #0Bh, 0A3h[r9]
  FFF1595D  38B101            bra.w   loc_FFF15B0E  ; XREF OUT: 0xFFF15B0E:loc_FFF15B0E
loc_FFF15960:
  ; XREF IN: 0xFFF15951(Code_Near_Jump), 0xFFF15958(Code_Near_Jump)
  FFF15960  6125              cmp     #2, r5
  FFF15962  15                beq.s   loc_FFF15967  ; XREF OUT: 0xFFF15967:loc_FFF15967
  FFF15963  6135              cmp     #3, r5
  FFF15965  2113              bne.b   loc_FFF15978  ; XREF OUT: 0xFFF15978:loc_FFF15978
loc_FFF15967:
  ; XREF IN: 0xFFF15962(Code_Near_Jump)
  FFF15967  5994A4            movu.b  0A4h[r9], r4
  FFF1596A  6104              cmp     #0, r4
  FFF1596C  210C              bne.b   loc_FFF15978  ; XREF OUT: 0xFFF15978:loc_FFF15978
  FFF1596E  6618              mov.l   #1, r8
loc_FFF15970:
  ; XREF IN: 0xFFF15941(Code_Near_Jump), 0xFFF15945(Code_Near_Jump)
  FFF15970  66B4              mov.l   #0Bh, r4
  FFF15972  C794A3            mov.b   r4, 0A3h[r9]
  FFF15975  38A601            bra.w   loc_FFF15B1B  ; XREF OUT: 0xFFF15B1B:loc_FFF15B1B
loc_FFF15978:
  ; XREF IN: 0xFFF15965(Code_Near_Jump), 0xFFF1596C(Code_Near_Jump)
  FFF15978  6155              cmp     #5, r5
  FFF1597A  15                beq.s   loc_FFF1597F  ; XREF OUT: 0xFFF1597F:loc_FFF1597F
  FFF1597B  6165              cmp     #6, r5
  FFF1597D  2113              bne.b   loc_FFF15990  ; XREF OUT: 0xFFF15990:loc_FFF15990
loc_FFF1597F:
  ; XREF IN: 0xFFF1597A(Code_Near_Jump)
  FFF1597F  5995A4            movu.b  0A4h[r9], r5
  FFF15982  6105              cmp     #0, r5
  FFF15984  210C              bne.b   loc_FFF15990  ; XREF OUT: 0xFFF15990:loc_FFF15990
  FFF15986  66B4              mov.l   #0Bh, r4
  FFF15988  C794A3            mov.b   r4, 0A3h[r9]
  FFF1598B  6626              mov.l   #2, r6
  FFF1598D  389301            bra.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15990:
  ; XREF IN: 0xFFF1597D(Code_Near_Jump), 0xFFF15984(Code_Near_Jump)
  FFF15990  599598            movu.b  98h[r9], r5
  FFF15993  C599A4A3          mov.b   0A4h[r9], 0A3h[r9]
  FFF15997  6105              cmp     #0, r5
  FFF15999  210F              bne.b   loc_FFF159A8  ; XREF OUT: 0xFFF159A8:loc_FFF159A8
  FFF1599B  39680A            bsr.w   sub_FFF16403  ; XREF OUT: 0xFFF16403:sub_FFF16403
  FFF1599E  6101              cmp     #0, r1
  FFF159A0  2112              bne.b   loc_FFF159B2  ; XREF OUT: 0xFFF159B2:loc_FFF159B2
  FFF159A2  F9949801          mov.b   #1, 98h[r9]
  FFF159A6  2E0C              bra.b   loc_FFF159B2  ; XREF OUT: 0xFFF159B2:loc_FFF159B2
loc_FFF159A8:
  ; XREF IN: 0xFFF15999(Code_Near_Jump)
  FFF159A8  39D50A            bsr.w   sub_FFF1647D  ; XREF OUT: 0xFFF1647D:sub_FFF1647D
  FFF159AB  6101              cmp     #0, r1
  FFF159AD  1D                bne.s   loc_FFF159B2  ; XREF OUT: 0xFFF159B2:loc_FFF159B2
  FFF159AE  F9949800          mov.b   #0, 98h[r9]
loc_FFF159B2:
  ; XREF IN: 0xFFF159A0(Code_Near_Jump), 0xFFF159A6(Code_Near_Jump), 0xFFF159AD(Code_Near_Jump)
  FFF159B2  6617              mov.l   #1, r7
  FFF159B4  38D200            bra.w   loc_FFF15A86  ; XREF OUT: 0xFFF15A86:loc_FFF15A86
loc_FFF159B7:
  ; XREF IN: 0xFFF1590B(Code_Near_Jump)
  FFF159B7  5995A1            movu.b  0A1h[r9], r5
  FFF159BA  6125              cmp     #2, r5
  FFF159BC  3A1D01            beq.w   loc_FFF15AD9  ; XREF OUT: 0xFFF15AD9:loc_FFF15AD9
  FFF159BF  6135              cmp     #3, r5
  FFF159C1  3A1801            beq.w   loc_FFF15AD9  ; XREF OUT: 0xFFF15AD9:loc_FFF15AD9
  FFF159C4  6155              cmp     #5, r5
  FFF159C6  3A0A01            beq.w   loc_FFF15AD0  ; XREF OUT: 0xFFF15AD0:loc_FFF15AD0
  FFF159C9  6165              cmp     #6, r5
  FFF159CB  3A0501            beq.w   loc_FFF15AD0  ; XREF OUT: 0xFFF15AD0:loc_FFF15AD0
  FFF159CE  6145              cmp     #4, r5
  FFF159D0  2119              bne.b   loc_FFF159E9  ; XREF OUT: 0xFFF159E9:loc_FFF159E9
  FFF159D2  5993A2            movu.b  0A2h[r9], r3
  FFF159D5  C795A8            mov.b   r5, 0A8h[r9]
  FFF159D8  6133              cmp     #3, r3
  FFF159DA  18                bne.s   loc_FFF159E2  ; XREF OUT: 0xFFF159E2:loc_FFF159E2
  FFF159DB  C795A2            mov.b   r5, 0A2h[r9]
  FFF159DE  6635              mov.l   #3, r5
  FFF159E0  2E21              bra.b   loc_FFF15A01  ; XREF OUT: 0xFFF15A01:loc_FFF15A01
loc_FFF159E2:
  ; XREF IN: 0xFFF159DA(Code_Near_Jump)
  FFF159E2  C795A2            mov.b   r5, 0A2h[r9]
  FFF159E5  6625              mov.l   #2, r5
  FFF159E7  2E1A              bra.b   loc_FFF15A01  ; XREF OUT: 0xFFF15A01:loc_FFF15A01
loc_FFF159E9:
  ; XREF IN: 0xFFF159D0(Code_Near_Jump)
  FFF159E9  6175              cmp     #7, r5
  FFF159EB  211F              bne.b   loc_FFF15A0A  ; XREF OUT: 0xFFF15A0A:loc_FFF15A0A
  FFF159ED  5993A2            movu.b  0A2h[r9], r3
  FFF159F0  C795A8            mov.b   r5, 0A8h[r9]
  FFF159F3  6163              cmp     #6, r3
  FFF159F5  1F                bne.s   loc_FFF159FC  ; XREF OUT: 0xFFF159FC:loc_FFF159FC
  FFF159F6  C795A2            mov.b   r5, 0A2h[r9]
  FFF159F9  6665              mov.l   #6, r5
  FFF159FB  0E                bra.s   loc_FFF15A01  ; XREF OUT: 0xFFF15A01:loc_FFF15A01
loc_FFF159FC:
  ; XREF IN: 0xFFF159F5(Code_Near_Jump)
  FFF159FC  C795A2            mov.b   r5, 0A2h[r9]
  FFF159FF  6655              mov.l   #5, r5
loc_FFF15A01:
  ; XREF IN: 0xFFF159E0(Code_Near_Jump), 0xFFF159E7(Code_Near_Jump), 0xFFF159FB(Code_Near_Jump)
  FFF15A01  C795A1            mov.b   r5, 0A1h[r9]
  FFF15A04  C795A7            mov.b   r5, 0A7h[r9]
  FFF15A07  38EE00            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A0A:
  ; XREF IN: 0xFFF159EB(Code_Near_Jump)
  FFF15A0A  6195              cmp     #9, r5
  FFF15A0C  210C              bne.b   loc_FFF15A18  ; XREF OUT: 0xFFF15A18:loc_FFF15A18
  FFF15A0E  C795A2            mov.b   r5, 0A2h[r9]
  FFF15A11  F994A10A          mov.b   #0Ah, 0A1h[r9]
  FFF15A15  38E000            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A18:
  ; XREF IN: 0xFFF15A0C(Code_Near_Jump)
  FFF15A18  61A5              cmp     #0Ah, r5
  FFF15A1A  210C              bne.b   loc_FFF15A26  ; XREF OUT: 0xFFF15A26:loc_FFF15A26
  FFF15A1C  C795A2            mov.b   r5, 0A2h[r9]
  FFF15A1F  F994A109          mov.b   #9, 0A1h[r9]
  FFF15A23  38D200            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A26:
  ; XREF IN: 0xFFF15A1A(Code_Near_Jump)
  FFF15A26  61B5              cmp     #0Bh, r5
  FFF15A28  210C              bne.b   loc_FFF15A34  ; XREF OUT: 0xFFF15A34:loc_FFF15A34
  FFF15A2A  C795A2            mov.b   r5, 0A2h[r9]
  FFF15A2D  F994A10C          mov.b   #0Ch, 0A1h[r9]
  FFF15A31  38C400            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A34:
  ; XREF IN: 0xFFF15A28(Code_Near_Jump)
  FFF15A34  61C5              cmp     #0Ch, r5
  FFF15A36  210C              bne.b   loc_FFF15A42  ; XREF OUT: 0xFFF15A42:loc_FFF15A42
  FFF15A38  C795A2            mov.b   r5, 0A2h[r9]
  FFF15A3B  F994A10B          mov.b   #0Bh, 0A1h[r9]
  FFF15A3F  38B600            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A42:
  ; XREF IN: 0xFFF15A36(Code_Near_Jump)
  FFF15A42  61D5              cmp     #0Dh, r5
  FFF15A44  210C              bne.b   loc_FFF15A50  ; XREF OUT: 0xFFF15A50:loc_FFF15A50
  FFF15A46  C795A2            mov.b   r5, 0A2h[r9]
  FFF15A49  F994A10E          mov.b   #0Eh, 0A1h[r9]
  FFF15A4D  38A800            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A50:
  ; XREF IN: 0xFFF15A44(Code_Near_Jump)
  FFF15A50  61E5              cmp     #0Eh, r5
  FFF15A52  210C              bne.b   loc_FFF15A5E  ; XREF OUT: 0xFFF15A5E:loc_FFF15A5E
  FFF15A54  C795A2            mov.b   r5, 0A2h[r9]
  FFF15A57  F994A10D          mov.b   #0Dh, 0A1h[r9]
  FFF15A5B  389A00            bra.w   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
loc_FFF15A5E:
  ; XREF IN: 0xFFF15A52(Code_Near_Jump)
  FFF15A5E  6105              cmp     #0, r5
  FFF15A60  203C              beq.b   loc_FFF15A9C  ; XREF OUT: 0xFFF15A9C:loc_FFF15A9C
  FFF15A62  6115              cmp     #1, r5
  FFF15A64  2038              beq.b   loc_FFF15A9C  ; XREF OUT: 0xFFF15A9C:loc_FFF15A9C
  FFF15A66  6185              cmp     #8, r5
  FFF15A68  3BB800            bne.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
  FFF15A6B  599596            movu.b  96h[r9], r5
  FFF15A6E  6105              cmp     #0, r5
  FFF15A70  2025              beq.b   loc_FFF15A95  ; XREF OUT: 0xFFF15A95:loc_FFF15A95
  FFF15A72  5995A5            movu.b  0A5h[r9], r5
  FFF15A75  6105              cmp     #0, r5
  FFF15A77  3BA900            bne.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
  FFF15A7A  C599A4A3          mov.b   0A4h[r9], 0A3h[r9]
  FFF15A7E  397B08            bsr.w   sub_FFF162F9  ; XREF OUT: 0xFFF162F9:sub_FFF162F9
  FFF15A81  6121              cmp     #2, r1
  FFF15A83  1B                bne.s   loc_FFF15A86  ; XREF OUT: 0xFFF15A86:loc_FFF15A86
  FFF15A84  6627              mov.l   #2, r7
loc_FFF15A86:
  ; XREF IN: 0xFFF159B4(Code_Near_Jump), 0xFFF15A83(Code_Near_Jump)
  FFF15A86  6601              mov.l   #0, r1
  FFF15A88  39FFEA            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15A8B  6606              mov.l   #0, r6
  FFF15A8D  EF68              mov.l   r6, r8
  FFF15A8F  5994A3            movu.b  0A3h[r9], r4
  FFF15A92  388E00            bra.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15A95:
  ; XREF IN: 0xFFF15A70(Code_Near_Jump)
  FFF15A95  F994A501          mov.b   #1, 0A5h[r9]
  FFF15A99  388700            bra.w   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15A9C:
  ; XREF IN: 0xFFF15A60(Code_Near_Jump), 0xFFF15A64(Code_Near_Jump)
  FFF15A9C  599296            movu.b  96h[r9], r2
  FFF15A9F  5993A4            movu.b  0A4h[r9], r3
  FFF15AA2  6102              cmp     #0, r2
  FFF15AA4  207A              beq.b   loc_FFF15B1E  ; XREF OUT: 0xFFF15B1E:loc_FFF15B1E
  FFF15AA6  6143              cmp     #4, r3
  FFF15AA8  2024              beq.b   loc_FFF15ACC  ; XREF OUT: 0xFFF15ACC:loc_FFF15ACC
  FFF15AAA  6163              cmp     #6, r3
  FFF15AAC  2020              beq.b   loc_FFF15ACC  ; XREF OUT: 0xFFF15ACC:loc_FFF15ACC
  FFF15AAE  6183              cmp     #8, r3
  FFF15AB0  201C              beq.b   loc_FFF15ACC  ; XREF OUT: 0xFFF15ACC:loc_FFF15ACC
  FFF15AB2  61B3              cmp     #0Bh, r3
  FFF15AB4  2018              beq.b   loc_FFF15ACC  ; XREF OUT: 0xFFF15ACC:loc_FFF15ACC
  FFF15AB6  C793A3            mov.b   r3, 0A3h[r9]
  FFF15AB9  398207            bsr.w   sub_FFF1623B  ; XREF OUT: 0xFFF1623B:sub_FFF1623B
  FFF15ABC  6627              mov.l   #2, r7
  FFF15ABE  6101              cmp     #0, r1
  FFF15AC0  1B                bne.s   loc_FFF15AC3  ; XREF OUT: 0xFFF15AC3:loc_FFF15AC3
  FFF15AC1  6617              mov.l   #1, r7
loc_FFF15AC3:
  ; XREF IN: 0xFFF15AC0(Code_Near_Jump)
  FFF15AC3  6601              mov.l   #0, r1
  FFF15AC5  39C2EA            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15AC8  6608              mov.l   #0, r8
  FFF15ACA  2E28              bra.b   loc_FFF15AF2  ; XREF OUT: 0xFFF15AF2:loc_FFF15AF2
loc_FFF15ACC:
  ; XREF IN: 0xFFF15AA8(Code_Near_Jump), 0xFFF15AAC(Code_Near_Jump), 0xFFF15AB0(Code_Near_Jump), 0xFFF15AB4(Code_Near_Jump)
  FFF15ACC  6618              mov.l   #1, r8
  FFF15ACE  2E50              bra.b   loc_FFF15B1E  ; XREF OUT: 0xFFF15B1E:loc_FFF15B1E
loc_FFF15AD0:
  ; XREF IN: 0xFFF159C6(Code_Near_Jump), 0xFFF159CB(Code_Near_Jump)
  FFF15AD0  C795A8            mov.b   r5, 0A8h[r9]
  FFF15AD3  C795A2            mov.b   r5, 0A2h[r9]
  FFF15AD6  6675              mov.l   #7, r5
  FFF15AD8  09                bra.s   loc_FFF15AE1  ; XREF OUT: 0xFFF15AE1:loc_FFF15AE1
loc_FFF15AD9:
  ; XREF IN: 0xFFF159BC(Code_Near_Jump), 0xFFF159C1(Code_Near_Jump)
  FFF15AD9  C795A8            mov.b   r5, 0A8h[r9]
  FFF15ADC  C795A2            mov.b   r5, 0A2h[r9]
  FFF15ADF  6645              mov.l   #4, r5
loc_FFF15AE1:
  ; XREF IN: 0xFFF15AD8(Code_Near_Jump)
  FFF15AE1  C795A1            mov.b   r5, 0A1h[r9]
  FFF15AE4  C795A7            mov.b   r5, 0A7h[r9]
  FFF15AE7  599596            movu.b  96h[r9], r5
  FFF15AEA  6105              cmp     #0, r5
  FFF15AEC  11                beq.s   loc_FFF15AF5  ; XREF OUT: 0xFFF15AF5:loc_FFF15AF5
  FFF15AED  6601              mov.l   #0, r1
  FFF15AEF  396902            bsr.w   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
loc_FFF15AF2:
  ; XREF IN: 0xFFF15ACA(Code_Near_Jump)
  FFF15AF2  5994A3            movu.b  0A3h[r9], r4
loc_FFF15AF5:
  ; XREF IN: 0xFFF15A07(Code_Near_Jump), 0xFFF15A15(Code_Near_Jump), 0xFFF15A23(Code_Near_Jump), 0xFFF15A31(Code_Near_Jump), 0xFFF15A3F(Code_Near_Jump), 0xFFF15A4D(Code_Near_Jump), 0xFFF15A5B(Code_Near_Jump), 0xFFF15AEC(Code_Near_Jump)
  FFF15AF5  6606              mov.l   #0, r6
  FFF15AF7  2E29              bra.b   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15AF9:
  ; XREF IN: 0xFFF15910(Code_Near_Jump)
  FFF15AF9  5995A1            movu.b  0A1h[r9], r5
  FFF15AFC  5993A4            movu.b  0A4h[r9], r3
  FFF15AFF  6145              cmp     #4, r5
  FFF15B01  2A1D              bgt.b   loc_FFF15B1E  ; XREF OUT: 0xFFF15B1E:loc_FFF15B1E
  FFF15B03  599596            movu.b  96h[r9], r5
  FFF15B06  6105              cmp     #0, r5
  FFF15B08  2018              beq.b   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
  FFF15B0A  4743              cmp     r4, r3
  FFF15B0C  2114              bne.b   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15B0E:
  ; XREF IN: 0xFFF1595D(Code_Near_Jump)
  FFF15B0E  399F05            bsr.w   sub_FFF160AD  ; XREF OUT: 0xFFF160AD:sub_FFF160AD
  FFF15B11  6611              mov.l   #1, r1
  FFF15B13  3974EA            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15B16  5994A3            movu.b  0A3h[r9], r4
  FFF15B19  6606              mov.l   #0, r6
loc_FFF15B1B:
  ; XREF IN: 0xFFF15949(Code_Near_Jump), 0xFFF15975(Code_Near_Jump)
  FFF15B1B  6617              mov.l   #1, r7
  FFF15B1D  0B                bra.s   loc_FFF15B20  ; XREF OUT: 0xFFF15B20:loc_FFF15B20
loc_FFF15B1E:
  ; XREF IN: 0xFFF15AA4(Code_Near_Jump), 0xFFF15ACE(Code_Near_Jump), 0xFFF15B01(Code_Near_Jump)
  FFF15B1E  6626              mov.l   #2, r6
loc_FFF15B20:
  ; XREF IN: 0xFFF15913(Code_Near_Jump), 0xFFF15935(Code_Near_Jump), 0xFFF1598D(Code_Near_Jump), 0xFFF15A68(Code_Near_Jump), 0xFFF15A77(Code_Near_Jump), 0xFFF15A92(Code_Near_Jump), 0xFFF15A99(Code_Near_Jump), 0xFFF15AF7(Code_Near_Jump), ... (+3)
  FFF15B20  4594A4            cmp     0A4h[r9], r4
  FFF15B23  201A              beq.b   loc_FFF15B3D  ; XREF OUT: 0xFFF15B3D:loc_FFF15B3D
  FFF15B25  599596            movu.b  96h[r9], r5
  FFF15B28  6105              cmp     #0, r5
  FFF15B2A  2013              beq.b   loc_FFF15B3D  ; XREF OUT: 0xFFF15B3D:loc_FFF15B3D
  FFF15B2C  6108              cmp     #0, r8
  FFF15B2E  200F              beq.b   loc_FFF15B3D  ; XREF OUT: 0xFFF15B3D:loc_FFF15B3D
  FFF15B30  6601              mov.l   #0, r1
  FFF15B32  392602            bsr.w   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
  FFF15B35  6605              mov.l   #0, r5
  FFF15B37  C795A5            mov.b   r5, 0A5h[r9]
  FFF15B3A  C79598            mov.b   r5, 98h[r9]
loc_FFF15B3D:
  ; XREF IN: 0xFFF15B23(Code_Near_Jump), 0xFFF15B2A(Code_Near_Jump), 0xFFF15B2E(Code_Near_Jump)
  FFF15B3D  5995A1            movu.b  0A1h[r9], r5
  FFF15B40  6106              cmp     #0, r6
  FFF15B42  2034              beq.b   loc_FFF15B76  ; XREF OUT: 0xFFF15B76:loc_FFF15B76
  FFF15B44  6185              cmp     #8, r5
  FFF15B46  211A              bne.b   loc_FFF15B60  ; XREF OUT: 0xFFF15B60:loc_FFF15B60
  FFF15B48  599596            movu.b  96h[r9], r5
  FFF15B4B  6105              cmp     #0, r5
  FFF15B4D  2013              beq.b   loc_FFF15B60  ; XREF OUT: 0xFFF15B60:loc_FFF15B60
  FFF15B4F  5995A5            movu.b  0A5h[r9], r5
  FFF15B52  6105              cmp     #0, r5
  FFF15B54  210C              bne.b   loc_FFF15B60  ; XREF OUT: 0xFFF15B60:loc_FFF15B60
  FFF15B56  599598            movu.b  98h[r9], r5
  FFF15B59  6115              cmp     #1, r5
  FFF15B5B  1D                bne.s   loc_FFF15B60  ; XREF OUT: 0xFFF15B60:loc_FFF15B60
  FFF15B5C  F9949800          mov.b   #0, 98h[r9]
loc_FFF15B60:
  ; XREF IN: 0xFFF15B46(Code_Near_Jump), 0xFFF15B4D(Code_Near_Jump), 0xFFF15B54(Code_Near_Jump), 0xFFF15B5B(Code_Near_Jump)
  FFF15B60  390501            bsr.w   sub_FFF15C65  ; XREF OUT: 0xFFF15C65:sub_FFF15C65
  FFF15B63  EF17              mov.l   r1, r7
  FFF15B65  6121              cmp     #2, r1
  FFF15B67  2014              beq.b   loc_FFF15B7B  ; XREF OUT: 0xFFF15B7B:loc_FFF15B7B
  FFF15B69  5995A3            movu.b  0A3h[r9], r5
  FFF15B6C  61B5              cmp     #0Bh, r5
  FFF15B6E  210D              bne.b   loc_FFF15B7B  ; XREF OUT: 0xFFF15B7B:loc_FFF15B7B
  FFF15B70  6611              mov.l   #1, r1
  FFF15B72  3915EA            bsr.w   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF15B75  0E                bra.s   loc_FFF15B7B  ; XREF OUT: 0xFFF15B7B:loc_FFF15B7B
loc_FFF15B76:
  ; XREF IN: 0xFFF15B42(Code_Near_Jump)
  FFF15B76  6137              cmp     #3, r7
  FFF15B78  1B                bne.s   loc_FFF15B7B  ; XREF OUT: 0xFFF15B7B:loc_FFF15B7B
  FFF15B79  6617              mov.l   #1, r7
loc_FFF15B7B:
  ; XREF IN: 0xFFF15B67(Code_Near_Jump), 0xFFF15B6E(Code_Near_Jump), 0xFFF15B75(Code_Near_Jump), 0xFFF15B78(Code_Near_Jump)
  FFF15B7B  5994A1            movu.b  0A1h[r9], r4
  FFF15B7E  6144              cmp     #4, r4
  FFF15B80  200E              beq.b   loc_FFF15B8E  ; XREF OUT: 0xFFF15B8E:loc_FFF15B8E
  FFF15B82  6174              cmp     #7, r4
  FFF15B84  12                beq.s   loc_FFF15B8E  ; XREF OUT: 0xFFF15B8E:loc_FFF15B8E
  FFF15B85  61A4              cmp     #0Ah, r4
  FFF15B87  17                beq.s   loc_FFF15B8E  ; XREF OUT: 0xFFF15B8E:loc_FFF15B8E
  FFF15B88  61C4              cmp     #0Ch, r4
  FFF15B8A  14                beq.s   loc_FFF15B8E  ; XREF OUT: 0xFFF15B8E:loc_FFF15B8E
  FFF15B8B  61E4              cmp     #0Eh, r4
  FFF15B8D  1A                bne.s   loc_FFF15B97  ; XREF OUT: 0xFFF15B97:loc_FFF15B97
loc_FFF15B8E:
  ; XREF IN: 0xFFF15B80(Code_Near_Jump), 0xFFF15B84(Code_Near_Jump), 0xFFF15B87(Code_Near_Jump), 0xFFF15B8A(Code_Near_Jump)
  FFF15B8E  5995A3            movu.b  0A3h[r9], r5
  FFF15B91  6195              cmp     #9, r5
  FFF15B93  2A04              bgt.b   loc_FFF15B97  ; XREF OUT: 0xFFF15B97:loc_FFF15B97
  FFF15B95  6626              mov.l   #2, r6
loc_FFF15B97:
  ; XREF IN: 0xFFF15B8D(Code_Near_Jump), 0xFFF15B93(Code_Near_Jump)
  FFF15B97  6194              cmp     #9, r4
  FFF15B99  19                bne.s   loc_FFF15BA2  ; XREF OUT: 0xFFF15BA2:loc_FFF15BA2
  FFF15B9A  5995A3            movu.b  0A3h[r9], r5
  FFF15B9D  6105              cmp     #0, r5
  FFF15B9F  1B                bne.s   loc_FFF15BA2  ; XREF OUT: 0xFFF15BA2:loc_FFF15BA2
  FFF15BA0  6626              mov.l   #2, r6
loc_FFF15BA2:
  ; XREF IN: 0xFFF15B99(Code_Near_Jump), 0xFFF15B9F(Code_Near_Jump)
  FFF15BA2  61F4              cmp     #0Fh, r4
  FFF15BA4  14                beq.s   loc_FFF15BA8  ; XREF OUT: 0xFFF15BA8:loc_FFF15BA8
  FFF15BA5  6126              cmp     #2, r6
  FFF15BA7  19                bne.s   loc_FFF15BB0  ; XREF OUT: 0xFFF15BB0:loc_FFF15BB0
loc_FFF15BA8:
  ; XREF IN: 0xFFF15BA4(Code_Near_Jump)
  FFF15BA8  6107              cmp     #0, r7
  FFF15BAA  1E                bne.s   loc_FFF15BB0  ; XREF OUT: 0xFFF15BB0:loc_FFF15BB0
  FFF15BAB  6601              mov.l   #0, r1
  FFF15BAD  39AB01            bsr.w   sub_FFF15D58  ; XREF OUT: 0xFFF15D58:sub_FFF15D58
loc_FFF15BB0:
  ; XREF IN: 0xFFF15BA7(Code_Near_Jump), 0xFFF15BAA(Code_Near_Jump)
  FFF15BB0  C599A3A4          mov.b   0A3h[r9], 0A4h[r9]
  FFF15BB4  EF71              mov.l   r7, r1
  FFF15BB6  3F6904            rtsd    #10h, r6-r9
