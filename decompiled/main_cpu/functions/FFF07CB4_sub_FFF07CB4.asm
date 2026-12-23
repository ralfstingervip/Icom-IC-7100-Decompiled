; ============================================================================
; Function: sub_FFF07CB4
; Address:  0xFFF07CB4 - 0xFFF07E0E (size=346 bytes, chunks=1)
; Callees (18):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF2AB96 (sub_FFF2AB96) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF2AC55 (sub_FFF2AC55) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF0735C (sub_FFF0735C) [Code_Near_Call]
;   -> 0xFFF0738E (sub_FFF0738E) [Code_Near_Call]
;   -> 0xFFF3C4DD (sub_FFF3C4DD) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
;   -> 0xFFF2ACDD (sub_FFF2ACDD) [Code_Near_Call]
; ============================================================================

sub_FFF07CB4:
  ; XREF IN: 0xFFF7D5B4(Data_Offset)
  FFF07CB4  6E67              pushm   r6-r7
  FFF07CB6  6040              sub     #4, sp
  FFF07CB8  5B17              movu.b  r1, r7
  FFF07CBA  050EF102          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF07CBE  6626              mov.l   #2, r6
  FFF07CC0  6111              cmp     #1, r1
  FFF07CC2  1A                bne.s   loc_FFF07CCC  ; XREF OUT: 0xFFF07CCC:loc_FFF07CCC
  FFF07CC3  05E5EB02          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF07CC7  6616              mov.l   #1, r6
  FFF07CC9  384001            bra.w   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
loc_FFF07CCC:
  ; XREF IN: 0xFFF07CC2(Code_Near_Jump)
  FFF07CCC  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF07CD2  F457              btst    #7, [r5].b
  FFF07CD4  FCDB52            scgeu.l r5
  FFF07CD7  6107              cmp     #0, r7
  FFF07CD9  2170              bne.b   loc_FFF07D49  ; XREF OUT: 0xFFF07D49:loc_FFF07D49
  FFF07CDB  6105              cmp     #0, r5
  FFF07CDD  200F              beq.b   loc_FFF07CEC  ; XREF OUT: 0xFFF07CEC:loc_FFF07CEC
  FFF07CDF  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07CE5  5834              movu.b  [r3], r4
  FFF07CE7  6104              cmp     #0, r4
  FFF07CE9  3B2001            bne.w   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
loc_FFF07CEC:
  ; XREF IN: 0xFFF07CDD(Code_Near_Jump)
  FFF07CEC  6105              cmp     #0, r5
  FFF07CEE  12                beq.s   loc_FFF07CF8  ; XREF OUT: 0xFFF07CF8:loc_FFF07CF8
  FFF07CEF  05EE5901          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07CF3  6151              cmp     #5, r1
  FFF07CF5  3A1401            beq.w   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
loc_FFF07CF8:
  ; XREF IN: 0xFFF07CEE(Code_Near_Jump)
  FFF07CF8  05B2B803          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07CFC  6101              cmp     #0, r1
  FFF07CFE  17                beq.s   loc_FFF07D05  ; XREF OUT: 0xFFF07D05:loc_FFF07D05
  FFF07CFF  05B6B803          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF07D03  2E0E              bra.b   loc_FFF07D11  ; XREF OUT: 0xFFF07D11:loc_FFF07D11
loc_FFF07D05:
  ; XREF IN: 0xFFF07CFE(Code_Near_Jump)
  FFF07D05  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07D0B  5835              movu.b  [r3], r5
  FFF07D0D  6105              cmp     #0, r5
  FFF07D0F  200E              beq.b   loc_FFF07D1D  ; XREF OUT: 0xFFF07D1D:loc_FFF07D1D
loc_FFF07D11:
  ; XREF IN: 0xFFF07D03(Code_Near_Jump)
  FFF07D11  6601              mov.l   #0, r1
  FFF07D13  05E87203          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF07D17  6601              mov.l   #0, r1
  FFF07D19  057D2E02          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
