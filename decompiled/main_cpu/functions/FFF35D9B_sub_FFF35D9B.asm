; ============================================================================
; Function: sub_FFF35D9B
; Address:  0xFFF35D9B - 0xFFF35F16 (size=379 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF35D7F (sub_FFF35D6D) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF4382A (sub_FFF4382A) [Code_Near_Call]
;   -> 0xFFF43A6F (sub_FFF43A6F) [Code_Near_Call]
;   -> 0xFFF0E49F (sub_FFF0E49F) [Code_Near_Call]
;   -> 0xFFF10C0D (sub_FFF10C0D) [Code_Near_Call]
;   -> 0xFFF2165E (sub_FFF2165E) [Code_Near_Call]
;   -> 0xFFF3AF6F (sub_FFF3AF6F) [Code_Near_Call]
;   -> 0xFFF3AF15 (sub_FFF3AF15) [Code_Near_Call]
;   -> 0xFFF0E62F (sub_FFF0E62F) [Code_Near_Call]
;   -> 0xFFF4F318 (sub_FFF4F318) [Code_Near_Call]
;   -> 0xFFF4E840 (sub_FFF4E840) [Code_Near_Call]
;   -> 0xFFF445C9 (sub_FFF445C9) [Code_Near_Call]
; ============================================================================

sub_FFF35D9B:
  ; XREF IN: 0xFFF35D7F(Code_Near_Call)
  FFF35D9B  6E68              pushm   r6-r8
  FFF35D9D  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF35DA3  F457              btst    #7, [r5].b
  FFF35DA5  201B              beq.b   loc_FFF35DC0  ; XREF OUT: 0xFFF35DC0:loc_FFF35DC0
  FFF35DA7  6601              mov.l   #0, r1
  FFF35DA9  0581DA00          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF35DAD  6101              cmp     #0, r1
  FFF35DAF  2111              bne.b   loc_FFF35DC0  ; XREF OUT: 0xFFF35DC0:loc_FFF35DC0
  FFF35DB1  FB7274070000      mov.l   #byte_774, r7  ; XREF OUT: 0x00000774:byte_774
  FFF35DB7  F1750E            bset    #5, 0Eh[r7].b
  FFF35DBA  F17E0E            bclr    #6, 0Eh[r7].b
  FFF35DBD  383701            bra.w   loc_FFF35EF4  ; XREF OUT: 0xFFF35EF4:loc_FFF35EF4
loc_FFF35DC0:
  ; XREF IN: 0xFFF35DA5(Code_Near_Jump), 0xFFF35DAF(Code_Near_Jump)
  FFF35DC0  FB7274070000      mov.l   #byte_774, r7  ; XREF OUT: 0x00000774:byte_774
  FFF35DC6  F17D0E            bclr    #5, 0Eh[r7].b
  FFF35DC9  6601              mov.l   #0, r1
  FFF35DCB  055FDA00          bsr.a   sub_FFF4382A  ; XREF OUT: 0xFFF4382A:sub_FFF4382A
  FFF35DCF  6101              cmp     #0, r1
  FFF35DD1  201F              beq.b   loc_FFF35DF0  ; XREF OUT: 0xFFF35DF0:loc_FFF35DF0
  FFF35DD3  FB5282B90000      mov.l   #byte_B982, r5  ; XREF OUT: 0x0000B982:byte_B982
  FFF35DD9  5A53B305          movu.b  5B3h[r5], r3
  FFF35DDD  FB421476F8FF      mov.l   #unk_FFF87614, r4  ; XREF OUT: 0xFFF87614:unk_FFF87614
  FFF35DE3  FE6345            mov.l   [r3, r4], r5
  FFF35DE6  FB8274070000      mov.l   #byte_774, r8  ; XREF OUT: 0x00000774:byte_774
  FFF35DEC  E385              mov.l   r5, [r8]
  FFF35DEE  2E10              bra.b   loc_FFF35DFE  ; XREF OUT: 0xFFF35DFE:loc_FFF35DFE
loc_FFF35DF0:
  ; XREF IN: 0xFFF35DD1(Code_Near_Jump)
  FFF35DF0  FB424C080000      mov.l   #byte_84C, r4  ; XREF OUT: 0x0000084C:byte_84C
  FFF35DF6  FB8274070000      mov.l   #byte_774, r8  ; XREF OUT: 0x00000774:byte_774
  FFF35DFC  E048              mov.l   [r4], [r8]
loc_FFF35DFE:
  ; XREF IN: 0xFFF35DEE(Code_Near_Jump)
  FFF35DFE  0571DC00          bsr.a   sub_FFF43A6F  ; XREF OUT: 0xFFF43A6F:sub_FFF43A6F
  FFF35E02  059D86FD          bsr.a   sub_FFF0E49F  ; XREF OUT: 0xFFF0E49F:sub_FFF0E49F
  FFF35E06  C78104            mov.b   r1, 4[r8]
  FFF35E09  0504AEFD          bsr.a   sub_FFF10C0D  ; XREF OUT: 0xFFF10C0D:sub_FFF10C0D
  FFF35E0D  D78103            mov.w   r1, 6[r8]
  FFF35E10  054EB8FE          bsr.a   sub_FFF2165E  ; XREF OUT: 0xFFF2165E:sub_FFF2165E
  FFF35E14  FB42AC080000      mov.l   #byte_8AC, r4  ; XREF OUT: 0x000008AC:byte_8AC
  FFF35E1A  59454D            movu.b  4Dh[r4], r5
  FFF35E1D  7C01              btst    #0, r1
  FFF35E1F  FCF9720E          bmgeu   #6, 0Eh[r7].b
  FFF35E23  6105              cmp     #0, r5
  FFF35E25  2023              beq.b   loc_FFF35E48  ; XREF OUT: 0xFFF35E48:loc_FFF35E48
  FFF35E27  EC81              mov.l   [r8], r1
  FFF35E29  05465100          bsr.a   sub_FFF3AF6F  ; XREF OUT: 0xFFF3AF6F:sub_FFF3AF6F
  FFF35E2D  E381              mov.l   r1, [r8]
  FFF35E2F  F5760E            btst    #6, 0Eh[r7].b
  FFF35E32  FCDB22            scgeu.l r2
  FFF35E35  FB1274070000      mov.l   #byte_774, r1  ; XREF OUT: 0x00000774:byte_774
  FFF35E3B  05DA5000          bsr.a   sub_FFF3AF15  ; XREF OUT: 0xFFF3AF15:sub_FFF3AF15
  FFF35E3F  6101              cmp     #0, r1
  FFF35E41  17                beq.s   loc_FFF35E48  ; XREF OUT: 0xFFF35E48:loc_FFF35E48
  FFF35E42  F17E0E            bclr    #6, 0Eh[r7].b
  FFF35E45  F1750E            bset    #5, 0Eh[r7].b
loc_FFF35E48:
  ; XREF IN: 0xFFF35E25(Code_Near_Jump), 0xFFF35E41(Code_Near_Jump)
  FFF35E48  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF35E4E  F457              btst    #7, [r5].b
  FFF35E50  2018              beq.b   loc_FFF35E68  ; XREF OUT: 0xFFF35E68:loc_FFF35E68
  FFF35E52  FB52B7D50000      mov.l   #byte_D5B7, r5  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF35E58  5854              movu.b  [r5], r4
  FFF35E5A  6104              cmp     #0, r4
  FFF35E5C  210C              bne.b   loc_FFF35E68  ; XREF OUT: 0xFFF35E68:loc_FFF35E68
  FFF35E5E  05D187FD          bsr.a   sub_FFF0E62F  ; XREF OUT: 0xFFF0E62F:sub_FFF0E62F
  FFF35E62  6101              cmp     #0, r1
  FFF35E64  14                beq.s   loc_FFF35E68  ; XREF OUT: 0xFFF35E68:loc_FFF35E68
  FFF35E65  F1750E            bset    #5, 0Eh[r7].b
loc_FFF35E68:
  ; XREF IN: 0xFFF35E50(Code_Near_Jump), 0xFFF35E5C(Code_Near_Jump), 0xFFF35E64(Code_Near_Jump)
  FFF35E68  FB52A8D50000      mov.l   #byte_D5A8, r5  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF35E6E  F457              btst    #7, [r5].b
  FFF35E70  3B8400            bne.w   loc_FFF35EF4  ; XREF OUT: 0xFFF35EF4:loc_FFF35EF4
  FFF35E73  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF35E79  B245              movu.b  8[r4], r5
  FFF35E7B  64F5              and     #0Fh, r5
  FFF35E7D  6185              cmp     #8, r5
  FFF35E7F  2175              bne.b   loc_FFF35EF4  ; XREF OUT: 0xFFF35EF4:loc_FFF35EF4
  FFF35E81  EC86              mov.l   [r8], r6
  FFF35E83  F5760E            btst    #6, 0Eh[r7].b
  FFF35E86  15                beq.s   loc_FFF35E8B  ; XREF OUT: 0xFFF35E8B:loc_FFF35E8B
  FFF35E87  06498603          add     6[r8].w, r6
loc_FFF35E8B:
  ; XREF IN: 0xFFF35E86(Code_Near_Jump)
  FFF35E8B  FB3250080000      mov.l   #byte_850, r3  ; XREF OUT: 0x00000850:byte_850
  FFF35E91  EC34              mov.l   [r3], r4
  FFF35E93  724578EC          add     #-1388h, r4, r5
  FFF35E97  4756              cmp     r5, r6
  FFF35E99  250A              bleu.b  loc_FFF35EA3  ; XREF OUT: 0xFFF35EA3:loc_FFF35EA3
  FFF35E9B  72458813          add     #1388h, r4, r5
  FFF35E9F  4756              cmp     r5, r6
  FFF35EA1  231D              bltu.b  loc_FFF35EBE  ; XREF OUT: 0xFFF35EBE:loc_FFF35EBE
loc_FFF35EA3:
  ; XREF IN: 0xFFF35E99(Code_Near_Jump)
  FFF35EA3  FB52E5E60000      mov.l   #byte_E6E5, r5  ; XREF OUT: 0x0000E6E5:byte_E6E5
  FFF35EA9  F055              bset    #5, [r5].b
  FFF35EAB  056D9401          bsr.a   sub_FFF4F318  ; XREF OUT: 0xFFF4F318:sub_FFF4F318
  FFF35EAF  FB42CEB10000      mov.l   #byte_B1CE, r4  ; XREF OUT: 0x0000B1CE:byte_B1CE
  FFF35EB5  5845              movu.b  [r4], r5
  FFF35EB7  6105              cmp     #0, r5
  FFF35EB9  1D                bne.s   loc_FFF35EBE  ; XREF OUT: 0xFFF35EBE:loc_FFF35EBE
  FFF35EBA  05868901          bsr.a   sub_FFF4E840  ; XREF OUT: 0xFFF4E840:sub_FFF4E840
loc_FFF35EBE:
  ; XREF IN: 0xFFF35EA1(Code_Near_Jump), 0xFFF35EB9(Code_Near_Jump)
  FFF35EBE  FB3250080000      mov.l   #byte_850, r3  ; XREF OUT: 0x00000850:byte_850
  FFF35EC4  FB42BFD60000      mov.l   #byte_D6BF, r4  ; XREF OUT: 0x0000D6BF:byte_D6BF
  FFF35ECA  E336              mov.l   r6, [r3]
  FFF35ECC  F447              btst    #7, [r4].b
  FFF35ECE  2026              beq.b   loc_FFF35EF4  ; XREF OUT: 0xFFF35EF4:loc_FFF35EF4
  FFF35ED0  FB526C080000      mov.l   #byte_86C, r5  ; XREF OUT: 0x0000086C:byte_86C
  FFF35ED6  EC53              mov.l   [r5], r3
  FFF35ED8  723578EC          add     #-1388h, r3, r5
  FFF35EDC  4756              cmp     r5, r6
  FFF35EDE  250A              bleu.b  loc_FFF35EE8  ; XREF OUT: 0xFFF35EE8:loc_FFF35EE8
  FFF35EE0  72358813          add     #1388h, r3, r5
  FFF35EE4  4756              cmp     r5, r6
  FFF35EE6  230E              bltu.b  loc_FFF35EF4  ; XREF OUT: 0xFFF35EF4:loc_FFF35EF4
loc_FFF35EE8:
  ; XREF IN: 0xFFF35EDE(Code_Near_Jump)
  FFF35EE8  05E1E600          bsr.a   sub_FFF445C9  ; XREF OUT: 0xFFF445C9:sub_FFF445C9
  FFF35EEC  FB42BFD60000      mov.l   #byte_D6BF, r4  ; XREF OUT: 0x0000D6BF:byte_D6BF
  FFF35EF2  F04F              bclr    #7, [r4].b
loc_FFF35EF4:
  ; XREF IN: 0xFFF35DBD(Code_Near_Jump), 0xFFF35E70(Code_Near_Jump), 0xFFF35E7F(Code_Near_Jump), 0xFFF35ECE(Code_Near_Jump), 0xFFF35EE6(Code_Near_Jump)
  FFF35EF4  FB42CEB10000      mov.l   #byte_B1CE, r4  ; XREF OUT: 0x0000B1CE:byte_B1CE
  FFF35EFA  F84400            mov.b   #0, [r4]
  FFF35EFD  F5750E            btst    #5, 0Eh[r7].b
  FFF35F00  FCDB52            scgeu.l r5
  FFF35F03  FB42C9B10000      mov.l   #byte_B1C9, r4  ; XREF OUT: 0x0000B1C9:byte_B1C9
  FFF35F09  C345              mov.b   r5, [r4]
  FFF35F0B  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF35F11  F051              bset    #1, [r5].b
  FFF35F13  3F6803            rtsd    #0Ch, r6-r8
