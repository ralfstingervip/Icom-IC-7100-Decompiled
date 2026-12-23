; ============================================================================
; Function: sub_FFF5F6C0
; Address:  0xFFF5F6C0 - 0xFFF5F78C (size=204 bytes, chunks=1)
; Callees (32):
;   -> 0xFFF5F54E (sub_FFF5F54E) [Code_Near_Call]
;   -> 0xFFF5DB4D (sub_FFF5DB4D) [Code_Near_Call]
;   -> 0xFFF5E035 (sub_FFF5E035) [Code_Near_Call]
;   -> 0xFFF5E008 (sub_FFF5E008) [Code_Near_Call]
;   -> 0xFFF5DFAA (sub_FFF5DFAA) [Code_Near_Call]
;   -> 0xFFF5D853 (sub_FFF5D853) [Code_Near_Call]
;   -> 0xFFF5D840 (sub_FFF5D840) [Code_Near_Call]
;   -> 0xFFF5F656 (sub_FFF5F656) [Code_Near_Call]
;   -> 0xFFF5F62D (sub_FFF5F62D) [Code_Near_Call]
;   -> 0xFFF5F61A (sub_FFF5F61A) [Code_Near_Call]
;   -> 0xFFF5F5F1 (sub_FFF5F5F1) [Code_Near_Call]
;   -> 0xFFF5F5C8 (sub_FFF5F5C8) [Code_Near_Call]
;   -> 0xFFF5F58E (sub_FFF5F58E) [Code_Near_Call]
;   -> 0xFFF5F562 (sub_FFF5F562) [Code_Near_Call]
;   -> 0xFFF5E7DB (sub_FFF5E7DB) [Code_Near_Call]
;   -> 0xFFF5F525 (sub_FFF5F525) [Code_Near_Call]
;   -> 0xFFF5D14A (sub_FFF5D14A) [Code_Near_Call]
;   -> 0xFFF5D118 (sub_FFF5D118) [Code_Near_Call]
;   -> 0xFFF5F3E3 (sub_FFF5F3E3) [Code_Near_Call]
;   -> 0xFFF5F3B9 (sub_FFF5F3B9) [Code_Near_Call]
;   -> 0xFFF5E772 (sub_FFF5E772) [Code_Near_Call]
;   -> 0xFFF5F6A3 (sub_FFF5F679) [Code_Near_Jump]
;   -> 0xFFF5F2D9 (sub_FFF5F2D9) [Code_Near_Call]
;   -> 0xFFF5EED2 (sub_FFF5EED2) [Code_Near_Call]
;   -> 0xFFF5D5D6 (sub_FFF5D5D6) [Code_Near_Call]
;   -> 0xFFF5E825 (sub_FFF5E825) [Code_Near_Call]
;   -> 0xFFF5EE5C (sub_FFF5EE5C) [Code_Near_Call]
;   -> 0xFFF5E95A (sub_FFF5E95A) [Code_Near_Call]
;   -> 0xFFF5E93F (sub_FFF5E93F) [Code_Near_Call]
;   -> 0xFFF5E8ED (sub_FFF5E8ED) [Code_Near_Call]
;   -> 0xFFF5E91A (sub_FFF5E91A) [Code_Near_Call]
;   -> 0xFFF5F6A6 (sub_FFF5F679) [Code_Near_Jump]
; ============================================================================

