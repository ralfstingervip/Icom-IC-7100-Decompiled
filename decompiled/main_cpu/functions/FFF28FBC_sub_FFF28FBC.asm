; ============================================================================
; Function: sub_FFF28FBC
; Address:  0xFFF28FBC - 0xFFF29139 (size=381 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C150 (sub_FFF1C0A5) [Code_Near_Call]
; Callees (64):
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF4E661 (sub_FFF4E661) [Code_Near_Call]
;   -> 0xFFF17632 (sub_FFF17632) [Code_Near_Call]
;   -> 0xFFF17626 (sub_FFF17626) [Code_Near_Call]
;   -> 0xFFF138AF (sub_FFF138AF) [Code_Near_Call]
;   -> 0xFFF34AA5 (sub_FFF34AA5) [Code_Near_Call]
;   -> 0xFFF238F8 (sub_FFF238F8) [Code_Near_Call]
;   -> 0xFFF1763A (sub_FFF1763A) [Code_Near_Call]
;   -> 0xFFF20C9D (sub_FFF20C9D) [Code_Near_Call]
;   -> 0xFFF17D3C (sub_FFF17D3C) [Code_Near_Call]
;   -> 0xFFF17D5D (sub_FFF17D5D) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Call]
;   -> 0xFFF140A9 (sub_FFF140A9) [Code_Near_Call]
;   -> 0xFFF426DA (sub_FFF426DA) [Code_Near_Call]
;   -> 0xFFF4265D (sub_FFF4265D) [Code_Near_Call]
;   -> 0xFFF3ACD7 (sub_FFF3ACD7) [Code_Near_Call]
;   -> 0xFFF0EBF4 (sub_FFF0EBF4) [Code_Near_Call]
;   -> 0xFFF3DA0B (sub_FFF3DA0B) [Code_Near_Call]
;   -> 0xFFF4075B (sub_FFF4075B) [Code_Near_Call]
;   -> 0xFFF1D3C9 (sub_FFF1D3C9) [Code_Near_Call]
;   -> 0xFFF43283 (sub_FFF43283) [Code_Near_Call]
;   -> 0xFFF1DECF (sub_FFF1DECF) [Code_Near_Call]
;   -> 0xFFF0C94B (sub_FFF0C94B) [Code_Near_Call]
;   -> 0xFFF50579 (sub_FFF50579) [Code_Near_Call]
;   -> 0xFFF4184B (sub_FFF4184B) [Code_Near_Call]
;   -> 0xFFF18F4B (sub_FFF18F4B) [Code_Near_Call]
;   -> 0xFFF05C1A (sub_FFF05C0F) [Code_Near_Call]
;   -> 0xFFF3D6F5 (sub_FFF3D6F5) [Code_Near_Call]
;   -> 0xFFF19636 (sub_FFF19636) [Code_Near_Call]
;   -> 0xFFF1987A (sub_FFF1987A) [Code_Near_Call]
;   -> 0xFFF35D6D (sub_FFF35D6D) [Code_Near_Call]
;   -> 0xFFF1268F (sub_FFF1268F) [Code_Near_Call]
;   -> 0xFFF19765 (sub_FFF19765) [Code_Near_Call]
;   -> 0xFFF4EBC0 (sub_FFF4EBC0) [Code_Near_Call]
;   -> 0xFFF458BE (sub_FFF458BE) [Code_Near_Call]
;   -> 0xFFF4577C (sub_FFF4577C) [Code_Near_Call]
;   -> 0xFFF43DFA (sub_FFF43DFA) [Code_Near_Call]
;   -> 0xFFF43F71 (sub_FFF43F71) [Code_Near_Call]
;   -> 0xFFF44187 (sub_FFF44187) [Code_Near_Call]
;   -> 0xFFF441E1 (sub_FFF441E1) [Code_Near_Call]
;   -> 0xFFF44211 (sub_FFF44211) [Code_Near_Call]
;   -> 0xFFF44368 (sub_FFF44368) [Code_Near_Call]
;   -> 0xFFF442C2 (sub_FFF442C2) [Code_Near_Call]
;   -> 0xFFF43DEA (sub_FFF43DEA) [Code_Near_Call]
;   -> 0xFFF46159 (sub_FFF46159) [Code_Near_Call]
;   -> 0xFFF47B13 (sub_FFF47B13) [Code_Near_Call]
;   -> 0xFFF4E683 (sub_FFF4E683) [Code_Near_Call]
;   -> 0xFFF45E82 (sub_FFF45E82) [Code_Near_Call]
;   -> 0xFFF1832D (sub_FFF1832D) [Code_Near_Call]
;   -> 0xFFF363A5 (sub_FFF363A5) [Code_Near_Call]
;   ... (14 more callees)
; ============================================================================

