; ============================================================================
; Function: sub_FFF07E0E
; Address:  0xFFF07E0E - 0xFFF07EF7 (size=233 bytes, chunks=1)
; Callees (18):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF073B4 (sub_FFF073B4) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF3C4DD (sub_FFF3C4DD) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF2AB96 (sub_FFF2AB96) [Code_Near_Call]
;   -> 0xFFF2AC55 (sub_FFF2AC55) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
;   -> 0xFFF2AD84 (sub_FFF2AD84) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
; ============================================================================

sub_FFF07E0E:
  ; XREF IN: 0xFFF7D5C4(Data_Offset)
  FFF07E0E  6E67              pushm   r6-r7
  FFF07E10  6040              sub     #4, sp
  FFF07E12  EF17              mov.l   r1, r7
  FFF07E14  05B4EF02          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF07E18  6626              mov.l   #2, r6
  FFF07E1A  6111              cmp     #1, r1
  FFF07E1C  1A                bne.s   loc_FFF07E26  ; XREF OUT: 0xFFF07E26:loc_FFF07E26
  FFF07E1D  058BEA02          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF07E21  6616              mov.l   #1, r6
  FFF07E23  38CF00            bra.w   loc_FFF07EF2  ; XREF OUT: 0xFFF07EF2:loc_FFF07EF2
loc_FFF07E26:
  ; XREF IN: 0xFFF07E1C(Code_Near_Jump)
  FFF07E26  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF07E2C  F457              btst    #7, [r5].b
  FFF07E2E  FCDB52            scgeu.l r5
  FFF07E31  200F              beq.b   loc_FFF07E40  ; XREF OUT: 0xFFF07E40:loc_FFF07E40
  FFF07E33  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07E39  5834              movu.b  [r3], r4
  FFF07E3B  6104              cmp     #0, r4
  FFF07E3D  3BB500            bne.w   loc_FFF07EF2  ; XREF OUT: 0xFFF07EF2:loc_FFF07EF2
loc_FFF07E40:
  ; XREF IN: 0xFFF07E31(Code_Near_Jump)
  FFF07E40  6105              cmp     #0, r5
  FFF07E42  201C              beq.b   loc_FFF07E5E  ; XREF OUT: 0xFFF07E5E:loc_FFF07E5E
  FFF07E44  05995801          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07E48  6151              cmp     #5, r1
  FFF07E4A  2114              bne.b   loc_FFF07E5E  ; XREF OUT: 0xFFF07E5E:loc_FFF07E5E
  FFF07E4C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07E52  F5564A            btst    #6, 4Ah[r5].b
  FFF07E55  3B9D00            bne.w   loc_FFF07EF2  ; XREF OUT: 0xFFF07EF2:loc_FFF07EF2
  FFF07E58  F5574A            btst    #7, 4Ah[r5].b
  FFF07E5B  3B9700            bne.w   loc_FFF07EF2  ; XREF OUT: 0xFFF07EF2:loc_FFF07EF2
loc_FFF07E5E:
  ; XREF IN: 0xFFF07E42(Code_Near_Jump), 0xFFF07E4A(Code_Near_Jump)
  FFF07E5E  FB22C6890000      mov.l   #byte_89C6, r2  ; XREF OUT: 0x000089C6:byte_89C6
  FFF07E64  EF01              mov.l   sp, r1
  FFF07E66  5B73              movu.b  r7, r3
  FFF07E68  39F4F4            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF07E6B  EF01              mov.l   sp, r1
  FFF07E6D  3947F5            bsr.w   sub_FFF073B4  ; XREF OUT: 0xFFF073B4:sub_FFF073B4
  FFF07E70  711700            add     #0, r1, r7
  FFF07E73  3A7F00            beq.w   loc_FFF07EF2  ; XREF OUT: 0xFFF07EF2:loc_FFF07EF2
  FFF07E76  FB62BED30000      mov.l   #byte_D3BE, r6  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07E7C  F5664A            btst    #6, 4Ah[r6].b
  FFF07E7F  2011              beq.b   loc_FFF07E90  ; XREF OUT: 0xFFF07E90:loc_FFF07E90
  FFF07E81  0503DAFF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF07E85  6101              cmp     #0, r1
  FFF07E87  11                beq.s   loc_FFF07E90  ; XREF OUT: 0xFFF07E90:loc_FFF07E90
  FFF07E88  05AC6A03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07E8C  05866B03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF07E90:
  ; XREF IN: 0xFFF07E7F(Code_Near_Jump), 0xFFF07E87(Code_Near_Jump)
  FFF07E90  054D4603          bsr.a   sub_FFF3C4DD  ; XREF OUT: 0xFFF3C4DD:sub_FFF3C4DD
  FFF07E94  0516B703          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07E98  6101              cmp     #0, r1
  FFF07E9A  17                beq.s   loc_FFF07EA1  ; XREF OUT: 0xFFF07EA1:loc_FFF07EA1
  FFF07E9B  051AB703          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF07E9F  2E14              bra.b   loc_FFF07EB3  ; XREF OUT: 0xFFF07EB3:loc_FFF07EB3
