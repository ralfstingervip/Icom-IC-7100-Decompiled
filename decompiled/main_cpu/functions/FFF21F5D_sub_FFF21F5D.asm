; ============================================================================
; Function: sub_FFF21F5D
; Address:  0xFFF21F5D - 0xFFF21FF6 (size=153 bytes, chunks=1)
; Callees (10):
;   -> 0xFFF3E934 (sub_FFF3E934) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF5A82B (sub_FFF5A82B) [Code_Near_Call]
;   -> 0xFFF56CD2 (sub_FFF56CD2) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF3EFFB (sub_FFF3EFFB) [Code_Near_Call]
;   -> 0xFFF2AB96 (sub_FFF2AB96) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
; ============================================================================

sub_FFF21F5D:
  ; XREF IN: 0xFFF7F2FC(Data_Offset)
  FFF21F5D  7EA6              push.l  r6
  FFF21F5F  05D5C901          bsr.a   sub_FFF3E934  ; XREF OUT: 0xFFF3E934:sub_FFF3E934
  FFF21F63  05AFCA01          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF21F67  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF21F6D  6626              mov.l   #2, r6
  FFF21F6F  F55732            btst    #7, 32h[r5].b
  FFF21F72  2177              bne.b   loc_FFF21FE9  ; XREF OUT: 0xFFF21FE9:loc_FFF21FE9
  FFF21F74  595434            movu.b  34h[r5], r4
  FFF21F77  FD78C4C000        tst     #0C0h, r4
  FFF21F7C  216D              bne.b   loc_FFF21FE9  ; XREF OUT: 0xFFF21FE9:loc_FFF21FE9
  FFF21F7E  FB4282B90000      mov.l   #byte_B982, r4  ; XREF OUT: 0x0000B982:byte_B982
  FFF21F84  5A45B105          movu.b  5B1h[r4], r5
  FFF21F88  6105              cmp     #0, r5
  FFF21F8A  201A              beq.b   loc_FFF21FA4  ; XREF OUT: 0xFFF21FA4:loc_FFF21FA4
  FFF21F8C  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21F92  F457              btst    #7, [r5].b
  FFF21F94  215D              bne.b   loc_FFF21FF1  ; XREF OUT: 0xFFF21FF1:loc_FFF21FF1
  FFF21F96  05958803          bsr.a   sub_FFF5A82B  ; XREF OUT: 0xFFF5A82B:sub_FFF5A82B
  FFF21F9A  6101              cmp     #0, r1
  FFF21F9C  202C              beq.b   loc_FFF21FC8  ; XREF OUT: 0xFFF21FC8:loc_FFF21FC8
  FFF21F9E  05344D03          bsr.a   sub_FFF56CD2  ; XREF OUT: 0xFFF56CD2:sub_FFF56CD2
  FFF21FA2  2E26              bra.b   loc_FFF21FC8  ; XREF OUT: 0xFFF21FC8:loc_FFF21FC8
loc_FFF21FA4:
  ; XREF IN: 0xFFF21F8A(Code_Near_Jump)
  FFF21FA4  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF21FAA  B145              movu.b  4[r4], r5
  FFF21FAC  64F5              and     #0Fh, r5
  FFF21FAE  6185              cmp     #8, r5
  FFF21FB0  210C              bne.b   loc_FFF21FBC  ; XREF OUT: 0xFFF21FBC:loc_FFF21FBC
  FFF21FB2  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF21FB8  F457              btst    #7, [r5].b
  FFF21FBA  2137              bne.b   loc_FFF21FF1  ; XREF OUT: 0xFFF21FF1:loc_FFF21FF1
loc_FFF21FBC:
  ; XREF IN: 0xFFF21FB0(Code_Near_Jump)
  FFF21FBC  05EE1502          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF21FC0  6101              cmp     #0, r1
  FFF21FC2  2010              beq.b   loc_FFF21FD2  ; XREF OUT: 0xFFF21FD2:loc_FFF21FD2
  FFF21FC4  05F11502          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
loc_FFF21FC8:
  ; XREF IN: 0xFFF21F9C(Code_Near_Jump), 0xFFF21FA2(Code_Near_Jump)
  FFF21FC8  6601              mov.l   #0, r1
  FFF21FCA  0531D001          bsr.a   sub_FFF3EFFB  ; XREF OUT: 0xFFF3EFFB:sub_FFF3EFFB
  FFF21FCE  6646              mov.l   #4, r6
  FFF21FD0  2E21              bra.b   loc_FFF21FF1  ; XREF OUT: 0xFFF21FF1:loc_FFF21FF1
loc_FFF21FD2:
  ; XREF IN: 0xFFF21FC2(Code_Near_Jump)
  FFF21FD2  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF21FD8  F5574A            btst    #7, 4Ah[r5].b
  FFF21FDB  FCDB12            scgeu.l r1
  FFF21FDE  FD74D101          xor     #1, r1
  FFF21FE2  05B48B00          bsr.a   sub_FFF2AB96  ; XREF OUT: 0xFFF2AB96:sub_FFF2AB96
  FFF21FE6  6616              mov.l   #1, r6
  FFF21FE8  09                bra.s   loc_FFF21FF1  ; XREF OUT: 0xFFF21FF1:loc_FFF21FF1
loc_FFF21FE9:
  ; XREF IN: 0xFFF21F72(Code_Near_Jump), 0xFFF21F7C(Code_Near_Jump)
  FFF21FE9  05A28101          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF21FED  05BB4801          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
loc_FFF21FF1:
  ; XREF IN: 0xFFF21F94(Code_Near_Jump), 0xFFF21FBA(Code_Near_Jump), 0xFFF21FD0(Code_Near_Jump), 0xFFF21FE8(Code_Near_Jump)
  FFF21FF1  EF61              mov.l   r6, r1
  FFF21FF3  3F6601            rtsd    #4, r6-r6