sub_FFF5F6C0:
  FFF5F6C0  FBE2B8140000      mov.l   #byte_14B8, r14  ; XREF OUT: 0x000014B8:byte_14B8
  FFF5F6C6  ECE2              mov.l   [r14], r2
  FFF5F6C8  EF61              mov.l   r6, r1
  FFF5F6CA  3984FE            bsr.w   sub_FFF5F54E  ; XREF OUT: 0xFFF5F54E:sub_FFF5F54E
  FFF5F6CD  38A700            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6D0  397DE4            bsr.w   sub_FFF5DB4D  ; XREF OUT: 0xFFF5DB4D:sub_FFF5DB4D
  FFF5F6D3  38A100            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6D6  395FE9            bsr.w   sub_FFF5E035  ; XREF OUT: 0xFFF5E035:sub_FFF5E035
  FFF5F6D9  389B00            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6DC  392CE9            bsr.w   sub_FFF5E008  ; XREF OUT: 0xFFF5E008:sub_FFF5E008
  FFF5F6DF  389500            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6E2  39C8E8            bsr.w   sub_FFF5DFAA  ; XREF OUT: 0xFFF5DFAA:sub_FFF5DFAA
  FFF5F6E5  388F00            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6E8  396BE1            bsr.w   sub_FFF5D853  ; XREF OUT: 0xFFF5D853:sub_FFF5D853
  FFF5F6EB  388900            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6EE  3952E1            bsr.w   sub_FFF5D840  ; XREF OUT: 0xFFF5D840:sub_FFF5D840
  FFF5F6F1  388300            bra.w   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6F4  3962FF            bsr.w   sub_FFF5F656  ; XREF OUT: 0xFFF5F656:sub_FFF5F656
  FFF5F6F7  2E7D              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6F9  3934FF            bsr.w   sub_FFF5F62D  ; XREF OUT: 0xFFF5F62D:sub_FFF5F62D
  FFF5F6FC  2E78              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F6FE  391CFF            bsr.w   sub_FFF5F61A  ; XREF OUT: 0xFFF5F61A:sub_FFF5F61A
  FFF5F701  2E73              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F703  39EEFE            bsr.w   sub_FFF5F5F1  ; XREF OUT: 0xFFF5F5F1:sub_FFF5F5F1
  FFF5F706  2E6E              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F708  39C0FE            bsr.w   sub_FFF5F5C8  ; XREF OUT: 0xFFF5F5C8:sub_FFF5F5C8
  FFF5F70B  2E69              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F70D  3981FE            bsr.w   sub_FFF5F58E  ; XREF OUT: 0xFFF5F58E:sub_FFF5F58E
  FFF5F710  2E64              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F712  3950FE            bsr.w   sub_FFF5F562  ; XREF OUT: 0xFFF5F562:sub_FFF5F562
  FFF5F715  2E5F              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F717  39C4F0            bsr.w   sub_FFF5E7DB  ; XREF OUT: 0xFFF5E7DB:sub_FFF5E7DB
  FFF5F71A  2E5A              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F71C  EF61              mov.l   r6, r1
  FFF5F71E  3907FE            bsr.w   sub_FFF5F525  ; XREF OUT: 0xFFF5F525:sub_FFF5F525
  FFF5F721  2E53              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F723  EF61              mov.l   r6, r1
  FFF5F725  3925DA            bsr.w   sub_FFF5D14A  ; XREF OUT: 0xFFF5D14A:sub_FFF5D14A
  FFF5F728  2E4C              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F72A  EF61              mov.l   r6, r1
  FFF5F72C  39ECD9            bsr.w   sub_FFF5D118  ; XREF OUT: 0xFFF5D118:sub_FFF5D118
  FFF5F72F  2E45              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F731  39B2FC            bsr.w   sub_FFF5F3E3  ; XREF OUT: 0xFFF5F3E3:sub_FFF5F3E3
  FFF5F734  2E40              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F736  3983FC            bsr.w   sub_FFF5F3B9  ; XREF OUT: 0xFFF5F3B9:sub_FFF5F3B9
  FFF5F739  2E3B              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F73B  3937F0            bsr.w   sub_FFF5E772  ; XREF OUT: 0xFFF5E772:sub_FFF5E772
  FFF5F73E  3865FF            bra.w   def_FFF5F6BE; jumptable FFF5F6BE default case  ; XREF OUT: 0xFFF5F6A3:def_FFF5F6BE
  FFF5F741  3998FB            bsr.w   sub_FFF5F2D9  ; XREF OUT: 0xFFF5F2D9:sub_FFF5F2D9
  FFF5F744  2E30              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F746  398CF7            bsr.w   sub_FFF5EED2  ; XREF OUT: 0xFFF5EED2:sub_FFF5EED2
  FFF5F749  2E2B              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F74B  398BDE            bsr.w   sub_FFF5D5D6  ; XREF OUT: 0xFFF5D5D6:sub_FFF5D5D6
  FFF5F74E  2E26              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F750  39D5F0            bsr.w   sub_FFF5E825  ; XREF OUT: 0xFFF5E825:sub_FFF5E825
  FFF5F753  2E21              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F755  3907F7            bsr.w   sub_FFF5EE5C  ; XREF OUT: 0xFFF5EE5C:sub_FFF5EE5C
  FFF5F758  2E1C              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F75A  3900F2            bsr.w   sub_FFF5E95A  ; XREF OUT: 0xFFF5E95A:sub_FFF5E95A
  FFF5F75D  2E17              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F75F  39E0F1            bsr.w   sub_FFF5E93F  ; XREF OUT: 0xFFF5E93F:sub_FFF5E93F
  FFF5F762  2E12              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F764  3989F1            bsr.w   sub_FFF5E8ED  ; XREF OUT: 0xFFF5E8ED:sub_FFF5E8ED
  FFF5F767  2E0D              bra.b   loc_FFF5F774  ; XREF OUT: 0xFFF5F774:loc_FFF5F774
  FFF5F769  FB3223160100      mov.l   #byte_11623, r3  ; XREF OUT: 0x00011623:byte_11623
  FFF5F76F  5831              movu.b  [r3], r1
  FFF5F771  39A9F1            bsr.w   sub_FFF5E91A  ; XREF OUT: 0xFFF5E91A:sub_FFF5E91A
loc_FFF5F774:
  ; XREF IN: 0xFFF5F6CD(Code_Near_Jump), 0xFFF5F6D3(Code_Near_Jump), 0xFFF5F6D9(Code_Near_Jump), 0xFFF5F6DF(Code_Near_Jump), 0xFFF5F6E5(Code_Near_Jump), 0xFFF5F6EB(Code_Near_Jump), 0xFFF5F6F1(Code_Near_Jump), 0xFFF5F6F7(Code_Near_Jump), ... (+20)
  FFF5F774  6101              cmp     #0, r1
  FFF5F776  3A2DFF            beq.w   def_FFF5F6BE; jumptable FFF5F6BE default case  ; XREF OUT: 0xFFF5F6A3:def_FFF5F6BE
  FFF5F779  6111              cmp     #1, r1
  FFF5F77B  3A28FF            beq.w   def_FFF5F6BE; jumptable FFF5F6BE default case  ; XREF OUT: 0xFFF5F6A3:def_FFF5F6BE
  FFF5F77E  FBF222160100      mov.l   #byte_11622, r15  ; XREF OUT: 0x00011622:byte_11622
  FFF5F784  C3F1              mov.b   r1, [r15]
  FFF5F786  F874FF            mov.b   #-1, [r7]
  FFF5F789  381DFF            bra.w   loc_FFF5F6A6  ; XREF OUT: 0xFFF5F6A6:loc_FFF5F6A6
