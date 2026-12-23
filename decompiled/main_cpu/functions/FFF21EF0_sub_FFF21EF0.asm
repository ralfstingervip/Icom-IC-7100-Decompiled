; ============================================================================
; Function: sub_FFF21EF0
; Address:  0xFFF21EF0 - 0xFFF21EF5 (size=282 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF21EF7 (sub_FFF21EF5) [Code_Near_Jump]
;   <- 0xFFF21FF8 (sub_FFF21FF6) [Code_Near_Jump]
; Callees (11):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF36D10 (sub_FFF36D10) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF2AB96 (sub_FFF2AB96) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF21EFA (sub_FFF21EFA) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF21EF0..0xFFF21EF5 ---
sub_FFF21EF0:
  ; XREF IN: 0xFFF7F2EC(Data_Offset)
  FFF21EF0  6611              mov.l   #1, r1
  FFF21EF2  38E9FE            bra.w   loc_FFF21DDB  ; XREF OUT: 0xFFF21DDB:loc_FFF21DDB
; --- Chunk 0xFFF21DDB..0xFFF21EF0 ---
loc_FFF21DDB:
  ; XREF IN: 0xFFF21EF2(Code_Near_Jump), 0xFFF21EF7(Code_Near_Jump), 0xFFF21FF8(Code_Near_Jump)
  FFF21DDB  6E67              pushm   r6-r7
  FFF21DDD  EF16              mov.l   r1, r6
  FFF21DDF  0555CB01          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21DE3  052FCC01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21DE7  05C31702          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF21DEB  6617              mov.l   #1, r7
  FFF21DED  6101              cmp     #0, r1
  FFF21DEF  17                beq.s   loc_FFF21DF6  ; XREF OUT: 0xFFF21DF6:loc_FFF21DF6
  FFF21DF0  05C51702          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF21DF4  2E36              bra.b   loc_FFF21E2A  ; XREF OUT: 0xFFF21E2A:loc_FFF21E2A
loc_FFF21DF6:
  ; XREF IN: 0xFFF21DEF(Code_Near_Jump)
  FFF21DF6  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21DFC  F54732            btst    #7, 32h[r4].b
  FFF21DFF  3BE200            bne.w   loc_FFF21EE1  ; XREF OUT: 0xFFF21EE1:loc_FFF21EE1
  FFF21E02  594534            movu.b  34h[r4], r5
  FFF21E05  FD78C5C000        tst     #0C0h, r5
  FFF21E0A  3BD700            bne.w   loc_FFF21EE1  ; XREF OUT: 0xFFF21EE1:loc_FFF21EE1
  FFF21E0D  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF21E13  5A45B105          movu.b  5B1h[r4], r5
  FFF21E17  6105              cmp     #0, r5
  FFF21E19  2020              beq.b   loc_FFF21E39  ; XREF OUT: 0xFFF21E39:loc_FFF21E39
  FFF21E1B  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21E21  F457              btst    #7, [r5].b
  FFF21E23  3BC600            bne.w   loc_FFF21EE9  ; XREF OUT: 0xFFF21EE9:loc_FFF21EE9
  FFF21E26  05EA4E01          bsr.a   sub_FFF36D10  ; XREF OUT: 0xFFF36D10:sub_FFF36D10
loc_FFF21E2A:
  ; XREF IN: 0xFFF21DF4(Code_Near_Jump)
  FFF21E2A  6601              mov.l   #0, r1
  FFF21E2C  05CFD101          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF21E30  6601              mov.l   #0, r1
  FFF21E32  05648D00          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
  FFF21E36  38B500            bra.w   loc_FFF21EEB  ; XREF OUT: 0xFFF21EEB:loc_FFF21EEB
loc_FFF21E39:
  ; XREF IN: 0xFFF21E19(Code_Near_Jump)
  FFF21E39  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21E3F  B144              movu.b  4[r4], r4
  FFF21E41  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21E47  5B66              movu.b  r6, r6
  FFF21E49  64F4              and     #0Fh, r4
  FFF21E4B  F5574A            btst    #7, 4Ah[r5].b
  FFF21E4E  202B              beq.b   loc_FFF21E79  ; XREF OUT: 0xFFF21E79:loc_FFF21E79
  FFF21E50  6184              cmp     #8, r4
  FFF21E52  210E              bne.b   loc_FFF21E60  ; XREF OUT: 0xFFF21E60:loc_FFF21E60
  FFF21E54  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21E5A  F457              btst    #7, [r5].b
  FFF21E5C  14                beq.s   loc_FFF21E60  ; XREF OUT: 0xFFF21E60:loc_FFF21E60
  FFF21E5D  6627              mov.l   #2, r7
  FFF21E5F  0F                bra.s   loc_FFF21E66  ; XREF OUT: 0xFFF21E66:loc_FFF21E66
loc_FFF21E60:
  ; XREF IN: 0xFFF21E52(Code_Near_Jump), 0xFFF21E5C(Code_Near_Jump)
  FFF21E60  6601              mov.l   #0, r1
  FFF21E62  05348D00          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
loc_FFF21E66:
  ; XREF IN: 0xFFF21E5F(Code_Near_Jump)
  FFF21E66  6116              cmp     #1, r6
  FFF21E68  3B8300            bne.w   loc_FFF21EEB  ; XREF OUT: 0xFFF21EEB:loc_FFF21EEB
  FFF21E6B  6602              mov.l   #0, r2
  FFF21E6D  EF23              mov.l   r2, r3
  FFF21E6F  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF21E75  6614              mov.l   #1, r4
  FFF21E77  2E60              bra.b   loc_FFF21ED7  ; XREF OUT: 0xFFF21ED7:loc_FFF21ED7
loc_FFF21E79:
  ; XREF IN: 0xFFF21E4E(Code_Near_Jump)
  FFF21E79  6184              cmp     #8, r4
  FFF21E7B  2130              bne.b   loc_FFF21EAB  ; XREF OUT: 0xFFF21EAB:loc_FFF21EAB
  FFF21E7D  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21E83  F457              btst    #7, [r5].b
  FFF21E85  2026              beq.b   loc_FFF21EAB  ; XREF OUT: 0xFFF21EAB:loc_FFF21EAB
  FFF21E87  6106              cmp     #0, r6
  FFF21E89  2110              bne.b   loc_FFF21E99  ; XREF OUT: 0xFFF21E99:loc_FFF21E99
  FFF21E8B  FB221D1FF2FF      mov.l   #sub_FFF21F1D, r2  ; XREF OUT: 0xFFF21F1D:sub_FFF21F1D
  FFF21E91  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF21E97  2E24              bra.b   loc_FFF21EBB  ; XREF OUT: 0xFFF21EBB:loc_FFF21EBB
loc_FFF21E99:
  ; XREF IN: 0xFFF21E89(Code_Near_Jump)
  FFF21E99  6116              cmp     #1, r6
  FFF21E9B  214E              bne.b   loc_FFF21EE9  ; XREF OUT: 0xFFF21EE9:loc_FFF21EE9
  FFF21E9D  FB221D1FF2FF      mov.l   #sub_FFF21F1D, r2  ; XREF OUT: 0xFFF21F1D:sub_FFF21F1D
  FFF21EA3  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF21EA9  2E29              bra.b   loc_FFF21ED2  ; XREF OUT: 0xFFF21ED2:loc_FFF21ED2
loc_FFF21EAB:
  ; XREF IN: 0xFFF21E7B(Code_Near_Jump), 0xFFF21E85(Code_Near_Jump)
  FFF21EAB  6106              cmp     #0, r6
  FFF21EAD  2115              bne.b   loc_FFF21EC2  ; XREF OUT: 0xFFF21EC2:loc_FFF21EC2
  FFF21EAF  FB221D1FF2FF      mov.l   #sub_FFF21F1D, r2  ; XREF OUT: 0xFFF21F1D:sub_FFF21F1D
  FFF21EB5  FB12FA1EF2FF      mov.l   #sub_FFF21EFA, r1  ; XREF OUT: 0xFFF21EFA:sub_FFF21EFA
loc_FFF21EBB:
  ; XREF IN: 0xFFF21E97(Code_Near_Jump)
  FFF21EBB  6604              mov.l   #0, r4
  FFF21EBD  75437D            mov.l   #7Dh, r3 ; '}'
  FFF21EC0  2E17              bra.b   loc_FFF21ED7  ; XREF OUT: 0xFFF21ED7:loc_FFF21ED7
loc_FFF21EC2:
  ; XREF IN: 0xFFF21EAD(Code_Near_Jump)
  FFF21EC2  6116              cmp     #1, r6
  FFF21EC4  2118              bne.b   loc_FFF21EDC  ; XREF OUT: 0xFFF21EDC:loc_FFF21EDC
  FFF21EC6  FB221D1FF2FF      mov.l   #sub_FFF21F1D, r2  ; XREF OUT: 0xFFF21F1D:sub_FFF21F1D
  FFF21ECC  FB12FA1EF2FF      mov.l   #sub_FFF21EFA, r1  ; XREF OUT: 0xFFF21EFA:sub_FFF21EFA
loc_FFF21ED2:
  ; XREF IN: 0xFFF21EA9(Code_Near_Jump)
  FFF21ED2  6604              mov.l   #0, r4
  FFF21ED4  7543C8            mov.l   #-38h, r3
loc_FFF21ED7:
  ; XREF IN: 0xFFF21E77(Code_Near_Jump), 0xFFF21EC0(Code_Near_Jump)
  FFF21ED7  3979CD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF21EDA  2E11              bra.b   loc_FFF21EEB  ; XREF OUT: 0xFFF21EEB:loc_FFF21EEB
loc_FFF21EDC:
  ; XREF IN: 0xFFF21EC4(Code_Near_Jump)
  FFF21EDC  391E00            bsr.w   sub_FFF21EFA  ; XREF OUT: 0xFFF21EFA:sub_FFF21EFA
  FFF21EDF  2E0C              bra.b   loc_FFF21EEB  ; XREF OUT: 0xFFF21EEB:loc_FFF21EEB
loc_FFF21EE1:
  ; XREF IN: 0xFFF21DFF(Code_Near_Jump), 0xFFF21E0A(Code_Near_Jump)
  FFF21EE1  05AA8201          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF21EE5  05C34901          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
loc_FFF21EE9:
  ; XREF IN: 0xFFF21E23(Code_Near_Jump), 0xFFF21E9B(Code_Near_Jump)
  FFF21EE9  6627              mov.l   #2, r7
loc_FFF21EEB:
  ; XREF IN: 0xFFF21E36(Code_Near_Jump), 0xFFF21E68(Code_Near_Jump), 0xFFF21EDA(Code_Near_Jump), 0xFFF21EDF(Code_Near_Jump)
  FFF21EEB  EF71              mov.l   r7, r1
  FFF21EED  3F6702            rtsd    #8, r6-r7
