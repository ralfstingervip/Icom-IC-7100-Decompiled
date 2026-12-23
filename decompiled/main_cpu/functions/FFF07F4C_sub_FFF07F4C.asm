; ============================================================================
; Function: sub_FFF07F4C
; Address:  0xFFF07F4C - 0xFFF07FAC (size=96 bytes, chunks=1)
; Callees (7):
;   -> 0xFFF0801F (sub_FFF0801F) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF1D6DD (sub_FFF1D6DD) [Code_Near_Call]
;   -> 0xFFF22226 (sub_FFF22226) [Code_Near_Call]
;   -> 0xFFF2A9CC (sub_FFF2A9CC) [Code_Near_Call]
;   -> 0xFFF3C4FD (sub_FFF3C4FD) [Code_Near_Call]
;   -> 0xFFF3C50C (sub_FFF3C50C) [Code_Near_Call]
; ============================================================================

sub_FFF07F4C:
  ; XREF IN: 0xFFF7D5E4(Data_Offset)
  FFF07F4C  7EA6              push.l  r6
  FFF07F4E  39D100            bsr.w   sub_FFF0801F  ; XREF OUT: 0xFFF0801F:sub_FFF0801F
  FFF07F51  6626              mov.l   #2, r6
  FFF07F53  6101              cmp     #0, r1
  FFF07F55  15                beq.s   loc_FFF07F5A  ; XREF OUT: 0xFFF07F5A:loc_FFF07F5A
  FFF07F56  6616              mov.l   #1, r6
  FFF07F58  2E4F              bra.b   loc_FFF07FA7  ; XREF OUT: 0xFFF07FA7:loc_FFF07FA7
loc_FFF07F5A:
  ; XREF IN: 0xFFF07F55(Code_Near_Jump)
  FFF07F5A  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF07F60  5A45B105          movu.b  5B1h[r4], r5
  FFF07F64  6105              cmp     #0, r5
  FFF07F66  2141              bne.b   loc_FFF07FA7  ; XREF OUT: 0xFFF07FA7:loc_FFF07FA7
  FFF07F68  0542B603          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF07F6C  6101              cmp     #0, r1
  FFF07F6E  2139              bne.b   loc_FFF07FA7  ; XREF OUT: 0xFFF07FA7:loc_FFF07FA7
  FFF07F70  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF07F76  F457              btst    #7, [r5].b
  FFF07F78  2019              beq.b   loc_FFF07F91  ; XREF OUT: 0xFFF07F91:loc_FFF07F91
  FFF07F7A  05635701          bsr.a   sub_FFF1D6DD  ; XREF OUT: 0xFFF1D6DD:sub_FFF1D6DD
  FFF07F7E  6151              cmp     #5, r1
  FFF07F80  2111              bne.b   loc_FFF07F91  ; XREF OUT: 0xFFF07F91:loc_FFF07F91
  FFF07F82  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF07F88  F5564A            btst    #6, 4Ah[r5].b
  FFF07F8B  1E                bne.s   loc_FFF07F91  ; XREF OUT: 0xFFF07F91:loc_FFF07F91
  FFF07F8C  F5574A            btst    #7, 4Ah[r5].b
  FFF07F8F  2018              beq.b   loc_FFF07FA7  ; XREF OUT: 0xFFF07FA7:loc_FFF07FA7
loc_FFF07F91:
  ; XREF IN: 0xFFF07F78(Code_Near_Jump), 0xFFF07F80(Code_Near_Jump), 0xFFF07F8B(Code_Near_Jump)
  FFF07F91  0595A201          bsr.a   sub_FFF22226  ; XREF OUT: 0xFFF22226:sub_FFF22226
  FFF07F95  05372A02          bsr.a   sub_FFF2A9CC  ; XREF OUT: 0xFFF2A9CC:sub_FFF2A9CC
  FFF07F99  6101              cmp     #0, r1
  FFF07F9B  210C              bne.b   loc_FFF07FA7  ; XREF OUT: 0xFFF07FA7:loc_FFF07FA7
  FFF07F9D  05604503          bsr.a   sub_FFF3C4FD  ; XREF OUT: 0xFFF3C4FD:sub_FFF3C4FD
  FFF07FA1  056B4503          bsr.a   sub_FFF3C50C  ; XREF OUT: 0xFFF3C50C:sub_FFF3C50C
  FFF07FA5  6606              mov.l   #0, r6
loc_FFF07FA7:
  ; XREF IN: 0xFFF07F58(Code_Near_Jump), 0xFFF07F66(Code_Near_Jump), 0xFFF07F6E(Code_Near_Jump), 0xFFF07F8F(Code_Near_Jump), 0xFFF07F9B(Code_Near_Jump)
  FFF07FA7  EF61              mov.l   r6, r1
  FFF07FA9  3F6601            rtsd    #4, r6-r6