sub_FFF28FBC:
  ; XREF IN: 0xFFF1C150(Code_Near_Call)
  FFF28FBC  7EA6              push.l  r6
  FFF28FBE  05BF31FE          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF28FC2  6121              cmp     #2, r1
  FFF28FC4  1A                bne.s   loc_FFF28FCE  ; XREF OUT: 0xFFF28FCE:loc_FFF28FCE
  FFF28FC5  059C5602          bsr.a   sub_FFF4E661  ; XREF OUT: 0xFFF4E661:sub_FFF4E661
  FFF28FC9  0569E6FE          bsr.a   sub_FFF17632  ; XREF OUT: 0xFFF17632:sub_FFF17632
  FFF28FCD  0D                bra.s   loc_FFF28FD2  ; XREF OUT: 0xFFF28FD2:loc_FFF28FD2
loc_FFF28FCE:
  ; XREF IN: 0xFFF28FC4(Code_Near_Jump)
  FFF28FCE  0558E6FE          bsr.a   sub_FFF17626  ; XREF OUT: 0xFFF17626:sub_FFF17626
loc_FFF28FD2:
  ; XREF IN: 0xFFF28FCD(Code_Near_Jump)
  FFF28FD2  FB528C070000      mov.l   #byte_78C, r5  ; XREF OUT: 0x0000078C:byte_78C
  FFF28FD8  F15A01            bclr    #2, 1[r5].b
  FFF28FDB  F05B              bclr    #3, [r5].b
  FFF28FDD  F15C01            bclr    #4, 1[r5].b
  FFF28FE0  FB52F0B10000      mov.l   #byte_B1F0, r5  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF28FE6  F15D02            bclr    #5, 2[r5].b
  FFF28FE9  6601              mov.l   #0, r1
  FFF28FEB  05C4A8FE          bsr.a   sub_FFF138AF  ; XREF OUT: 0xFFF138AF:sub_FFF138AF
  FFF28FEF  FB5280B90000      mov.l   #byte_B980, r5  ; XREF OUT: 0x0000B980:byte_B980
  FFF28FF5  F054              bset    #4, [r5].b
  FFF28FF7  05AEBA00          bsr.a   sub_FFF34AA5  ; XREF OUT: 0xFFF34AA5:sub_FFF34AA5
  FFF28FFB  05FDA8FF          bsr.a   sub_FFF238F8  ; XREF OUT: 0xFFF238F8:sub_FFF238F8
  FFF28FFF  6601              mov.l   #0, r1
  FFF29001  0539E6FE          bsr.a   sub_FFF1763A  ; XREF OUT: 0xFFF1763A:sub_FFF1763A
  FFF29005  6601              mov.l   #0, r1
  FFF29007  05967CFF          bsr.a   sub_FFF20C9D  ; XREF OUT: 0xFFF20C9D:sub_FFF20C9D
  FFF2900B  0531EDFE          bsr.a   sub_FFF17D3C  ; XREF OUT: 0xFFF17D3C:sub_FFF17D3C
  FFF2900F  054EEDFE          bsr.a   sub_FFF17D5D  ; XREF OUT: 0xFFF17D5D:sub_FFF17D5D
  FFF29013  05E3F803          bsr.a   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
  FFF29017  0592B0FE          bsr.a   sub_FFF140A9  ; XREF OUT: 0xFFF140A9:sub_FFF140A9
  FFF2901B  6605              mov.l   #0, r5
  FFF2901D  FB427ADA0000      mov.l   #byte_DA7A, r4  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF29023  D345              mov.w   r5, [r4]
  FFF29025  FB427CDA0000      mov.l   #byte_DA7C, r4  ; XREF OUT: 0x0000DA7C:byte_DA7C
  FFF2902B  D345              mov.w   r5, [r4]
  FFF2902D  05AD9601          bsr.a   sub_FFF426DA  ; XREF OUT: 0xFFF426DA:sub_FFF426DA
  FFF29031  052C9601          bsr.a   sub_FFF4265D  ; XREF OUT: 0xFFF4265D:sub_FFF4265D
  FFF29035  05A21C01          bsr.a   sub_FFF3ACD7  ; XREF OUT: 0xFFF3ACD7:sub_FFF3ACD7
  FFF29039  05BB5BFE          bsr.a   sub_FFF0EBF4  ; XREF OUT: 0xFFF0EBF4:sub_FFF0EBF4
  FFF2903D  05CE4901          bsr.a   sub_FFF3DA0B  ; XREF OUT: 0xFFF3DA0B:sub_FFF3DA0B
  FFF29041  051A7701          bsr.a   sub_FFF4075B  ; XREF OUT: 0xFFF4075B:sub_FFF4075B
  FFF29045  058443FF          bsr.a   sub_FFF1D3C9  ; XREF OUT: 0xFFF1D3C9:sub_FFF1D3C9
  FFF29049  FB6206D90000      mov.l   #byte_D906, r6  ; XREF OUT: 0x0000D906:byte_D906
  FFF2904F  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF29055  F06F              bclr    #7, [r6].b
  FFF29057  F055              bset    #5, [r5].b
  FFF29059  F06E              bclr    #6, [r6].b
