; ============================================================================
; Function: sub_FFF020A0
; Address:  0xFFF020A0 - 0xFFF0213E (size=158 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF1753A (sub_FFF1753A) [Code_Near_Call]
;   <- 0xFFF17545 (sub_FFF1753A) [Code_Near_Call]
;   <- 0xFFF1755A (sub_FFF1754D) [Code_Near_Call]
;   <- 0xFFF175BB (sub_FFF175AE) [Code_Near_Call]
;   <- 0xFFF175DA (sub_FFF175AE) [Code_Near_Call]
; ============================================================================

sub_FFF020A0:
  ; XREF IN: 0xFFF1753A(Code_Near_Call), 0xFFF17545(Code_Near_Call), 0xFFF1755A(Code_Near_Call), 0xFFF175BB(Code_Near_Call), 0xFFF175DA(Code_Near_Call)
  FFF020A0  6E25              pushm   r2-r5
  FFF020A2  FB4E30C008        mov.l   #byte_8C030, r4  ; XREF OUT: 0x0008C030:byte_8C030
  FFF020A7  5845              movu.b  [r4], r5
  FFF020A9  FB2E10C008        mov.l   #byte_8C010, r2  ; XREF OUT: 0x0008C010:byte_8C010
  FFF020AE  5823              movu.b  [r2], r3
  FFF020B0  03                nop
  FFF020B1  03                nop
  FFF020B2  03                nop
  FFF020B3  03                nop
  FFF020B4  03                nop
  FFF020B5  03                nop
  FFF020B6  03                nop
  FFF020B7  03                nop
  FFF020B8  03                nop
  FFF020B9  03                nop
  FFF020BA  03                nop
  FFF020BB  03                nop
  FFF020BC  03                nop
  FFF020BD  03                nop
  FFF020BE  03                nop
  FFF020BF  03                nop
  FFF020C0  03                nop
  FFF020C1  03                nop
  FFF020C2  03                nop
  FFF020C3  03                nop
  FFF020C4  03                nop
  FFF020C5  03                nop
  FFF020C6  03                nop
  FFF020C7  03                nop
  FFF020C8  03                nop
  FFF020C9  03                nop
  FFF020CA  03                nop
  FFF020CB  03                nop
  FFF020CC  03                nop
  FFF020CD  03                nop
  FFF020CE  03                nop
  FFF020CF  03                nop
  FFF020D0  03                nop
  FFF020D1  03                nop
  FFF020D2  03                nop
  FFF020D3  03                nop
  FFF020D4  03                nop
  FFF020D5  03                nop
  FFF020D6  03                nop
  FFF020D7  03                nop
  FFF020D8  03                nop
  FFF020D9  03                nop
  FFF020DA  03                nop
  FFF020DB  03                nop
  FFF020DC  03                nop
  FFF020DD  03                nop
  FFF020DE  03                nop
  FFF020DF  03                nop
  FFF020E0  03                nop
  FFF020E1  03                nop
  FFF020E2  03                nop
  FFF020E3  03                nop
  FFF020E4  03                nop
  FFF020E5  03                nop
  FFF020E6  03                nop
  FFF020E7  03                nop
  FFF020E8  03                nop
  FFF020E9  03                nop
  FFF020EA  03                nop
  FFF020EB  7865              bset    #6, r5
  FFF020ED  C345              mov.b   r5, [r4]
  FFF020EF  03                nop
  FFF020F0  03                nop
  FFF020F1  03                nop
  FFF020F2  03                nop
  FFF020F3  03                nop
  FFF020F4  03                nop
  FFF020F5  03                nop
  FFF020F6  03                nop
  FFF020F7  03                nop
  FFF020F8  03                nop
  FFF020F9  03                nop
  FFF020FA  03                nop
  FFF020FB  03                nop
  FFF020FC  03                nop
  FFF020FD  03                nop
  FFF020FE  03                nop
  FFF020FF  03                nop
  FFF02100  03                nop
  FFF02101  03                nop
  FFF02102  03                nop
  FFF02103  03                nop
  FFF02104  03                nop
  FFF02105  03                nop
  FFF02106  03                nop
  FFF02107  03                nop
  FFF02108  03                nop
  FFF02109  03                nop
  FFF0210A  03                nop
  FFF0210B  03                nop
  FFF0210C  03                nop
  FFF0210D  03                nop
  FFF0210E  7A75              bclr    #7, r5
  FFF02110  C345              mov.b   r5, [r4]
  FFF02112  7873              bset    #7, r3
  FFF02114  C323              mov.b   r3, [r2]
  FFF02116  03                nop
  FFF02117  03                nop
  FFF02118  03                nop
  FFF02119  03                nop
  FFF0211A  03                nop
  FFF0211B  03                nop
  FFF0211C  03                nop
  FFF0211D  03                nop
  FFF0211E  03                nop
  FFF0211F  03                nop
  FFF02120  03                nop
  FFF02121  03                nop
  FFF02122  03                nop
  FFF02123  03                nop
  FFF02124  03                nop
  FFF02125  03                nop
  FFF02126  03                nop
  FFF02127  03                nop
  FFF02128  03                nop
  FFF02129  03                nop
  FFF0212A  03                nop
  FFF0212B  03                nop
  FFF0212C  03                nop
  FFF0212D  03                nop
  FFF0212E  03                nop
  FFF0212F  03                nop
  FFF02130  03                nop
  FFF02131  03                nop
  FFF02132  03                nop
  FFF02133  03                nop
  FFF02134  03                nop
  FFF02135  03                nop
  FFF02136  03                nop
  FFF02137  7A65              bclr    #6, r5
  FFF02139  C345              mov.b   r5, [r4]
  FFF0213B  6F25              popm    r2-r5
  FFF0213D  02                rts
