; ============================================================================
; Function: sub_FFF17DE2
; Address:  0xFFF17DE2 - 0xFFF17DFC (size=227 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF176A8 (sub_FFF1769D) [Code_Near_Call]
; Callees (5):
;   -> 0xFFF17DFC (sub_FFF17DFC) [Code_Near_Call]
;   -> 0xFFF18013 (sub_FFF18013) [Code_Near_Call]
;   -> 0xFFF17EDE (sub_FFF17EDE) [Code_Near_Call]
;   -> 0xFFF17D5D (sub_FFF17D5D) [Code_Near_Call]
;   -> 0xFFF17F05 (sub_FFF17F05) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF17DE2..0xFFF17DFC ---
sub_FFF17DE2:
  ; XREF IN: 0xFFF176A8(Code_Near_Call)
  FFF17DE2  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17DE8  F457              btst    #7, [r5].b
  FFF17DEA  2011              beq.b   loc_FFF17DFB  ; XREF OUT: 0xFFF17DFB:loc_FFF17DFB
  FFF17DEC  391000            bsr.w   sub_FFF17DFC  ; XREF OUT: 0xFFF17DFC:sub_FFF17DFC
  FFF17DEF  FB52A3A80000      mov.l   #byte_A8A3, r5  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17DF5  F456              btst    #6, [r5].b
  FFF17DF7  14                beq.s   loc_FFF17DFB  ; XREF OUT: 0xFFF17DFB:loc_FFF17DFB
  FFF17DF8  385201            bra.w   loc_FFF17F4A  ; XREF OUT: 0xFFF17F4A:loc_FFF17F4A
loc_FFF17DFB:
  ; XREF IN: 0xFFF17DEA(Code_Near_Jump), 0xFFF17DF7(Code_Near_Jump)
  FFF17DFB  02                rts
; --- Chunk 0xFFF17F4A..0xFFF18013 ---
loc_FFF17F4A:
  ; XREF IN: 0xFFF17DF8(Code_Near_Jump)
  FFF17F4A  6E6B              pushm   r6-r11
  FFF17F4C  FB625EA80000      mov.l   #byte_A85E, r6  ; XREF OUT: 0x0000A85E:byte_A85E
  FFF17F52  F462              btst    #2, [r6].b
  FFF17F54  3BBC00            bne.w   loc_FFF18010  ; XREF OUT: 0xFFF18010:loc_FFF18010
  FFF17F57  F461              btst    #1, [r6].b
  FFF17F59  3BB100            bne.w   loc_FFF1800A  ; XREF OUT: 0xFFF1800A:loc_FFF1800A
  FFF17F5C  F464              btst    #4, [r6].b
  FFF17F5E  FCDB52            scgeu.l r5
  FFF17F61  EF59              mov.l   r5, r9
  FFF17F63  EF54              mov.l   r5, r4
  FFF17F65  F463              btst    #3, [r6].b
  FFF17F67  FCDB52            scgeu.l r5
  FFF17F6A  FBB2A0A80000      mov.l   #byte_A8A0, r11  ; XREF OUT: 0x0000A8A0:byte_A8A0
  FFF17F70  7E05              not     r5
  FFF17F72  6607              mov.l   #0, r7
  FFF17F74  58B3              movu.b  [r11], r3
  FFF17F76  FC3354            tst     r5, r4
  FFF17F79  13                beq.s   loc_FFF17F7C  ; XREF OUT: 0xFFF17F7C:loc_FFF17F7C
  FFF17F7A  6627              mov.l   #2, r7
loc_FFF17F7C:
  ; XREF IN: 0xFFF17F79(Code_Near_Jump)
  FFF17F7C  FB52A1A80000      mov.l   #byte_A8A1, r5  ; XREF OUT: 0x0000A8A1:byte_A8A1
  FFF17F82  FBA2A2A80000      mov.l   #byte_A8A2, r10  ; XREF OUT: 0x0000A8A2:byte_A8A2
  FFF17F88  5858              movu.b  [r5], r8
  FFF17F8A  58A4              movu.b  [r10], r4
loc_FFF17F8C:
  ; XREF IN: 0xFFF18008(Code_Near_Jump)
  FFF17F8C  4783              cmp     r8, r3
  FFF17F8E  2110              bne.b   loc_FFF17F9E  ; XREF OUT: 0xFFF17F9E:loc_FFF17F9E
  FFF17F90  FB82A3A80000      mov.l   #byte_A8A3, r8  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17F96  F08E              bclr    #6, [r8].b
  FFF17F98  C3A4              mov.b   r4, [r10]
  FFF17F9A  C3B3              mov.b   r3, [r11]
  FFF17F9C  2E50              bra.b   loc_FFF17FEC  ; XREF OUT: 0xFFF17FEC:loc_FFF17FEC
loc_FFF17F9E:
  ; XREF IN: 0xFFF17F8E(Code_Near_Jump)
  FFF17F9E  FB525FA80000      mov.l   #byte_A85F, r5  ; XREF OUT: 0x0000A85F:byte_A85F
  FFF17FA4  FEC351            movu.b  [r3, r5], r1
  FFF17FA7  6213              add     #1, r3
  FFF17FA9  5B33              movu.b  r3, r3
  FFF17FAB  755341            cmp     #41h, r3 ; 'A'
  FFF17FAE  1B                bne.s   loc_FFF17FB1  ; XREF OUT: 0xFFF17FB1:loc_FFF17FB1
  FFF17FAF  6603              mov.l   #0, r3
loc_FFF17FB1:
  ; XREF IN: 0xFFF17FAE(Code_Near_Jump)
  FFF17FB1  7135FF            add     #-1, r3, r5
  FFF17FB4  4385              sub     r8, r5
  FFF17FB6  EF54              mov.l   r5, r4
  FFF17FB8  4738              cmp     r3, r8
  FFF17FBA  2905              blt.b   loc_FFF17FBF  ; XREF OUT: 0xFFF17FBF:loc_FFF17FBF
  FFF17FBC  715441            add     #41h, r5, r4 ; 'A'
loc_FFF17FBF:
  ; XREF IN: 0xFFF17FBA(Code_Near_Jump)
  FFF17FBF  75515E            cmp     #5Eh, r1 ; '^'
  FFF17FC2  2044              beq.b   loc_FFF18006  ; XREF OUT: 0xFFF18006:loc_FFF18006
  FFF17FC4  C3A4              mov.b   r4, [r10]
  FFF17FC6  C3B3              mov.b   r3, [r11]
  FFF17FC8  FB82A3A80000      mov.l   #byte_A8A3, r8  ; XREF OUT: 0x0000A8A3:byte_A8A3
  FFF17FCE  755120            cmp     #20h, r1 ; ' '
  FFF17FD1  201B              beq.b   loc_FFF17FEC  ; XREF OUT: 0xFFF17FEC:loc_FFF17FEC
  FFF17FD3  394000            bsr.w   sub_FFF18013  ; XREF OUT: 0xFFF18013:sub_FFF18013
  FFF17FD6  6101              cmp     #0, r1
  FFF17FD8  200C              beq.b   loc_FFF17FE4  ; XREF OUT: 0xFFF17FE4:loc_FFF17FE4
  FFF17FDA  FB5258060000      mov.l   #byte_658, r5  ; XREF OUT: 0x00000658:byte_658
  FFF17FE0  E351              mov.l   r1, [r5]
  FFF17FE2  F061              bset    #1, [r6].b
loc_FFF17FE4:
  ; XREF IN: 0xFFF17FD8(Code_Near_Jump)
  FFF17FE4  F06C              bclr    #4, [r6].b
  FFF17FE6  6107              cmp     #0, r7
  FFF17FE8  210F              bne.b   loc_FFF17FF7  ; XREF OUT: 0xFFF17FF7:loc_FFF17FF7
  FFF17FEA  2E12              bra.b   loc_FFF17FFC  ; XREF OUT: 0xFFF17FFC:loc_FFF17FFC
loc_FFF17FEC:
  ; XREF IN: 0xFFF17F9C(Code_Near_Jump), 0xFFF17FD1(Code_Near_Jump)
  FFF17FEC  F06B              bclr    #3, [r6].b
  FFF17FEE  6677              mov.l   #7, r7
  FFF17FF0  6109              cmp     #0, r9
  FFF17FF2  13                beq.s   loc_FFF17FF5  ; XREF OUT: 0xFFF17FF5:loc_FFF17FF5
  FFF17FF3  6667              mov.l   #6, r7
loc_FFF17FF5:
  ; XREF IN: 0xFFF17FF2(Code_Near_Jump)
  FFF17FF5  F06C              bclr    #4, [r6].b
loc_FFF17FF7:
  ; XREF IN: 0xFFF17FE8(Code_Near_Jump)
  FFF17FF7  EF71              mov.l   r7, r1
  FFF17FF9  39E5FE            bsr.w   sub_FFF17EDE  ; XREF OUT: 0xFFF17EDE:sub_FFF17EDE
loc_FFF17FFC:
  ; XREF IN: 0xFFF17FEA(Code_Near_Jump)
  FFF17FFC  F486              btst    #6, [r8].b
  FFF17FFE  2112              bne.b   loc_FFF18010  ; XREF OUT: 0xFFF18010:loc_FFF18010
  FFF18000  395DFD            bsr.w   sub_FFF17D5D  ; XREF OUT: 0xFFF17D5D:sub_FFF17D5D
  FFF18003  3F6B06            rtsd    #18h, r6-r11
loc_FFF18006:
  ; XREF IN: 0xFFF17FC2(Code_Near_Jump)
  FFF18006  F063              bset    #3, [r6].b
  FFF18008  2E84              bra.b   loc_FFF17F8C  ; XREF OUT: 0xFFF17F8C:loc_FFF17F8C
loc_FFF1800A:
  ; XREF IN: 0xFFF17F59(Code_Near_Jump)
  FFF1800A  39FBFE            bsr.w   sub_FFF17F05  ; XREF OUT: 0xFFF17F05:sub_FFF17F05
  FFF1800D  3F6B06            rtsd    #18h, r6-r11
loc_FFF18010:
  ; XREF IN: 0xFFF17F54(Code_Near_Jump), 0xFFF17FFE(Code_Near_Jump)
  FFF18010  3F6B06            rtsd    #18h, r6-r11
