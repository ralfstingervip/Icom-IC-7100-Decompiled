; ============================================================================
; Function: sub_6098
; Address:  0x00006098 - 0x000060D4 (size=60 bytes, chunks=1)
; Callers (18):
;   <- 0x00004F80 (sub_4E06) [Code_Near_Call]
;   <- 0x00004F92 (sub_4E06) [Code_Near_Call]
;   <- 0x00004FA2 (sub_4E06) [Code_Near_Call]
;   <- 0x00004FB6 (sub_4E06) [Code_Near_Call]
;   <- 0x00004FC8 (sub_4E06) [Code_Near_Call]
;   <- 0x00004FD6 (sub_4E06) [Code_Near_Call]
;   <- 0x000050B6 (sub_4E06) [Code_Near_Call]
;   <- 0x000050C8 (sub_4E06) [Code_Near_Call]
;   <- 0x000050D8 (sub_4E06) [Code_Near_Call]
;   <- 0x000050EC (sub_4E06) [Code_Near_Call]
;   <- 0x000050FE (sub_4E06) [Code_Near_Call]
;   <- 0x0000510C (sub_4E06) [Code_Near_Call]
;   <- 0x000053E0 (sub_4E06) [Code_Near_Call]
;   <- 0x000053F2 (sub_4E06) [Code_Near_Call]
;   <- 0x00005400 (sub_4E06) [Code_Near_Call]
;   <- 0x00005414 (sub_4E06) [Code_Near_Call]
;   <- 0x00005426 (sub_4E06) [Code_Near_Call]
;   <- 0x00005434 (sub_4E06) [Code_Near_Call]
; ============================================================================

sub_6098:
  ; XREF IN: 0x00004F80(Code_Near_Call), 0x00004F92(Code_Near_Call), 0x00004FA2(Code_Near_Call), 0x00004FB6(Code_Near_Call), 0x00004FC8(Code_Near_Call), 0x00004FD6(Code_Near_Call), 0x000050B6(Code_Near_Call), 0x000050C8(Code_Near_Call), ... (+10)
  00006098  01006DF2          push.l  er2
  0000609C  0D99              mov.w   e1, e1
  0000609E  4610              bne     loc_60B0:8  ; XREF OUT: 0x000060B0:loc_60B0
  000060A0  0D82              mov.w   e0, r2
  000060A2  1772              extu.l  er2
  000060A4  5312              divxu.w r1, er2
  000060A6  0DA8              mov.w   e2, e0
  000060A8  5310              divxu.w r1, er0
  000060AA  0D81              mov.w   e0, r1
  000060AC  0D28              mov.w   r2, e0
  000060AE  401E              bra     loc_60CE:8  ; XREF OUT: 0x000060CE:loc_60CE
loc_60B0:
  ; XREF IN: 0x0000609E(Code_Near_Jump)
  000060B0  0F92              mov.l   er1, er2
  000060B2  0D81              mov.w   e0, r1
  000060B4  1771              extu.l  er1
  000060B6  79080010          mov.w   #0x10, e0
loc_60BA:
  ; XREF IN: 0x000060C6(Code_Near_Jump)
  000060BA  1210              rotxl.w r0
  000060BC  1231              rotxl.l er1
  000060BE  1AA1              sub.l   er2, er1
  000060C0  4402              bcc     loc_60C4:8  ; XREF OUT: 0x000060C4:loc_60C4
  000060C2  0AA1              add.l   er2, er1
loc_60C4:
  ; XREF IN: 0x000060C0(Code_Near_Jump)
  000060C4  1B58              dec.w   #1, e0
  000060C6  46F2              bne     loc_60BA:8  ; XREF OUT: 0x000060BA:loc_60BA
  000060C8  1210              rotxl.w r0
  000060CA  1710              not.w   r0
  000060CC  1770              extu.l  er0
loc_60CE:
  ; XREF IN: 0x000060AE(Code_Near_Jump)
  000060CE  01006D72          pop.l   er2
  000060D2  5470              rts
