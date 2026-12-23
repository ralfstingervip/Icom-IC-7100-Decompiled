; ============================================================================
; Function: sub_FFF07B3A
; Address:  0xFFF07B3A - 0xFFF07C12 (size=216 bytes, chunks=1)
; Callees (13):
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF2AB96 (sub_FFF2AB96) [Code_Near_Call]
;   -> 0xFFF05884 (sub_FFF05884) [Code_Near_Call]
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF2AC55 (sub_FFF2AC55) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
; ============================================================================

sub_FFF07B3A:
  ; XREF IN: 0xFFF7D564(Data_Offset)
  FFF07B3A  0570BA03          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07B3E  6101              cmp     #0, r1
  FFF07B40  211D              bne.b   loc_FFF07B5D  ; XREF OUT: 0xFFF07B5D:loc_FFF07B5D
  FFF07B42  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07B48  5A45B105          movu.b  5B1h[r4], r5
  FFF07B4C  6105              cmp     #0, r5
  FFF07B4E  210F              bne.b   loc_FFF07B5D  ; XREF OUT: 0xFFF07B5D:loc_FFF07B5D
  FFF07B50  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07B56  F5554A            btst    #5, 4Ah[r5].b
  FFF07B59  FCDB12            scgeu.l r1
  FFF07B5C  0C                bra.s   loc_FFF07B60  ; XREF OUT: 0xFFF07B60:loc_FFF07B60
loc_FFF07B5D:
  ; XREF IN: 0xFFF07B40(Code_Near_Jump), 0xFFF07B4E(Code_Near_Jump)
  FFF07B5D  7541FF            mov.l   #-1, r1
loc_FFF07B60:
  ; XREF IN: 0xFFF07B5C(Code_Near_Jump)
  FFF07B60  0E                bra.s   loc_FFF07B66  ; XREF OUT: 0xFFF07B66:loc_FFF07B66
loc_FFF07B61:
  ; XREF IN: 0xFFF7D574(Data_Offset)
  FFF07B61  6601              mov.l   #0, r1
  FFF07B63  0B                bra.s   loc_FFF07B66  ; XREF OUT: 0xFFF07B66:loc_FFF07B66
loc_FFF07B64:
  ; XREF IN: 0xFFF7D584(Data_Offset)
  FFF07B64  6611              mov.l   #1, r1
loc_FFF07B66:
  ; XREF IN: 0xFFF07B60(Code_Near_Jump), 0xFFF07B63(Code_Near_Jump)
  FFF07B66  6E67              pushm   r6-r7
  FFF07B68  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF07B6E  5B17              movu.b  r1, r7
  FFF07B70  6626              mov.l   #2, r6
  FFF07B72  F457              btst    #7, [r5].b
  FFF07B74  FCDB52            scgeu.l r5
  FFF07B77  200F              beq.b   loc_FFF07B86  ; XREF OUT: 0xFFF07B86:loc_FFF07B86
  FFF07B79  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07B7F  5834              movu.b  [r3], r4
  FFF07B81  6104              cmp     #0, r4
  FFF07B83  3B8A00            bne.w   loc_FFF07C0D  ; XREF OUT: 0xFFF07C0D:loc_FFF07C0D
loc_FFF07B86:
  ; XREF IN: 0xFFF07B77(Code_Near_Jump)
  FFF07B86  6105              cmp     #0, r5
  FFF07B88  2024              beq.b   loc_FFF07BAC  ; XREF OUT: 0xFFF07BAC:loc_FFF07BAC
  FFF07B8A  05535B01          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07B8E  6151              cmp     #5, r1
  FFF07B90  211C              bne.b   loc_FFF07BAC  ; XREF OUT: 0xFFF07BAC:loc_FFF07BAC
  FFF07B92  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07B98  F5574A            btst    #7, 4Ah[r5].b
  FFF07B9B  2172              bne.b   loc_FFF07C0D  ; XREF OUT: 0xFFF07C0D:loc_FFF07C0D
  FFF07B9D  F5564A            btst    #6, 4Ah[r5].b
  FFF07BA0  216D              bne.b   loc_FFF07C0D  ; XREF OUT: 0xFFF07C0D:loc_FFF07C0D
  FFF07BA2  F5554A            btst    #5, 4Ah[r5].b
  FFF07BA5  FCDB52            scgeu.l r5
  FFF07BA8  4775              cmp     r7, r5
  FFF07BAA  2163              bne.b   loc_FFF07C0D  ; XREF OUT: 0xFFF07C0D:loc_FFF07C0D
