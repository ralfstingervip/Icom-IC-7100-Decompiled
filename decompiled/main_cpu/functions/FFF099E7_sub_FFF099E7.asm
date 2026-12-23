; ============================================================================
; Function: sub_FFF099E7
; Address:  0xFFF099E7 - 0xFFF09A9C (size=181 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF0E4BE (sub_FFF0E4BE) [Code_Near_Call]
;   -> 0xFFF0589B (sub_FFF0589B) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF205B6 (sub_FFF205B6) [Code_Near_Call]
;   -> 0xFFF20532 (sub_FFF20532) [Code_Near_Call]
;   -> 0xFFF3EED3 (sub_FFF3EED3) [Code_Near_Call]
; ============================================================================

sub_FFF099E7:
  ; XREF IN: 0xFFF7DB54(Data_Offset)
  FFF099E7  6E6A              pushm   r6-r10
  FFF099E9  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF099EF  6628              mov.l   #2, r8
  FFF099F1  F457              btst    #7, [r5].b
  FFF099F3  3BA400            bne.w   loc_FFF09A97  ; XREF OUT: 0xFFF09A97:loc_FFF09A97
  FFF099F6  FBA2C1D50000      mov.l   #byte_D5C1, r10  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF099FC  59A904            movu.b  4[r10], r9
  FFF099FF  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09A05  5B17              movu.b  r1, r7
  FFF09A07  64F9              and     #0Fh, r9
  FFF09A09  B0CE              movu.b  3[r4], r6
  FFF09A0B  6127              cmp     #2, r7
  FFF09A0D  2118              bne.b   loc_FFF09A25  ; XREF OUT: 0xFFF09A25:loc_FFF09A25
  FFF09A0F  B145              movu.b  4[r4], r5
  FFF09A11  6106              cmp     #0, r6
  FFF09A13  1F                bne.s   loc_FFF09A1A  ; XREF OUT: 0xFFF09A1A:loc_FFF09A1A
  FFF09A14  6105              cmp     #0, r5
  FFF09A16  210C              bne.b   loc_FFF09A22  ; XREF OUT: 0xFFF09A22:loc_FFF09A22
  FFF09A18  2E0D              bra.b   loc_FFF09A25  ; XREF OUT: 0xFFF09A25:loc_FFF09A25
loc_FFF09A1A:
  ; XREF IN: 0xFFF09A13(Code_Near_Jump)
  FFF09A1A  6115              cmp     #1, r5
  FFF09A1C  2906              blt.b   loc_FFF09A22  ; XREF OUT: 0xFFF09A22:loc_FFF09A22
  FFF09A1E  6135              cmp     #3, r5
  FFF09A20  2B05              ble.b   loc_FFF09A25  ; XREF OUT: 0xFFF09A25:loc_FFF09A25
loc_FFF09A22:
  ; XREF IN: 0xFFF09A16(Code_Near_Jump), 0xFFF09A1C(Code_Near_Jump)
  FFF09A22  7546FF            mov.l   #-1, r6
loc_FFF09A25:
  ; XREF IN: 0xFFF09A0D(Code_Near_Jump), 0xFFF09A18(Code_Near_Jump), 0xFFF09A20(Code_Near_Jump)
  FFF09A25  05859B03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF09A29  6101              cmp     #0, r1
  FFF09A2B  216C              bne.b   loc_FFF09A97  ; XREF OUT: 0xFFF09A97:loc_FFF09A97
  FFF09A2D  6126              cmp     #2, r6
  FFF09A2F  2868              bge.b   loc_FFF09A97  ; XREF OUT: 0xFFF09A97:loc_FFF09A97
  FFF09A31  6106              cmp     #0, r6
  FFF09A33  200C              beq.b   loc_FFF09A3F  ; XREF OUT: 0xFFF09A3F:loc_FFF09A3F
  FFF09A35  EF91              mov.l   r9, r1
  FFF09A37  05874A00          bsr.a   sub_FFF0E4BE  ; XREF OUT: 0xFFF0E4BE:sub_FFF0E4BE
  FFF09A3B  6101              cmp     #0, r1
  FFF09A3D  205A              beq.b   loc_FFF09A97  ; XREF OUT: 0xFFF09A97:loc_FFF09A97
loc_FFF09A3F:
  ; XREF IN: 0xFFF09A33(Code_Near_Jump)
  FFF09A3F  055CBEFF          bsr.a   sub_FFF0589B  ; XREF OUT: 0xFFF0589B:sub_FFF0589B
  FFF09A43  05F14E03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF09A47  05CB4F03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF09A4B  056B6B01          bsr.a   sub_FFF205B6  ; XREF OUT: 0xFFF205B6:sub_FFF205B6
  FFF09A4F  7C06              btst    #0, r6
  FFF09A51  FCFDA205          bmgeu   #7, 5[r10].b
  FFF09A55  6106              cmp     #0, r6
  FFF09A57  2020              beq.b   loc_FFF09A77  ; XREF OUT: 0xFFF09A77:loc_FFF09A77
  FFF09A59  6117              cmp     #1, r7
  FFF09A5B  201C              beq.b   loc_FFF09A77  ; XREF OUT: 0xFFF09A77:loc_FFF09A77
  FFF09A5D  FB42C3890000      mov.l   #byte_89C3, r4  ; XREF OUT: 0x000089C3:byte_89C3
  FFF09A63  B145              movu.b  4[r4], r5
  FFF09A65  59A404            movu.b  4[r10], r4
  FFF09A68  6015              sub     #1, r5
  FFF09A6A  64F5              and     #0Fh, r5
  FFF09A6C  64F4              and     #0Fh, r4
  FFF09A6E  6C45              shll    #4, r5
  FFF09A70  5754              or      r5, r4
  FFF09A72  C7A404            mov.b   r4, 4[r10]
  FFF09A75  2E18              bra.b   loc_FFF09A8D  ; XREF OUT: 0xFFF09A8D:loc_FFF09A8D
loc_FFF09A77:
  ; XREF IN: 0xFFF09A57(Code_Near_Jump), 0xFFF09A5B(Code_Near_Jump)
  FFF09A77  EF91              mov.l   r9, r1
  FFF09A79  EF62              mov.l   r6, r2
  FFF09A7B  05B76A01          bsr.a   sub_FFF20532  ; XREF OUT: 0xFFF20532:sub_FFF20532
  FFF09A7F  59A504            movu.b  4[r10], r5
  FFF09A82  64F1              and     #0Fh, r1
  FFF09A84  64F5              and     #0Fh, r5
  FFF09A86  6C41              shll    #4, r1
  FFF09A88  5715              or      r1, r5
  FFF09A8A  C7A504            mov.b   r5, 4[r10]
loc_FFF09A8D:
  ; XREF IN: 0xFFF09A75(Code_Near_Jump)
  FFF09A8D  05296B01          bsr.a   sub_FFF205B6  ; XREF OUT: 0xFFF205B6:sub_FFF205B6
  FFF09A91  05425403          bsr.a   sub_FFF3EED3  ; XREF OUT: 0xFFF3EED3:sub_FFF3EED3
  FFF09A95  6608              mov.l   #0, r8
loc_FFF09A97:
  ; XREF IN: 0xFFF099F3(Code_Near_Jump), 0xFFF09A2B(Code_Near_Jump), 0xFFF09A2F(Code_Near_Jump), 0xFFF09A3D(Code_Near_Jump)
  FFF09A97  EF81              mov.l   r8, r1
  FFF09A99  3F6A05            rtsd    #14h, r6-r10
