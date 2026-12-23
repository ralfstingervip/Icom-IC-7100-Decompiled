; ============================================================================
; Function: sub_FFF1876A
; Address:  0xFFF1876A - 0xFFF18866 (size=252 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1833D (sub_FFF1832D) [Code_Near_Call]
; Callees (6):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF39841 (sub_FFF39841) [Code_Near_Call]
;   -> 0xFFF4070B (sub_FFF4070B) [Code_Near_Call]
;   -> 0xFFF4072C (sub_FFF4072C) [Code_Near_Call]
;   -> 0xFFF4075B (sub_FFF4075B) [Code_Near_Call]
;   -> 0xFFF40769 (sub_FFF40769) [Code_Near_Call]
; ============================================================================

sub_FFF1876A:
  ; XREF IN: 0xFFF1833D(Code_Near_Call)
  FFF1876A  6E68              pushm   r6-r8
  FFF1876C  6606              mov.l   #0, r6
  FFF1876E  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF18774  6687              mov.l   #8, r7
  FFF18776  EF68              mov.l   r6, r8
  FFF18778  F457              btst    #7, [r5].b
  FFF1877A  216F              bne.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
  FFF1877C  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF18782  59454D            movu.b  4Dh[r4], r5
  FFF18785  6105              cmp     #0, r5
  FFF18787  2162              bne.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
  FFF18789  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF1878F  F55707            btst    #7, 7[r5].b
  FFF18792  2157              bne.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
  FFF18794  B254              movu.b  8[r5], r4
  FFF18796  64F4              and     #0Fh, r4
  FFF18798  6174              cmp     #7, r4
  FFF1879A  214F              bne.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
  FFF1879C  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF187A2  F54232            btst    #2, 32h[r4].b
  FFF187A5  2022              beq.b   loc_FFF187C7  ; XREF OUT: 0xFFF187C7:loc_FFF187C7
  FFF187A7  594332            movu.b  32h[r4], r3
  FFF187AA  6616              mov.l   #1, r6
  FFF187AC  6433              and     #3, r3
  FFF187AE  6123              cmp     #2, r3
  FFF187B0  210C              bne.b   loc_FFF187BC  ; XREF OUT: 0xFFF187BC:loc_FFF187BC
  FFF187B2  F55009            btst    #0, 9[r5].b
  FFF187B5  FCDB52            scgeu.l r5
  FFF187B8  EF58              mov.l   r5, r8
  FFF187BA  6626              mov.l   #2, r6
loc_FFF187BC:
  ; XREF IN: 0xFFF187B0(Code_Near_Jump)
  FFF187BC  FB52CFC00000      mov.l   #byte_C0CF, r5  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF187C2  595733            movu.b  33h[r5], r7
  FFF187C5  2E24              bra.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
loc_FFF187C7:
  ; XREF IN: 0xFFF187A5(Code_Near_Jump)
  FFF187C7  B25C              movu.b  9[r5], r4
  FFF187C9  6D94              shll    #19h, r4
  FFF187CB  69E4              shlr    #1Eh, r4
  FFF187CD  5B43              movu.b  r4, r3
  FFF187CF  6123              cmp     #2, r3
  FFF187D1  16                beq.s   loc_FFF187D7  ; XREF OUT: 0xFFF187D7:loc_FFF187D7
  FFF187D2  6133              cmp     #3, r3
  FFF187D4  11                beq.s   loc_FFF187DD  ; XREF OUT: 0xFFF187DD:loc_FFF187DD
  FFF187D5  2E14              bra.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
loc_FFF187D7:
  ; XREF IN: 0xFFF187D1(Code_Near_Jump)
  FFF187D7  6616              mov.l   #1, r6
  FFF187D9  B357              movu.b  0Ch[r5], r7
  FFF187DB  2E0E              bra.b   loc_FFF187E9  ; XREF OUT: 0xFFF187E9:loc_FFF187E9
loc_FFF187DD:
  ; XREF IN: 0xFFF187D4(Code_Near_Jump)
  FFF187DD  B35F              movu.b  0Dh[r5], r7
  FFF187DF  F55009            btst    #0, 9[r5].b
  FFF187E2  FCDB52            scgeu.l r5
  FFF187E5  EF58              mov.l   r5, r8
  FFF187E7  6626              mov.l   #2, r6
loc_FFF187E9:
  ; XREF IN: 0xFFF1877A(Code_Near_Jump), 0xFFF18787(Code_Near_Jump), 0xFFF18792(Code_Near_Jump), 0xFFF1879A(Code_Near_Jump), 0xFFF187C5(Code_Near_Jump), 0xFFF187D5(Code_Near_Jump), 0xFFF187DB(Code_Near_Jump)
  FFF187E9  6601              mov.l   #0, r1
  FFF187EB  053FB002          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF187EF  6101              cmp     #0, r1
  FFF187F1  2159              bne.b   loc_FFF1884A  ; XREF OUT: 0xFFF1884A:loc_FFF1884A
  FFF187F3  FB4234BF0000      mov.l   #byte_BF34, r4  ; XREF OUT: 0x0000BF34:byte_BF34
  FFF187F9  5845              movu.b  [r4], r5
  FFF187FB  6105              cmp     #0, r5
  FFF187FD  17                beq.s   loc_FFF18804  ; XREF OUT: 0xFFF18804:loc_FFF18804
  FFF187FE  B0C5              movu.b  2[r4], r5
  FFF18800  6105              cmp     #0, r5
  FFF18802  2148              bne.b   loc_FFF1884A  ; XREF OUT: 0xFFF1884A:loc_FFF1884A
loc_FFF18804:
  ; XREF IN: 0xFFF187FD(Code_Near_Jump)
  FFF18804  6116              cmp     #1, r6
  FFF18806  211D              bne.b   loc_FFF18823  ; XREF OUT: 0xFFF18823:loc_FFF18823
  FFF18808  05391002          bsr.a   sub_FFF39841  ; XREF OUT: 0xFFF39841:sub_FFF39841
  FFF1880C  FB52F685F8FF      mov.l   #unk_FFF885F6, r5  ; XREF OUT: 0xFFF885F6:unk_FFF885F6
  FFF18812  FB4238AA0000      mov.l   #byte_AA38, r4  ; XREF OUT: 0x0000AA38:byte_AA38
  FFF18818  FED751            movu.w  [r7, r5], r1
  FFF1881B  5842              movu.b  [r4], r2
  FFF1881D  05EE7E02          bsr.a   sub_FFF4070B  ; XREF OUT: 0xFFF4070B:sub_FFF4070B
  FFF18821  2E39              bra.b   loc_FFF1885A  ; XREF OUT: 0xFFF1885A:loc_FFF1885A
loc_FFF18823:
  ; XREF IN: 0xFFF18806(Code_Near_Jump)
  FFF18823  6126              cmp     #2, r6
  FFF18825  211F              bne.b   loc_FFF18844  ; XREF OUT: 0xFFF18844:loc_FFF18844
  FFF18827  051A1002          bsr.a   sub_FFF39841  ; XREF OUT: 0xFFF39841:sub_FFF39841
  FFF1882B  FB527C86F8FF      mov.l   #unk_FFF8867C, r5  ; XREF OUT: 0xFFF8867C:unk_FFF8867C
  FFF18831  FB4238AA0000      mov.l   #byte_AA38, r4  ; XREF OUT: 0x0000AA38:byte_AA38
  FFF18837  FED751            movu.w  [r7, r5], r1
  FFF1883A  5843              movu.b  [r4], r3
  FFF1883C  5B82              movu.b  r8, r2
  FFF1883E  05EE7E02          bsr.a   sub_FFF4072C  ; XREF OUT: 0xFFF4072C:sub_FFF4072C
  FFF18842  2E18              bra.b   loc_FFF1885A  ; XREF OUT: 0xFFF1885A:loc_FFF1885A
loc_FFF18844:
  ; XREF IN: 0xFFF18825(Code_Near_Jump)
  FFF18844  05177F02          bsr.a   sub_FFF4075B  ; XREF OUT: 0xFFF4075B:sub_FFF4075B
  FFF18848  2E12              bra.b   loc_FFF1885A  ; XREF OUT: 0xFFF1885A:loc_FFF1885A
loc_FFF1884A:
  ; XREF IN: 0xFFF187F1(Code_Near_Jump), 0xFFF18802(Code_Near_Jump)
  FFF1884A  05F70F02          bsr.a   sub_FFF39841  ; XREF OUT: 0xFFF39841:sub_FFF39841
  FFF1884E  FB4238AA0000      mov.l   #byte_AA38, r4  ; XREF OUT: 0x0000AA38:byte_AA38
  FFF18854  5841              movu.b  [r4], r1
  FFF18856  05137F02          bsr.a   sub_FFF40769  ; XREF OUT: 0xFFF40769:sub_FFF40769
loc_FFF1885A:
  ; XREF IN: 0xFFF18821(Code_Near_Jump), 0xFFF18842(Code_Near_Jump), 0xFFF18848(Code_Near_Jump)
  FFF1885A  FB4238AA0000      mov.l   #byte_AA38, r4  ; XREF OUT: 0x0000AA38:byte_AA38
  FFF18860  F84400            mov.b   #0, [r4]
  FFF18863  3F6803            rtsd    #0Ch, r6-r8
