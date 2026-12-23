; ============================================================================
; Function: sub_FFF07FAC
; Address:  0xFFF07FAC - 0xFFF0801F (size=115 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF36DC8 (sub_FFF36DC8) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF0801F (sub_FFF0801F) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A950 (sub_FFF2A950) [Code_Near_Call]
;   -> 0xFFF3C4DD (sub_FFF3C4DD) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
; ============================================================================

sub_FFF07FAC:
  ; XREF IN: 0xFFF7D5F4(Data_Offset)
  FFF07FAC  7EA6              push.l  r6
  FFF07FAE  051AEE02          bsr.a   sub_FFF36DC8  ; XREF OUT: 0xFFF36DC8:sub_FFF36DC8
  FFF07FB2  6626              mov.l   #2, r6
  FFF07FB4  6101              cmp     #0, r1
  FFF07FB6  17                beq.s   loc_FFF07FBD  ; XREF OUT: 0xFFF07FBD:loc_FFF07FBD
  FFF07FB7  05F1E802          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF07FBB  2E5D              bra.b   loc_FFF08018  ; XREF OUT: 0xFFF08018:loc_FFF08018
loc_FFF07FBD:
  ; XREF IN: 0xFFF07FB6(Code_Near_Jump)
  FFF07FBD  396200            bsr.w   sub_FFF0801F  ; XREF OUT: 0xFFF0801F:sub_FFF0801F
  FFF07FC0  6101              cmp     #0, r1
  FFF07FC2  2156              bne.b   loc_FFF08018  ; XREF OUT: 0xFFF08018:loc_FFF08018
  FFF07FC4  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07FCA  5A45B105          movu.b  5B1h[r4], r5
  FFF07FCE  6105              cmp     #0, r5
  FFF07FD0  214A              bne.b   loc_FFF0801A  ; XREF OUT: 0xFFF0801A:loc_FFF0801A
  FFF07FD2  05D8B503          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07FD6  6101              cmp     #0, r1
  FFF07FD8  2142              bne.b   loc_FFF0801A  ; XREF OUT: 0xFFF0801A:loc_FFF0801A
  FFF07FDA  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF07FE0  F457              btst    #7, [r5].b
  FFF07FE2  2019              beq.b   loc_FFF07FFB  ; XREF OUT: 0xFFF07FFB:loc_FFF07FFB
  FFF07FE4  05F95601          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07FE8  6151              cmp     #5, r1
  FFF07FEA  2111              bne.b   loc_FFF07FFB  ; XREF OUT: 0xFFF07FFB:loc_FFF07FFB
  FFF07FEC  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07FF2  F5564A            btst    #6, 4Ah[r5].b
  FFF07FF5  16                beq.s   loc_FFF07FFB  ; XREF OUT: 0xFFF07FFB:loc_FFF07FFB
  FFF07FF6  F5574A            btst    #7, 4Ah[r5].b
  FFF07FF9  2021              beq.b   loc_FFF0801A  ; XREF OUT: 0xFFF0801A:loc_FFF0801A
loc_FFF07FFB:
  ; XREF IN: 0xFFF07FE2(Code_Near_Jump), 0xFFF07FEA(Code_Near_Jump), 0xFFF07FF5(Code_Near_Jump)
  FFF07FFB  052BA201          bsr.a   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF07FFF  6602              mov.l   #0, r2
  FFF08001  054F2902          bsr.a   sub_FFF2A950  ; XREF OUT: 0xFFF2A950:sub_FFF2A950
  FFF08005  6101              cmp     #0, r1
  FFF08007  2113              bne.b   loc_FFF0801A  ; XREF OUT: 0xFFF0801A:loc_FFF0801A
  FFF08009  05D44403          bsr.a   sub_FFF3C4DD  ; XREF OUT: 0xFFF3C4DD:sub_FFF3C4DD
  FFF0800D  05F04403          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF08011  05FB4403          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF08015  6606              mov.l   #0, r6
  FFF08017  0B                bra.s   loc_FFF0801A  ; XREF OUT: 0xFFF0801A:loc_FFF0801A
loc_FFF08018:
  ; XREF IN: 0xFFF07FBB(Code_Near_Jump), 0xFFF07FC2(Code_Near_Jump)
  FFF08018  6616              mov.l   #1, r6
loc_FFF0801A:
  ; XREF IN: 0xFFF07FD0(Code_Near_Jump), 0xFFF07FD8(Code_Near_Jump), 0xFFF07FF9(Code_Near_Jump), 0xFFF08007(Code_Near_Jump), 0xFFF08017(Code_Near_Jump)
  FFF0801A  EF61              mov.l   r6, r1
  FFF0801C  3F6601            rtsd    #4, r6-r6