loc_FFF07EA1:
  ; XREF IN: 0xFFF07E9A(Code_Near_Jump)
  FFF07EA1  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07EA7  5835              movu.b  [r3], r5
  FFF07EA9  6105              cmp     #0, r5
  FFF07EAB  18                bne.s   loc_FFF07EB3  ; XREF OUT: 0xFFF07EB3:loc_FFF07EB3
  FFF07EAC  F5674A            btst    #7, 4Ah[r6].b
  FFF07EAF  2110              bne.b   loc_FFF07EBF  ; XREF OUT: 0xFFF07EBF:loc_FFF07EBF
  FFF07EB1  2E26              bra.b   loc_FFF07ED7  ; XREF OUT: 0xFFF07ED7:loc_FFF07ED7
loc_FFF07EB3:
  ; XREF IN: 0xFFF07E9F(Code_Near_Jump), 0xFFF07EAB(Code_Near_Jump)
  FFF07EB3  6601              mov.l   #0, r1
  FFF07EB5  05467103          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF07EB9  6601              mov.l   #0, r1
  FFF07EBB  05DB2C02          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
loc_FFF07EBF:
  ; XREF IN: 0xFFF07EAF(Code_Near_Jump)
  FFF07EBF  F5654A            btst    #5, 4Ah[r6].b
  FFF07EC2  FCDB22            scgeu.l r2
  FFF07EC5  F5664A            btst    #6, 4Ah[r6].b
  FFF07EC8  FCDB12            scgeu.l r1
  FFF07ECB  058A2D02          bsr.a   sub_FFF2AC55  ; XREF OUT: 0xFFF2AC55:sub_FFF2AC55
  FFF07ECF  052E4603          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07ED3  05394603          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
loc_FFF07ED7:
  ; XREF IN: 0xFFF07EB1(Code_Near_Jump)
  FFF07ED7  6017              sub     #1, r7
  FFF07ED9  5B71              movu.b  r7, r1
  FFF07EDB  05A92E02          bsr.a   sub_FFF2AD84  ; XREF OUT: 0xFFF2AD84:sub_FFF2AD84
  FFF07EDF  F5664A            btst    #6, 4Ah[r6].b
  FFF07EE2  200E              beq.b   loc_FFF07EF0  ; XREF OUT: 0xFFF07EF0:loc_FFF07EF0
  FFF07EE4  05A72203          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF07EE8  05154603          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07EEC  05204603          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
loc_FFF07EF0:
  ; XREF IN: 0xFFF07EE2(Code_Near_Jump)
  FFF07EF0  6606              mov.l   #0, r6
loc_FFF07EF2:
  ; XREF IN: 0xFFF07E23(Code_Near_Jump), 0xFFF07E3D(Code_Near_Jump), 0xFFF07E55(Code_Near_Jump), 0xFFF07E5B(Code_Near_Jump), 0xFFF07E73(Code_Near_Jump)
  FFF07EF2  EF61              mov.l   r6, r1
  FFF07EF4  3F6703            rtsd    #0Ch, r6-r7