loc_FFF07BAC:
  ; XREF IN: 0xFFF07B88(Code_Near_Jump), 0xFFF07B90(Code_Near_Jump)
  FFF07BAC  05FEB903          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07BB0  6101              cmp     #0, r1
  FFF07BB2  17                beq.s   loc_FFF07BB9  ; XREF OUT: 0xFFF07BB9:loc_FFF07BB9
  FFF07BB3  0502BA03          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
  FFF07BB7  2E0E              bra.b   loc_FFF07BC5  ; XREF OUT: 0xFFF07BC5:loc_FFF07BC5
loc_FFF07BB9:
  ; XREF IN: 0xFFF07BB2(Code_Near_Jump)
  FFF07BB9  FB3233BF0000      mov.l   #byte_BF33, r3  ; XREF OUT: 0x0000BF33:byte_BF33
  FFF07BBF  5835              movu.b  [r3], r5
  FFF07BC1  6105              cmp     #0, r5
  FFF07BC3  2021              beq.b   loc_FFF07BE4  ; XREF OUT: 0xFFF07BE4:loc_FFF07BE4
loc_FFF07BC5:
  ; XREF IN: 0xFFF07BB7(Code_Near_Jump)
  FFF07BC5  6601              mov.l   #0, r1
  FFF07BC7  05347403          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF07BCB  6601              mov.l   #0, r1
  FFF07BCD  05C92F02          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
  FFF07BD1  7557FF            cmp     #-1, r7
  FFF07BD4  2110              bne.b   loc_FFF07BE4  ; XREF OUT: 0xFFF07BE4:loc_FFF07BE4
  FFF07BD6  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07BDC  F5554A            btst    #5, 4Ah[r5].b
  FFF07BDF  FCDB52            scgeu.l r5
  FFF07BE2  EF57              mov.l   r5, r7
loc_FFF07BE4:
  ; XREF IN: 0xFFF07BC3(Code_Near_Jump), 0xFFF07BD4(Code_Near_Jump)
  FFF07BE4  05A0DCFF          bsr.a   sub_FFF05884  ; XREF OUT: 0xFFF05884:sub_FFF05884
  FFF07BE8  6101              cmp     #0, r1
  FFF07BEA  11                beq.s   loc_FFF07BF3  ; XREF OUT: 0xFFF07BF3:loc_FFF07BF3
  FFF07BEB  05496D03          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF07BEF  05236E03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
loc_FFF07BF3:
  ; XREF IN: 0xFFF07BEA(Code_Near_Jump)
  FFF07BF3  6601              mov.l   #0, r1
  FFF07BF5  5B72              movu.b  r7, r2
  FFF07BF7  055E3002          bsr.a   sub_FFF2AC55  ; XREF OUT: 0xFFF2AC55:sub_FFF2AC55
  FFF07BFB  05902503          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF07BFF  05A9EC02          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF07C03  05FA4803          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07C07  05054903          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF07C0B  6606              mov.l   #0, r6
loc_FFF07C0D:
  ; XREF IN: 0xFFF07B83(Code_Near_Jump), 0xFFF07B9B(Code_Near_Jump), 0xFFF07BA0(Code_Near_Jump), 0xFFF07BAA(Code_Near_Jump)
  FFF07C0D  EF61              mov.l   r6, r1
  FFF07C0F  3F6702            rtsd    #8, r6-r7