loc_FFF07D1D:
  ; XREF IN: 0xFFF07D0F(Code_Near_Jump)
  FFF07D1D  0567DBFF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF07D21  6101              cmp     #0, r1
  FFF07D23  11                beq.s   loc_FFF07D2C  ; XREF OUT: 0xFFF07D2C:loc_FFF07D2C
  FFF07D24  05106C03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07D28  05EA6C03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF07D2C:
  ; XREF IN: 0xFFF07D23(Code_Near_Jump)
  FFF07D2C  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07D32  F5554A            btst    #5, 4Ah[r5].b
  FFF07D35  FCDB22            scgeu.l r2
  FFF07D38  6611              mov.l   #1, r1
  FFF07D3A  051B2F02          bsr.a   sub_FFF2AC55  ; XREF OUT: 0xFFF2AC55:sub_FFF2AC55
  FFF07D3E  054D2403          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF07D42  0566EB02          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF07D46  38B900            bra.w   loc_FFF07DFF  ; XREF OUT: 0xFFF07DFF:loc_FFF07DFF
loc_FFF07D49:
  ; XREF IN: 0xFFF07CD9(Code_Near_Jump)
  FFF07D49  6105              cmp     #0, r5
  FFF07D4B  200F              beq.b   loc_FFF07D5A  ; XREF OUT: 0xFFF07D5A:loc_FFF07D5A
  FFF07D4D  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07D53  5834              movu.b  [r3], r4
  FFF07D55  6104              cmp     #0, r4
  FFF07D57  3BB200            bne.w   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
loc_FFF07D5A:
  ; XREF IN: 0xFFF07D4B(Code_Near_Jump)
  FFF07D5A  6105              cmp     #0, r5
  FFF07D5C  201C              beq.b   loc_FFF07D78  ; XREF OUT: 0xFFF07D78:loc_FFF07D78
  FFF07D5E  057F5901          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07D62  6151              cmp     #5, r1
  FFF07D64  2114              bne.b   loc_FFF07D78  ; XREF OUT: 0xFFF07D78:loc_FFF07D78
  FFF07D66  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07D6C  F5564A            btst    #6, 4Ah[r5].b
  FFF07D6F  3B9A00            bne.w   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
  FFF07D72  F5574A            btst    #7, 4Ah[r5].b
  FFF07D75  3B9400            bne.w   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
loc_FFF07D78:
  ; XREF IN: 0xFFF07D5C(Code_Near_Jump), 0xFFF07D64(Code_Near_Jump)
  FFF07D78  FB22C5890000      mov.l   #byte_89C5, r2  ; XREF OUT: 0x000089C5:byte_89C5
  FFF07D7E  EF01              mov.l   sp, r1
  FFF07D80  EF73              mov.l   r7, r3
  FFF07D82  39DAF5            bsr.w   sub_FFF0735C  ; XREF OUT: 0xFFF0735C:sub_FFF0735C
  FFF07D85  EF01              mov.l   sp, r1
  FFF07D87  3907F6            bsr.w   sub_FFF0738E  ; XREF OUT: 0xFFF0738E:sub_FFF0738E
  FFF07D8A  711700            add     #0, r1, r7
  FFF07D8D  207C              beq.b   loc_FFF07E09  ; XREF OUT: 0xFFF07E09:loc_FFF07E09
  FFF07D8F  FB62BED30000      mov.l   #byte_D3BE, r6  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07D95  F5664A            btst    #6, 4Ah[r6].b
  FFF07D98  2011              beq.b   loc_FFF07DA9  ; XREF OUT: 0xFFF07DA9:loc_FFF07DA9
  FFF07D9A  05EADAFF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF07D9E  6101              cmp     #0, r1
  FFF07DA0  11                beq.s   loc_FFF07DA9  ; XREF OUT: 0xFFF07DA9:loc_FFF07DA9
  FFF07DA1  05936B03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07DA5  056D6C03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF07DA9:
  ; XREF IN: 0xFFF07D98(Code_Near_Jump), 0xFFF07DA0(Code_Near_Jump)
  FFF07DA9  05344703          bsr.a   sub_FFF3C4DD  ; XREF OUT: 0xFFF3C4DD:sub_FFF3C4DD
  FFF07DAD  05FDB703          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07DB1  6101              cmp     #0, r1
  FFF07DB3  17                beq.s   loc_FFF07DBA  ; XREF OUT: 0xFFF07DBA:loc_FFF07DBA
  FFF07DB4  0501B803          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF07DB8  2E14              bra.b   loc_FFF07DCC  ; XREF OUT: 0xFFF07DCC:loc_FFF07DCC
