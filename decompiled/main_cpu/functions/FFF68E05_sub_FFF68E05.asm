; ============================================================================
; Function: sub_FFF68E05
; Address:  0xFFF68E05 - 0xFFF68F3A (size=309 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF6A2C7 (sub_FFF6A2BA) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF6BAF9 (sub_FFF6BAF9) [Code_Near_Call]
;   -> 0xFFF5E27D (sub_FFF5E27D) [Code_Near_Call]
;   -> 0xFFF5CFDB (sub_FFF5CFDB) [Code_Near_Call]
;   -> 0xFFF5CFE5 (sub_FFF5CFE5) [Code_Near_Call]
; ============================================================================

sub_FFF68E05:
  ; XREF IN: 0xFFF6A2C7(Code_Near_Call)
  FFF68E05  6E68              pushm   r6-r8
  FFF68E07  6040              sub     #4, sp
  FFF68E09  FB82581C0100      mov.l   #byte_11C58, r8  ; XREF OUT: 0x00011C58:byte_11C58
  FFF68E0F  C381              mov.b   r1, [r8]
  FFF68E11  5B11              movu.b  r1, r1
  FFF68E13  6101              cmp     #0, r1
  FFF68E15  11                beq.s   loc_FFF68E1E  ; XREF OUT: 0xFFF68E1E:loc_FFF68E1E
  FFF68E16  75511D            cmp     #1Dh, r1
  FFF68E19  2036              beq.b   loc_FFF68E4F  ; XREF OUT: 0xFFF68E4F:loc_FFF68E4F
  FFF68E1B  381A01            bra.w   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
loc_FFF68E1E:
  ; XREF IN: 0xFFF68E15(Code_Near_Jump)
  FFF68E1E  FB72241A0100      mov.l   #byte_11A24, r7  ; XREF OUT: 0x00011A24:byte_11A24
  FFF68E24  5875              movu.b  [r7], r5
  FFF68E26  6135              cmp     #3, r5
  FFF68E28  16                beq.s   loc_FFF68E2E  ; XREF OUT: 0xFFF68E2E:loc_FFF68E2E
  FFF68E29  6145              cmp     #4, r5
  FFF68E2B  3B0A01            bne.w   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
loc_FFF68E2E:
  ; XREF IN: 0xFFF68E28(Code_Near_Jump)
  FFF68E2E  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF68E34  5845              movu.b  [r4], r5
  FFF68E36  6105              cmp     #0, r5
  FFF68E38  3BFD00            bne.w   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
  FFF68E3B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68E41  B94D              movu.w  0Ah[r4], r5
  FFF68E43  755576            cmp     #76h, r5 ; 'v'
  FFF68E46  3BEF00            bne.w   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
  FFF68E49  39B02C            bsr.w   sub_FFF6BAF9  ; XREF OUT: 0xFFF6BAF9:sub_FFF6BAF9
  FFF68E4C  38E900            bra.w   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
loc_FFF68E4F:
  ; XREF IN: 0xFFF68E19(Code_Near_Jump)
  FFF68E4F  FB72241A0100      mov.l   #byte_11A24, r7  ; XREF OUT: 0x00011A24:byte_11A24
  FFF68E55  5875              movu.b  [r7], r5
  FFF68E57  6135              cmp     #3, r5
  FFF68E59  15                beq.s   loc_FFF68E5E  ; XREF OUT: 0xFFF68E5E:loc_FFF68E5E
  FFF68E5A  6145              cmp     #4, r5
  FFF68E5C  210E              bne.b   loc_FFF68E6A  ; XREF OUT: 0xFFF68E6A:loc_FFF68E6A
loc_FFF68E5E:
  ; XREF IN: 0xFFF68E59(Code_Near_Jump)
  FFF68E5E  FB42D01A0100      mov.l   #byte_11AD0, r4  ; XREF OUT: 0x00011AD0:byte_11AD0
  FFF68E64  5845              movu.b  [r4], r5
  FFF68E66  6115              cmp     #1, r5
  FFF68E68  210C              bne.b   loc_FFF68E74  ; XREF OUT: 0xFFF68E74:loc_FFF68E74
loc_FFF68E6A:
  ; XREF IN: 0xFFF68E5C(Code_Near_Jump)
  FFF68E6A  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF68E70  F257D402          bset    #7, 2D4h[r5].b
loc_FFF68E74:
  ; XREF IN: 0xFFF68E68(Code_Near_Jump)
  FFF68E74  FB6284220000      mov.l   #byte_2284, r6  ; XREF OUT: 0x00002284:byte_2284
  FFF68E7A  F666D402          btst    #6, 2D4h[r6].b
  FFF68E7E  2051              beq.b   loc_FFF68ECF  ; XREF OUT: 0xFFF68ECF:loc_FFF68ECF
  FFF68E80  EF01              mov.l   sp, r1
  FFF68E82  05FB53FF          bsr.a   sub_FFF5E27D  ; XREF OUT: 0xFFF5E27D:sub_FFF5E27D
  FFF68E86  6101              cmp     #0, r1
  FFF68E88  2127              bne.b   loc_FFF68EAF  ; XREF OUT: 0xFFF68EAF:loc_FFF68EAF
  FFF68E8A  FB4220140000      mov.l   #byte_1420, r4  ; XREF OUT: 0x00001420:byte_1420
  FFF68E90  FB3250250000      mov.l   #byte_2550, r3  ; XREF OUT: 0x00002550:byte_2550
  FFF68E96  E043              mov.l   [r4], [r3]
  FFF68E98  FB4224140000      mov.l   #byte_1424, r4  ; XREF OUT: 0x00001424:byte_1424
  FFF68E9E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68EA4  E44301            mov.l   [r4], 4[r3]
  FFF68EA7  F054              bset    #4, [r5].b
  FFF68EA9  F26ED402          bclr    #6, 2D4h[r6].b
  FFF68EAD  2E1C              bra.b   loc_FFF68EC9  ; XREF OUT: 0xFFF68EC9:loc_FFF68EC9
loc_FFF68EAF:
  ; XREF IN: 0xFFF68E88(Code_Near_Jump)
  FFF68EAF  5875              movu.b  [r7], r5
  FFF68EB1  7501FF            cmp     #-1, r1
  FFF68EB4  2159              bne.b   loc_FFF68F0D  ; XREF OUT: 0xFFF68F0D:loc_FFF68F0D
  FFF68EB6  6135              cmp     #3, r5
  FFF68EB8  14                beq.s   loc_FFF68EBC  ; XREF OUT: 0xFFF68EBC:loc_FFF68EBC
  FFF68EB9  6145              cmp     #4, r5
  FFF68EBB  1A                bne.s   loc_FFF68EC5  ; XREF OUT: 0xFFF68EC5:loc_FFF68EC5
loc_FFF68EBC:
  ; XREF IN: 0xFFF68EB8(Code_Near_Jump)
  FFF68EBC  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF68EC2  3C5A32            mov.b   #32h, 0Ah[r5] ; '2'
loc_FFF68EC5:
  ; XREF IN: 0xFFF68EBB(Code_Near_Jump)
  FFF68EC5  F26ED402          bclr    #6, 2D4h[r6].b
loc_FFF68EC9:
  ; XREF IN: 0xFFF68EAD(Code_Near_Jump)
  FFF68EC9  051241FF          bsr.a   sub_FFF5CFDB  ; XREF OUT: 0xFFF5CFDB:sub_FFF5CFDB
  FFF68ECD  2E40              bra.b   loc_FFF68F0D  ; XREF OUT: 0xFFF68F0D:loc_FFF68F0D
loc_FFF68ECF:
  ; XREF IN: 0xFFF68E7E(Code_Near_Jump)
  FFF68ECF  FB42E6DA0000      mov.l   #byte_DAE6, r4  ; XREF OUT: 0x0000DAE6:byte_DAE6
  FFF68ED5  5845              movu.b  [r4], r5
  FFF68ED7  6105              cmp     #0, r5
  FFF68ED9  2131              bne.b   loc_FFF68F0A  ; XREF OUT: 0xFFF68F0A:loc_FFF68F0A
  FFF68EDB  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF68EE1  B94D              movu.w  0Ah[r4], r5
  FFF68EE3  755576            cmp     #76h, r5 ; 'v'
  FFF68EE6  2124              bne.b   loc_FFF68F0A  ; XREF OUT: 0xFFF68F0A:loc_FFF68F0A
  FFF68EE8  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF68EEE  B2C5              movu.b  0Ah[r4], r5
  FFF68EF0  755532            cmp     #32h, r5 ; '2'
  FFF68EF3  231A              bltu.b  loc_FFF68F0D  ; XREF OUT: 0xFFF68F0D:loc_FFF68F0D
  FFF68EF5  F667D402          btst    #7, 2D4h[r6].b
  FFF68EF9  17                beq.s   loc_FFF68F00  ; XREF OUT: 0xFFF68F00:loc_FFF68F00
  FFF68EFA  F88400            mov.b   #0, [r8]
  FFF68EFD  39FC2B            bsr.w   sub_FFF6BAF9  ; XREF OUT: 0xFFF6BAF9:sub_FFF6BAF9
loc_FFF68F00:
  ; XREF IN: 0xFFF68EF9(Code_Near_Jump)
  FFF68F00  FB4261DA0000      mov.l   #byte_DA61, r4  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF68F06  3C4A00            mov.b   #0, 0Ah[r4]
  FFF68F09  0C                bra.s   loc_FFF68F0D  ; XREF OUT: 0xFFF68F0D:loc_FFF68F0D
loc_FFF68F0A:
  ; XREF IN: 0xFFF68ED9(Code_Near_Jump), 0xFFF68EE6(Code_Near_Jump)
  FFF68F0A  F88400            mov.b   #0, [r8]
loc_FFF68F0D:
  ; XREF IN: 0xFFF68EB4(Code_Near_Jump), 0xFFF68ECD(Code_Near_Jump), 0xFFF68EF3(Code_Near_Jump), 0xFFF68F09(Code_Near_Jump)
  FFF68F0D  5875              movu.b  [r7], r5
  FFF68F0F  6135              cmp     #3, r5
  FFF68F11  2024              beq.b   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
  FFF68F13  6145              cmp     #4, r5
  FFF68F15  2020              beq.b   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
  FFF68F17  05CE40FF          bsr.a   sub_FFF5CFE5  ; XREF OUT: 0xFFF5CFE5:sub_FFF5CFE5
  FFF68F1B  6101              cmp     #0, r1
  FFF68F1D  2118              bne.b   loc_FFF68F35  ; XREF OUT: 0xFFF68F35:loc_FFF68F35
  FFF68F1F  6605              mov.l   #0, r5
  FFF68F21  FB3250250000      mov.l   #byte_2550, r3  ; XREF OUT: 0x00002550:byte_2550
  FFF68F27  E335              mov.l   r5, [r3]
  FFF68F29  A03D              mov.l   r5, 4[r3]
  FFF68F2B  C385              mov.b   r5, [r8]
  FFF68F2D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF68F33  F054              bset    #4, [r5].b
loc_FFF68F35:
  ; XREF IN: 0xFFF68E1B(Code_Near_Jump), 0xFFF68E2B(Code_Near_Jump), 0xFFF68E38(Code_Near_Jump), 0xFFF68E46(Code_Near_Jump), 0xFFF68E4C(Code_Near_Jump), 0xFFF68F11(Code_Near_Jump), 0xFFF68F15(Code_Near_Jump), 0xFFF68F1D(Code_Near_Jump)
  FFF68F35  5881              movu.b  [r8], r1
  FFF68F37  3F6804            rtsd    #10h, r6-r8
