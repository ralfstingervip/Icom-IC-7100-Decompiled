; ============================================================================
; Function: sub_FFF68976
; Address:  0xFFF68976 - 0xFFF68B7F (size=521 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E0A (sub_FFF64DFE) [Code_Near_Call]
; Callees (10):
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF6593C (sub_FFF6593C) [Code_Near_Call]
;   -> 0xFFF0E697 (sub_FFF0E697) [Code_Near_Call]
;   -> 0xFFF36DD6 (sub_FFF36DD6) [Code_Near_Call]
;   -> 0xFFF1860C (sub_FFF1860C) [Code_Near_Call]
;   -> 0xFFF68BD7 (sub_FFF68BD7) [Code_Near_Call]
;   -> 0xFFF68C74 (sub_FFF68C74) [Code_Near_Call]
;   -> 0xFFF68949 (sub_FFF68949) [Code_Near_Call]
;   -> 0xFFF34F69 (sub_FFF34F69) [Code_Near_Call]
;   -> 0xFFF6881E (sub_FFF6881E) [Code_Near_Call]
; ============================================================================

sub_FFF68976:
  ; XREF IN: 0xFFF64E0A(Code_Near_Call)
  FFF68976  7EA6              push.l  r6
  FFF68978  FB62481C0100      mov.l   #byte_11C48, r6  ; XREF OUT: 0x00011C48:byte_11C48
  FFF6897E  5865              movu.b  [r6], r5
  FFF68980  6105              cmp     #0, r5
  FFF68982  205A              beq.b   loc_FFF689DC  ; XREF OUT: 0xFFF689DC:loc_FFF689DC
  FFF68984  FB42241A0100      mov.l   #byte_11A24, r4  ; XREF OUT: 0x00011A24:byte_11A24
  FFF6898A  5845              movu.b  [r4], r5
  FFF6898C  6145              cmp     #4, r5
  FFF6898E  200E              beq.b   loc_FFF6899C  ; XREF OUT: 0xFFF6899C:loc_FFF6899C
  FFF68990  6135              cmp     #3, r5
  FFF68992  12                beq.s   loc_FFF6899C  ; XREF OUT: 0xFFF6899C:loc_FFF6899C
  FFF68993  3963FF            bsr.w   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF68996  6601              mov.l   #0, r1
  FFF68998  05A4CFFF          bsr.a   sub_FFF6593C  ; XREF OUT: 0xFFF6593C:sub_FFF6593C
loc_FFF6899C:
  ; XREF IN: 0xFFF6898E(Code_Near_Jump), 0xFFF68992(Code_Near_Jump)
  FFF6899C  05FB5CFA          bsr.a   sub_FFF0E697  ; XREF OUT: 0xFFF0E697:sub_FFF0E697
  FFF689A0  6111              cmp     #1, r1
  FFF689A2  2037              beq.b   loc_FFF689D9  ; XREF OUT: 0xFFF689D9:loc_FFF689D9
  FFF689A4  FB324F1C0100      mov.l   #byte_11C4F, r3  ; XREF OUT: 0x00011C4F:byte_11C4F
  FFF689AA  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF689B0  B03A              movu.b  1[r3], r2
  FFF689B2  B3DC              movu.b  0Fh[r5], r4
  FFF689B4  64F2              and     #0Fh, r2
  FFF689B6  64F4              and     #0Fh, r4
  FFF689B8  4742              cmp     r4, r2
  FFF689BA  2111              bne.b   loc_FFF689CB  ; XREF OUT: 0xFFF689CB:loc_FFF689CB
  FFF689BC  F53702            btst    #7, 2[r3].b
  FFF689BF  FCDB42            scgeu.l r4
  FFF689C2  F55710            btst    #7, 10h[r5].b
  FFF689C5  FCDB52            scgeu.l r5
  FFF689C8  4754              cmp     r5, r4
  FFF689CA  10                beq.s   loc_FFF689D2  ; XREF OUT: 0xFFF689D2:loc_FFF689D2
loc_FFF689CB:
  ; XREF IN: 0xFFF689BA(Code_Near_Jump)
  FFF689CB  050BE4FC          bsr.a   sub_FFF36DD6  ; XREF OUT: 0xFFF36DD6:sub_FFF36DD6
  FFF689CF  6101              cmp     #0, r1
  FFF689D1  10                beq.s   loc_FFF689D9  ; XREF OUT: 0xFFF689D9:loc_FFF689D9
loc_FFF689D2:
  ; XREF IN: 0xFFF689CA(Code_Near_Jump)
  FFF689D2  053AFCFA          bsr.a   sub_FFF1860C  ; XREF OUT: 0xFFF1860C:sub_FFF1860C
  FFF689D6  6101              cmp     #0, r1
  FFF689D8  1C                bne.s   loc_FFF689DC  ; XREF OUT: 0xFFF689DC:loc_FFF689DC
loc_FFF689D9:
  ; XREF IN: 0xFFF689A2(Code_Near_Jump), 0xFFF689D1(Code_Near_Jump)
  FFF689D9  391DFF            bsr.w   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
loc_FFF689DC:
  ; XREF IN: 0xFFF68982(Code_Near_Jump), 0xFFF689D8(Code_Near_Jump)
  FFF689DC  39FB01            bsr.w   sub_FFF68BD7  ; XREF OUT: 0xFFF68BD7:sub_FFF68BD7
  FFF689DF  5864              movu.b  [r6], r4
  FFF689E1  6114              cmp     #1, r4
  FFF689E3  2026              beq.b   loc_FFF68A09  ; XREF OUT: 0xFFF68A09:loc_FFF68A09
  FFF689E5  6124              cmp     #2, r4
  FFF689E7  2035              beq.b   loc_FFF68A1C  ; XREF OUT: 0xFFF68A1C:loc_FFF68A1C
  FFF689E9  6134              cmp     #3, r4
  FFF689EB  2047              beq.b   loc_FFF68A32  ; XREF OUT: 0xFFF68A32:loc_FFF68A32
  FFF689ED  6184              cmp     #8, r4
  FFF689EF  3AA800            beq.w   loc_FFF68A97  ; XREF OUT: 0xFFF68A97:loc_FFF68A97
  FFF689F2  6144              cmp     #4, r4
  FFF689F4  3AE600            beq.w   loc_FFF68ADA  ; XREF OUT: 0xFFF68ADA:loc_FFF68ADA
  FFF689F7  6154              cmp     #5, r4
  FFF689F9  3AF200            beq.w   loc_FFF68AEB  ; XREF OUT: 0xFFF68AEB:loc_FFF68AEB
  FFF689FC  6164              cmp     #6, r4
  FFF689FE  3A1001            beq.w   loc_FFF68B0E  ; XREF OUT: 0xFFF68B0E:loc_FFF68B0E
  FFF68A01  6174              cmp     #7, r4
  FFF68A03  3A1B01            beq.w   loc_FFF68B1E  ; XREF OUT: 0xFFF68B1E:loc_FFF68B1E
  FFF68A06  387601            bra.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
loc_FFF68A09:
  ; XREF IN: 0xFFF689E3(Code_Near_Jump)
  FFF68A09  FB22461C0100      mov.l   #byte_11C46, r2  ; XREF OUT: 0x00011C46:byte_11C46
  FFF68A0F  5821              movu.b  [r2], r1
  FFF68A11  396302            bsr.w   sub_FFF68C74  ; XREF OUT: 0xFFF68C74:sub_FFF68C74
  FFF68A14  6101              cmp     #0, r1
  FFF68A16  3ABE00            beq.w   loc_FFF68AD4  ; XREF OUT: 0xFFF68AD4:loc_FFF68AD4
  FFF68A19  385801            bra.w   loc_FFF68B71  ; XREF OUT: 0xFFF68B71:loc_FFF68B71
loc_FFF68A1C:
  ; XREF IN: 0xFFF689E7(Code_Near_Jump)
  FFF68A1C  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68A22  5835              movu.b  [r3], r5
  FFF68A24  6105              cmp     #0, r5
  FFF68A26  3B5601            bne.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
  FFF68A29  3920FF            bsr.w   sub_FFF68949  ; XREF OUT: 0xFFF68949:sub_FFF68949
  FFF68A2C  F86403            mov.b   #3, [r6]
  FFF68A2F  3F6601            rtsd    #4, r6-r6
loc_FFF68A32:
  ; XREF IN: 0xFFF689EB(Code_Near_Jump)
  FFF68A32  FB52B81A0000      mov.l   #byte_1AB8, r5  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68A38  F55718            btst    #7, 18h[r5].b
  FFF68A3B  2017              beq.b   loc_FFF68A52  ; XREF OUT: 0xFFF68A52:loc_FFF68A52
  FFF68A3D  FB22461C0100      mov.l   #byte_11C46, r2  ; XREF OUT: 0x00011C46:byte_11C46
  FFF68A43  5823              movu.b  [r2], r3
  FFF68A45  FB524A1C0100      mov.l   #byte_11C4A, r5  ; XREF OUT: 0x00011C4A:byte_11C4A
  FFF68A4B  6624              mov.l   #2, r4
  FFF68A4D  FE0354            mov.b   r4, [r3, r5]
  FFF68A50  2E1D              bra.b   loc_FFF68A6D  ; XREF OUT: 0xFFF68A6D:loc_FFF68A6D
loc_FFF68A52:
  ; XREF IN: 0xFFF68A3B(Code_Near_Jump)
  FFF68A52  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68A58  B03D              movu.b  1[r3], r5
  FFF68A5A  6105              cmp     #0, r5
  FFF68A5C  2011              beq.b   loc_FFF68A6D  ; XREF OUT: 0xFFF68A6D:loc_FFF68A6D
  FFF68A5E  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF68A64  F457              btst    #7, [r5].b
  FFF68A66  200C              beq.b   loc_FFF68A72  ; XREF OUT: 0xFFF68A72:loc_FFF68A72
  FFF68A68  6644              mov.l   #4, r4
  FFF68A6A  C364              mov.b   r4, [r6]
  FFF68A6C  0E                bra.s   loc_FFF68A72  ; XREF OUT: 0xFFF68A72:loc_FFF68A72
loc_FFF68A6D:
  ; XREF IN: 0xFFF68A50(Code_Near_Jump), 0xFFF68A5C(Code_Near_Jump)
  FFF68A6D  3989FE            bsr.w   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF68A70  5864              movu.b  [r6], r4
loc_FFF68A72:
  ; XREF IN: 0xFFF68A66(Code_Near_Jump), 0xFFF68A6C(Code_Near_Jump)
  FFF68A72  6144              cmp     #4, r4
  FFF68A74  3B0801            bne.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
  FFF68A77  FB42561C0100      mov.l   #byte_11C56, r4  ; XREF OUT: 0x00011C56:byte_11C56
  FFF68A7D  5845              movu.b  [r4], r5
  FFF68A7F  6105              cmp     #0, r5
  FFF68A81  1A                bne.s   loc_FFF68A8B  ; XREF OUT: 0xFFF68A8B:loc_FFF68A8B
  FFF68A82  05E7C4FC          bsr.a   sub_FFF34F69  ; XREF OUT: 0xFFF34F69:sub_FFF34F69
  FFF68A86  6101              cmp     #0, r1
  FFF68A88  3B9000            bne.w   loc_FFF68B18  ; XREF OUT: 0xFFF68B18:loc_FFF68B18
loc_FFF68A8B:
  ; XREF IN: 0xFFF68A81(Code_Near_Jump)
  FFF68A8B  FB42491C0100      mov.l   #byte_11C49, r4  ; XREF OUT: 0x00011C49:byte_11C49
  FFF68A91  F84401            mov.b   #1, [r4]
  FFF68A94  3F6601            rtsd    #4, r6-r6
loc_FFF68A97:
  ; XREF IN: 0xFFF689EF(Code_Near_Jump)
  FFF68A97  FB5212370000      mov.l   #byte_3712, r5  ; XREF OUT: 0x00003712:byte_3712
  FFF68A9D  5C55              movu.w  [r5], r5
  FFF68A9F  76057017          cmp     #1770h, r5
  FFF68AA3  2305              bltu.b  loc_FFF68AA8  ; XREF OUT: 0xFFF68AA8:loc_FFF68AA8
  FFF68AA5  38CC00            bra.w   loc_FFF68B71  ; XREF OUT: 0xFFF68B71:loc_FFF68B71
loc_FFF68AA8:
  ; XREF IN: 0xFFF68AA3(Code_Near_Jump)
  FFF68AA8  05C1C4FC          bsr.a   sub_FFF34F69  ; XREF OUT: 0xFFF34F69:sub_FFF34F69
  FFF68AAC  6101              cmp     #0, r1
  FFF68AAE  200C              beq.b   loc_FFF68ABA  ; XREF OUT: 0xFFF68ABA:loc_FFF68ABA
  FFF68AB0  FB32FC360000      mov.l   #byte_36FC, r3  ; XREF OUT: 0x000036FC:byte_36FC
  FFF68AB6  F839F401          mov.w   #1F4h, [r3]
loc_FFF68ABA:
  ; XREF IN: 0xFFF68AAE(Code_Near_Jump)
  FFF68ABA  FB32FC360000      mov.l   #byte_36FC, r3  ; XREF OUT: 0x000036FC:byte_36FC
  FFF68AC0  5C35              movu.w  [r3], r5
  FFF68AC2  6105              cmp     #0, r5
  FFF68AC4  3BB800            bne.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
  FFF68AC7  FB52FA360000      mov.l   #byte_36FA, r5  ; XREF OUT: 0x000036FA:byte_36FA
  FFF68ACD  5C55              movu.w  [r5], r5
  FFF68ACF  6105              cmp     #0, r5
  FFF68AD1  3BAB00            bne.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
loc_FFF68AD4:
  ; XREF IN: 0xFFF68A16(Code_Near_Jump)
  FFF68AD4  F86402            mov.b   #2, [r6]
  FFF68AD7  3F6601            rtsd    #4, r6-r6
loc_FFF68ADA:
  ; XREF IN: 0xFFF689F4(Code_Near_Jump)
  FFF68ADA  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF68AE0  F457              btst    #7, [r5].b
  FFF68AE2  3A9A00            beq.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
  FFF68AE5  F86405            mov.b   #5, [r6]
  FFF68AE8  3F6601            rtsd    #4, r6-r6
loc_FFF68AEB:
  ; XREF IN: 0xFFF689F9(Code_Near_Jump)
  FFF68AEB  FB32B81A0000      mov.l   #byte_1AB8, r3  ; XREF OUT: 0x00001AB8:byte_1AB8
  FFF68AF1  B03D              movu.b  1[r3], r5
  FFF68AF3  6105              cmp     #0, r5
  FFF68AF5  3B8700            bne.w   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
  FFF68AF8  FB42491C0100      mov.l   #byte_11C49, r4  ; XREF OUT: 0x00011C49:byte_11C49
  FFF68AFE  F84400            mov.b   #0, [r4]
  FFF68B01  391DFD            bsr.w   sub_FFF6881E  ; XREF OUT: 0xFFF6881E:sub_FFF6881E
  FFF68B04  6111              cmp     #1, r1
  FFF68B06  216B              bne.b   loc_FFF68B71  ; XREF OUT: 0xFFF68B71:loc_FFF68B71
  FFF68B08  F86406            mov.b   #6, [r6]
  FFF68B0B  3F6601            rtsd    #4, r6-r6
loc_FFF68B0E:
  ; XREF IN: 0xFFF689FE(Code_Near_Jump)
  FFF68B0E  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF68B14  F457              btst    #7, [r5].b
  FFF68B16  2166              bne.b   loc_FFF68B7C  ; XREF OUT: 0xFFF68B7C:loc_FFF68B7C
loc_FFF68B18:
  ; XREF IN: 0xFFF68A88(Code_Near_Jump)
  FFF68B18  F86407            mov.b   #7, [r6]
  FFF68B1B  3F6601            rtsd    #4, r6-r6
loc_FFF68B1E:
  ; XREF IN: 0xFFF68A03(Code_Near_Jump)
  FFF68B1E  FB42561C0100      mov.l   #byte_11C56, r4  ; XREF OUT: 0x00011C56:byte_11C56
  FFF68B24  F84400            mov.b   #0, [r4]
  FFF68B27  FB42471C0100      mov.l   #byte_11C47, r4  ; XREF OUT: 0x00011C47:byte_11C47
  FFF68B2D  5845              movu.b  [r4], r5
  FFF68B2F  6115              cmp     #1, r5
  FFF68B31  2140              bne.b   loc_FFF68B71  ; XREF OUT: 0xFFF68B71:loc_FFF68B71
  FFF68B33  FB5212370000      mov.l   #byte_3712, r5  ; XREF OUT: 0x00003712:byte_3712
  FFF68B39  5C55              movu.w  [r5], r5
  FFF68B3B  76057017          cmp     #1770h, r5
  FFF68B3F  2232              bgeu.b  loc_FFF68B71  ; XREF OUT: 0xFFF68B71:loc_FFF68B71
  FFF68B41  FB22461C0100      mov.l   #byte_11C46, r2  ; XREF OUT: 0x00011C46:byte_11C46
  FFF68B47  5821              movu.b  [r2], r1
  FFF68B49  392B01            bsr.w   sub_FFF68C74  ; XREF OUT: 0xFFF68C74:sub_FFF68C74
  FFF68B4C  6101              cmp     #0, r1
  FFF68B4E  2123              bne.b   loc_FFF68B71  ; XREF OUT: 0xFFF68B71:loc_FFF68B71
  FFF68B50  FB52B3C20000      mov.l   #byte_C2B3, r5  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF68B56  5A554301          movu.b  143h[r5], r5
  FFF68B5A  F86408            mov.b   #8, [r6]
  FFF68B5D  6215              add     #1, r5
  FFF68B5F  7615E803          mul     #3E8h, r5
  FFF68B63  FD8254            shlr    #2, r5, r4
  FFF68B66  FB52FA360000      mov.l   #byte_36FA, r5  ; XREF OUT: 0x000036FA:byte_36FA
  FFF68B6C  D354              mov.w   r4, [r5]
  FFF68B6E  3F6601            rtsd    #4, r6-r6
loc_FFF68B71:
  ; XREF IN: 0xFFF68A19(Code_Near_Jump), 0xFFF68AA5(Code_Near_Jump), 0xFFF68B06(Code_Near_Jump), 0xFFF68B31(Code_Near_Jump), 0xFFF68B3F(Code_Near_Jump), 0xFFF68B4E(Code_Near_Jump)
  FFF68B71  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68B77  F054              bset    #4, [r5].b
  FFF68B79  F86400            mov.b   #0, [r6]
loc_FFF68B7C:
  ; XREF IN: 0xFFF68A06(Code_Near_Jump), 0xFFF68A26(Code_Near_Jump), 0xFFF68A74(Code_Near_Jump), 0xFFF68AC4(Code_Near_Jump), 0xFFF68AD1(Code_Near_Jump), 0xFFF68AE2(Code_Near_Jump), 0xFFF68AF5(Code_Near_Jump), 0xFFF68B16(Code_Near_Jump)
  FFF68B7C  3F6601            rtsd    #4, r6-r6
