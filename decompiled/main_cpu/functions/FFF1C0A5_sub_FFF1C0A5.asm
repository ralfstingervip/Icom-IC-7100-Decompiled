; ============================================================================
; Function: sub_FFF1C0A5
; Address:  0xFFF1C0A5 - 0xFFF1C175 (size=208 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B76B (sub_FFF1B612) [Code_Near_Call]
; Callees (11):
;   -> 0xFFF1B771 (sub_FFF1B771) [Code_Near_Call]
;   -> 0xFFF005CF (sub_FFF005CF) [Code_Near_Call]
;   -> 0xFFF43139 (sub_FFF43139) [Code_Near_Call]
;   -> 0xFFF00632 (sub_FFF00631) [Code_Near_Call]
;   -> 0xFFF039D9 (sub_FFF039D9) [Code_Near_Call]
;   -> 0xFFF28ED0 (sub_FFF28ED0) [Code_Near_Call]
;   -> 0xFFF0C17D (sub_FFF0C17D) [Code_Near_Call]
;   -> 0xFFF28C7C (sub_FFF28C7C) [Code_Near_Call]
;   -> 0xFFF28FBC (sub_FFF28FBC) [Code_Near_Call]
;   -> 0xFFF1CD23 (sub_FFF1CD23) [Code_Near_Call]
;   -> 0xFFF1B9B1 (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF1C0A5:
  ; XREF IN: 0xFFF1B76B(Code_Near_Call)
  FFF1C0A5  7EA6              push.l  r6
  FFF1C0A7  FB42F8AA0000      mov.l   #byte_AAF8, r4  ; XREF OUT: 0x0000AAF8:byte_AAF8
  FFF1C0AD  F84401            mov.b   #1, [r4]
  FFF1C0B0  39C1F6            bsr.w   sub_FFF1B771  ; XREF OUT: 0xFFF1B771:sub_FFF1B771
  FFF1C0B3  FB62B9D50000      mov.l   #byte_D5B9, r6  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF1C0B9  5865              movu.b  [r6], r5
  FFF1C0BB  6105              cmp     #0, r5
  FFF1C0BD  3AAB00            beq.w   loc_FFF1C168  ; XREF OUT: 0xFFF1C168:loc_FFF1C168
  FFF1C0C0  38B200            bra.w   loc_FFF1C172  ; XREF OUT: 0xFFF1C172:loc_FFF1C172
loc_FFF1C0C3:
  ; XREF IN: 0xFFF1C16F(Code_Near_Jump)
  FFF1C0C3  FB22B8D50000      mov.l   #byte_D5B8, r2  ; XREF OUT: 0x0000D5B8:byte_D5B8
  FFF1C0C9  5825              movu.b  [r2], r5
  FFF1C0CB  6105              cmp     #0, r5
  FFF1C0CD  3B8D00            bne.w   loc_FFF1C15A  ; XREF OUT: 0xFFF1C15A:loc_FFF1C15A
  FFF1C0D0  6641              mov.l   #4, r1
  FFF1C0D2  05FD44FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C0D6  05637002          bsr.a   sub_FFF43139  ; XREF OUT: 0xFFF43139:sub_FFF43139
  FFF1C0DA  6671              mov.l   #7, r1
  FFF1C0DC  055645FE          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF1C0E0  6651              mov.l   #5, r1
  FFF1C0E2  055045FE          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF1C0E6  6661              mov.l   #6, r1
  FFF1C0E8  054A45FE          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF1C0EC  6681              mov.l   #8, r1
  FFF1C0EE  054445FE          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF1C0F2  6691              mov.l   #9, r1
  FFF1C0F4  053E45FE          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF1C0F8  66B1              mov.l   #0Bh, r1
  FFF1C0FA  053845FE          bsr.a   loc_FFF00632  ; XREF OUT: 0xFFF00632:loc_FFF00632
  FFF1C0FE  6671              mov.l   #7, r1
  FFF1C100  05CF44FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C104  6651              mov.l   #5, r1
  FFF1C106  05C944FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C10A  6661              mov.l   #6, r1
  FFF1C10C  05C344FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C110  6681              mov.l   #8, r1
  FFF1C112  05BD44FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C116  6691              mov.l   #9, r1
  FFF1C118  05B744FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C11C  66B1              mov.l   #0Bh, r1
  FFF1C11E  05B144FE          bsr.a   sub_FFF005CF  ; XREF OUT: 0xFFF005CF:sub_FFF005CF
  FFF1C122  FB32B7D50000      mov.l   #byte_D5B7, r3  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF1C128  5835              movu.b  [r3], r5
  FFF1C12A  6115              cmp     #1, r5
  FFF1C12C  210C              bne.b   loc_FFF1C138  ; XREF OUT: 0xFFF1C138:loc_FFF1C138
  FFF1C12E  05AB78FE          bsr.a   sub_FFF039D9  ; XREF OUT: 0xFFF039D9:sub_FFF039D9
  FFF1C132  059ECD00          bsr.a   sub_FFF28ED0  ; XREF OUT: 0xFFF28ED0:sub_FFF28ED0
  FFF1C136  2E0D              bra.b   loc_FFF1C143  ; XREF OUT: 0xFFF1C143:loc_FFF1C143
loc_FFF1C138:
  ; XREF IN: 0xFFF1C12C(Code_Near_Jump)
  FFF1C138  054500FF          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C13C  6101              cmp     #0, r1
  FFF1C13E  1D                bne.s   loc_FFF1C143  ; XREF OUT: 0xFFF1C143:loc_FFF1C143
  FFF1C13F  053DCB00          bsr.a   sub_FFF28C7C  ; XREF OUT: 0xFFF28C7C:sub_FFF28C7C
loc_FFF1C143:
  ; XREF IN: 0xFFF1C136(Code_Near_Jump), 0xFFF1C13E(Code_Near_Jump)
  FFF1C143  053A00FF          bsr.a   sub_FFF0C17D  ; XREF OUT: 0xFFF0C17D:sub_FFF0C17D
  FFF1C147  6111              cmp     #1, r1
  FFF1C149  17                beq.s   loc_FFF1C150  ; XREF OUT: 0xFFF1C150:loc_FFF1C150
  FFF1C14A  6121              cmp     #2, r1
  FFF1C14C  14                beq.s   loc_FFF1C150  ; XREF OUT: 0xFFF1C150:loc_FFF1C150
  FFF1C14D  6131              cmp     #3, r1
  FFF1C14F  1D                bne.s   loc_FFF1C154  ; XREF OUT: 0xFFF1C154:loc_FFF1C154
loc_FFF1C150:
  ; XREF IN: 0xFFF1C149(Code_Near_Jump), 0xFFF1C14C(Code_Near_Jump)
  FFF1C150  056CCE00          bsr.a   sub_FFF28FBC  ; XREF OUT: 0xFFF28FBC:sub_FFF28FBC
loc_FFF1C154:
  ; XREF IN: 0xFFF1C14F(Code_Near_Jump)
  FFF1C154  5865              movu.b  [r6], r5
  FFF1C156  6105              cmp     #0, r5
  FFF1C158  211A              bne.b   loc_FFF1C172  ; XREF OUT: 0xFFF1C172:loc_FFF1C172
loc_FFF1C15A:
  ; XREF IN: 0xFFF1C0CD(Code_Near_Jump)
  FFF1C15A  6601              mov.l   #0, r1
  FFF1C15C  39C70B            bsr.w   sub_FFF1CD23  ; XREF OUT: 0xFFF1CD23:sub_FFF1CD23
  FFF1C15F  FB42F7AA0000      mov.l   #byte_AAF7, r4  ; XREF OUT: 0x0000AAF7:byte_AAF7
  FFF1C165  F84400            mov.b   #0, [r4]
loc_FFF1C168:
  ; XREF IN: 0xFFF1C0BD(Code_Near_Jump)
  FFF1C168  3949F8            bsr.w   sub_FFF1B9B1  ; XREF OUT: 0xFFF1B9B1:sub_FFF1B9B1
  FFF1C16B  5865              movu.b  [r6], r5
  FFF1C16D  6105              cmp     #0, r5
  FFF1C16F  3A54FF            beq.w   loc_FFF1C0C3  ; XREF OUT: 0xFFF1C0C3:loc_FFF1C0C3
loc_FFF1C172:
  ; XREF IN: 0xFFF1C0C0(Code_Near_Jump), 0xFFF1C158(Code_Near_Jump)
  FFF1C172  3F6601            rtsd    #4, r6-r6