loc_FFF07DBA:
  ; XREF IN: 0xFFF07DB3(Code_Near_Jump)
  FFF07DBA  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07DC0  5835              movu.b  [r3], r5
  FFF07DC2  6105              cmp     #0, r5
  FFF07DC4  18                bne.s   loc_FFF07DCC  ; XREF OUT: 0xFFF07DCC:loc_FFF07DCC
  FFF07DC5  F5674A            btst    #7, 4Ah[r6].b
  FFF07DC8  2110              bne.b   loc_FFF07DD8  ; XREF OUT: 0xFFF07DD8:loc_FFF07DD8
  FFF07DCA  2E26              bra.b   loc_FFF07DF0  ; XREF OUT: 0xFFF07DF0:loc_FFF07DF0
loc_FFF07DCC:
  ; XREF IN: 0xFFF07DB8(Code_Near_Jump), 0xFFF07DC4(Code_Near_Jump)
  FFF07DCC  6601              mov.l   #0, r1
  FFF07DCE  052D7203          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF07DD2  6601              mov.l   #0, r1
  FFF07DD4  05C22D02          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
loc_FFF07DD8:
  ; XREF IN: 0xFFF07DC8(Code_Near_Jump)
  FFF07DD8  F5654A            btst    #5, 4Ah[r6].b
  FFF07DDB  FCDB22            scgeu.l r2
  FFF07DDE  F5664A            btst    #6, 4Ah[r6].b
  FFF07DE1  FCDB12            scgeu.l r1
  FFF07DE4  05712E02          bsr.a   sub_FFF2AC55  ; XREF OUT: 0xFFF2AC55:sub_FFF2AC55
  FFF07DE8  05154703          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07DEC  05204703          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
loc_FFF07DF0:
  ; XREF IN: 0xFFF07DCA(Code_Near_Jump)
  FFF07DF0  EF71              mov.l   r7, r1
  FFF07DF2  05EB2E02          bsr.a   sub_FFF2ACDD  ; XREF OUT: 0xFFF2ACDD:sub_FFF2ACDD
  FFF07DF6  F5664A            btst    #6, 4Ah[r6].b
  FFF07DF9  200E              beq.b   loc_FFF07E07  ; XREF OUT: 0xFFF07E07:loc_FFF07E07
  FFF07DFB  05902303          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
loc_FFF07DFF:
  ; XREF IN: 0xFFF07D46(Code_Near_Jump)
  FFF07DFF  05FE4603          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07E03  05094703          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
loc_FFF07E07:
  ; XREF IN: 0xFFF07DF9(Code_Near_Jump)
  FFF07E07  6606              mov.l   #0, r6
loc_FFF07E09:
  ; XREF IN: 0xFFF07CC9(Code_Near_Jump), 0xFFF07CE9(Code_Near_Jump), 0xFFF07CF5(Code_Near_Jump), 0xFFF07D57(Code_Near_Jump), 0xFFF07D6F(Code_Near_Jump), 0xFFF07D75(Code_Near_Jump), 0xFFF07D8D(Code_Near_Jump)
  FFF07E09  EF61              mov.l   r6, r1
  FFF07E0B  3F6703            rtsd    #0Ch, r6-r7