loc_FFF2905B:
  ; XREF IN: 0xFFF2912D(Code_Near_Jump), 0xFFF29133(Code_Near_Jump)
  FFF2905B  0528A201          bsr.a   sub_FFF43283  ; XREF OUT: 0xFFF43283:sub_FFF43283
  FFF2905F  05704EFF          bsr.a   sub_FFF1DECF  ; XREF OUT: 0xFFF1DECF:sub_FFF1DECF
  FFF29063  05E838FE          bsr.a   sub_FFF0C94B  ; XREF OUT: 0xFFF0C94B:sub_FFF0C94B
  FFF29067  05127502          bsr.a   sub_FFF50579  ; XREF OUT: 0xFFF50579:sub_FFF50579
  FFF2906B  05E08701          bsr.a   sub_FFF4184B  ; XREF OUT: 0xFFF4184B:sub_FFF4184B
  FFF2906F  05DCFEFE          bsr.a   sub_FFF18F4B  ; XREF OUT: 0xFFF18F4B:sub_FFF18F4B
  FFF29073  05A7CBFD          bsr.a   loc_FFF05C1A  ; XREF OUT: 0xFFF05C1A:loc_FFF05C1A
  FFF29077  057E4601          bsr.a   sub_FFF3D6F5  ; XREF OUT: 0xFFF3D6F5:sub_FFF3D6F5
  FFF2907B  05BB05FF          bsr.a   sub_FFF19636  ; XREF OUT: 0xFFF19636:sub_FFF19636
  FFF2907F  05FB07FF          bsr.a   sub_FFF1987A  ; XREF OUT: 0xFFF1987A:sub_FFF1987A
  FFF29083  05EACC00          bsr.a   sub_FFF35D6D  ; XREF OUT: 0xFFF35D6D:sub_FFF35D6D
  FFF29087  050896FE          bsr.a   sub_FFF1268F  ; XREF OUT: 0xFFF1268F:sub_FFF1268F
  FFF2908B  05DA06FF          bsr.a   sub_FFF19765  ; XREF OUT: 0xFFF19765:sub_FFF19765
  FFF2908F  05315B02          bsr.a   sub_FFF4EBC0  ; XREF OUT: 0xFFF4EBC0:sub_FFF4EBC0
  FFF29093  052BC801          bsr.a   sub_FFF458BE  ; XREF OUT: 0xFFF458BE:sub_FFF458BE
  FFF29097  05E5C601          bsr.a   sub_FFF4577C  ; XREF OUT: 0xFFF4577C:sub_FFF4577C
  FFF2909B  055FAD01          bsr.a   sub_FFF43DFA  ; XREF OUT: 0xFFF43DFA:sub_FFF43DFA
  FFF2909F  05D2AE01          bsr.a   sub_FFF43F71  ; XREF OUT: 0xFFF43F71:sub_FFF43F71
  FFF290A3  05E4B001          bsr.a   sub_FFF44187  ; XREF OUT: 0xFFF44187:sub_FFF44187
  FFF290A7  053AB101          bsr.a   sub_FFF441E1  ; XREF OUT: 0xFFF441E1:sub_FFF441E1
  FFF290AB  0566B101          bsr.a   sub_FFF44211  ; XREF OUT: 0xFFF44211:sub_FFF44211
  FFF290AF  05B9B201          bsr.a   sub_FFF44368  ; XREF OUT: 0xFFF44368:sub_FFF44368
  FFF290B3  050FB201          bsr.a   sub_FFF442C2  ; XREF OUT: 0xFFF442C2:sub_FFF442C2
  FFF290B7  0533AD01          bsr.a   sub_FFF43DEA  ; XREF OUT: 0xFFF43DEA:sub_FFF43DEA
  FFF290BB  059ED001          bsr.a   sub_FFF46159  ; XREF OUT: 0xFFF46159:sub_FFF46159
  FFF290BF  0554EA01          bsr.a   sub_FFF47B13  ; XREF OUT: 0xFFF47B13:sub_FFF47B13
  FFF290C3  05C05502          bsr.a   sub_FFF4E683  ; XREF OUT: 0xFFF4E683:sub_FFF4E683
  FFF290C7  05BBCD01          bsr.a   sub_FFF45E82  ; XREF OUT: 0xFFF45E82:sub_FFF45E82
  FFF290CB  0562F2FE          bsr.a   sub_FFF1832D  ; XREF OUT: 0xFFF1832D:sub_FFF1832D
  FFF290CF  6601              mov.l   #0, r1
  FFF290D1  05D4D200          bsr.a   sub_FFF363A5  ; XREF OUT: 0xFFF363A5:sub_FFF363A5
  FFF290D5  05CD03FF          bsr.a   sub_FFF194A2  ; XREF OUT: 0xFFF194A2:sub_FFF194A2
  FFF290D9  051700FF          bsr.a   sub_FFF190F0  ; XREF OUT: 0xFFF190F0:sub_FFF190F0
  FFF290DD  050303FF          bsr.a   sub_FFF193E0  ; XREF OUT: 0xFFF193E0:sub_FFF193E0
  FFF290E1  05EA05FF          bsr.a   sub_FFF196CB  ; XREF OUT: 0xFFF196CB:sub_FFF196CB
  FFF290E5  0587A5FE          bsr.a   sub_FFF1366C  ; XREF OUT: 0xFFF1366C:sub_FFF1366C
  FFF290E9  05BA4D01          bsr.a   sub_FFF3DEA3  ; XREF OUT: 0xFFF3DEA3:sub_FFF3DEA3
  FFF290ED  05B2BAFF          bsr.a   sub_FFF24B9F  ; XREF OUT: 0xFFF24B9F:sub_FFF24B9F
  FFF290F1  05F2BEFF          bsr.a   sub_FFF24FE3  ; XREF OUT: 0xFFF24FE3:sub_FFF24FE3
  FFF290F5  0506B6FF          bsr.a   sub_FFF246FB  ; XREF OUT: 0xFFF246FB:sub_FFF246FB
  FFF290F9  056B9E01          bsr.a   sub_FFF42F64  ; XREF OUT: 0xFFF42F64:sub_FFF42F64
  FFF290FD  0501BD03          bsr.a   sub_FFF64DFE  ; XREF OUT: 0xFFF64DFE:sub_FFF64DFE
  FFF29101  05B91104          bsr.a   sub_FFF6A2BA  ; XREF OUT: 0xFFF6A2BA:sub_FFF6A2BA
  FFF29105  F467              btst    #7, [r6].b
  FFF29107  212F              bne.b   loc_FFF29136  ; XREF OUT: 0xFFF29136:loc_FFF29136
  FFF29109  FB5206D90000      mov.l   #byte_D906, r5  ; XREF OUT: 0x0000D906:byte_D906
  FFF2910F  F456              btst    #6, [r5].b
  FFF29111  2125              bne.b   loc_FFF29136  ; XREF OUT: 0xFFF29136:loc_FFF29136
  FFF29113  6601              mov.l   #0, r1
  FFF29115  0595B3FF          bsr.a   sub_FFF244AA  ; XREF OUT: 0xFFF244AA:sub_FFF244AA
  FFF29119  FB32B9D50000      mov.l   #byte_D5B9, r3  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF2911F  5834              movu.b  [r3], r4
  FFF29121  6104              cmp     #0, r4
  FFF29123  2113              bne.b   loc_FFF29136  ; XREF OUT: 0xFFF29136:loc_FFF29136
  FFF29125  FB4E03C008        mov.l   #byte_8C003, r4  ; XREF OUT: 0x0008C003:byte_8C003
  FFF2912A  F54440            btst    #4, 40h[r4].b
  FFF2912D  3B2EFF            bne.w   loc_FFF2905B  ; XREF OUT: 0xFFF2905B:loc_FFF2905B
  FFF29130  390900            bsr.w   sub_FFF29139  ; XREF OUT: 0xFFF29139:sub_FFF29139
  FFF29133  3828FF            bra.w   loc_FFF2905B  ; XREF OUT: 0xFFF2905B:loc_FFF2905B
loc_FFF29136:
  ; XREF IN: 0xFFF29107(Code_Near_Jump), 0xFFF29111(Code_Near_Jump), 0xFFF29123(Code_Near_Jump)
  FFF29136  3F6601            rtsd    #4, r6-r6
