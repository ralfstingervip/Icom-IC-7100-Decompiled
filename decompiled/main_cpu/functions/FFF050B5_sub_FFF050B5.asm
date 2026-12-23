; ============================================================================
; Function: sub_FFF050B5
; Address:  0xFFF050B5 - 0xFFF05171 (size=188 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF04EEE (sub_FFF04EE7) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF05085 (sub_FFF05085) [Code_Near_Call]
;   -> 0xFFF0539C (sub_FFF0539C) [Code_Near_Call]
; ============================================================================

sub_FFF050B5:
  ; XREF IN: 0xFFF04EEE(Code_Near_Call)
  FFF050B5  7EA6              push.l  r6
  FFF050B7  6040              sub     #4, sp
  FFF050B9  FB4214890000      mov.l   #byte_8914, r4  ; XREF OUT: 0x00008914:byte_8914
  FFF050BF  5845              movu.b  [r4], r5
  FFF050C1  6616              mov.l   #1, r6
  FFF050C3  6105              cmp     #0, r5
  FFF050C5  3A9D00            beq.w   loc_FFF05162  ; XREF OUT: 0xFFF05162:loc_FFF05162
  FFF050C8  FB423C890000      mov.l   #byte_893C, r4  ; XREF OUT: 0x0000893C:byte_893C
  FFF050CE  C040              mov.b   [r4], 4+var_4[sp]
  FFF050D0  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF050D6  B545              movu.b  14h[r4], r5
  FFF050D8  6105              cmp     #0, r5
  FFF050DA  13                beq.s   loc_FFF050DD  ; XREF OUT: 0xFFF050DD:loc_FFF050DD
  FFF050DB  F007              bset    #7, [sp].b
loc_FFF050DD:
  ; XREF IN: 0xFFF050DA(Code_Near_Jump)
  FFF050DD  FB3213890000      mov.l   #byte_8913, r3  ; XREF OUT: 0x00008913:byte_8913
  FFF050E3  F430              btst    #0, [r3].b
  FFF050E5  FCF802            bmgeu   #6, [sp].b
  FFF050E8  FB42A8D50000      mov.l   #byte_D5A8, r4  ; XREF OUT: 0x0000D5A8:byte_D5A8
  FFF050EE  F447              btst    #7, [r4].b
  FFF050F0  FCF402            bmgeu   #5, [sp].b
  FFF050F3  FB4212890000      mov.l   #byte_8912, r4  ; XREF OUT: 0x00008912:byte_8912
  FFF050F9  F446              btst    #6, [r4].b
  FFF050FB  FCF002            bmgeu   #4, [sp].b
  FFF050FE  5802              movu.b  4+var_4[sp], r2
  FFF05100  7552A2            cmp     #-5Eh, r2
  FFF05103  1D                bne.s   loc_FFF05108  ; XREF OUT: 0xFFF05108:loc_FFF05108
  FFF05104  6633              mov.l   #3, r3
  FFF05106  2E2F              bra.b   loc_FFF05135  ; XREF OUT: 0xFFF05135:loc_FFF05135
loc_FFF05108:
  ; XREF IN: 0xFFF05103(Code_Near_Jump)
  FFF05108  F00F              bclr    #7, [sp].b
  FFF0510A  5802              movu.b  4+var_4[sp], r2
  FFF0510C  755240            cmp     #40h, r2 ; '@'
  FFF0510F  1D                bne.s   loc_FFF05114  ; XREF OUT: 0xFFF05114:loc_FFF05114
  FFF05110  66A3              mov.l   #0Ah, r3
  FFF05112  2E23              bra.b   loc_FFF05135  ; XREF OUT: 0xFFF05135:loc_FFF05135
loc_FFF05114:
  ; XREF IN: 0xFFF0510F(Code_Near_Jump)
  FFF05114  755260            cmp     #60h, r2 ; '`'
  FFF05117  1E                bne.s   loc_FFF0511D  ; XREF OUT: 0xFFF0511D:loc_FFF0511D
  FFF05118  754364            mov.l   #64h, r3 ; 'd'
  FFF0511B  2E1A              bra.b   loc_FFF05135  ; XREF OUT: 0xFFF05135:loc_FFF05135
loc_FFF0511D:
  ; XREF IN: 0xFFF05117(Code_Near_Jump)
  FFF0511D  F008              bclr    #0, [sp].b
  FFF0511F  5802              movu.b  4+var_4[sp], r2
  FFF05121  755270            cmp     #70h, r2 ; 'p'
  FFF05124  213E              bne.b   loc_FFF05162  ; XREF OUT: 0xFFF05162:loc_FFF05162
  FFF05126  FB32B7D50000      mov.l   #byte_D5B7, r3  ; XREF OUT: 0x0000D5B7:byte_D5B7
  FFF0512C  5835              movu.b  [r3], r5
  FFF0512E  6125              cmp     #2, r5
  FFF05130  2032              beq.b   loc_FFF05162  ; XREF OUT: 0xFFF05162:loc_FFF05162
  FFF05132  7543C8            mov.l   #-38h, r3
loc_FFF05135:
  ; XREF IN: 0xFFF05106(Code_Near_Jump), 0xFFF05112(Code_Near_Jump), 0xFFF0511B(Code_Near_Jump)
  FFF05135  FB1248890000      mov.l   #byte_8948, r1  ; XREF OUT: 0x00008948:byte_8948
  FFF0513B  4412              cmp     [r1], r2
  FFF0513D  15                beq.s   loc_FFF05142  ; XREF OUT: 0xFFF05142:loc_FFF05142
  FFF0513E  C312              mov.b   r2, [r1]
  FFF05140  2E22              bra.b   loc_FFF05162  ; XREF OUT: 0xFFF05162:loc_FFF05162
loc_FFF05142:
  ; XREF IN: 0xFFF0513D(Code_Near_Jump)
  FFF05142  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF05148  455302            cmp     2[r5], r3
  FFF0514B  2A15              bgt.b   loc_FFF05160  ; XREF OUT: 0xFFF05160:loc_FFF05160
  FFF0514D  6133              cmp     #3, r3
  FFF0514F  18                bne.s   loc_FFF05157  ; XREF OUT: 0xFFF05157:loc_FFF05157
  FFF05150  6611              mov.l   #1, r1
  FFF05152  3933FF            bsr.w   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF05155  2E0D              bra.b   loc_FFF05162  ; XREF OUT: 0xFFF05162:loc_FFF05162
loc_FFF05157:
  ; XREF IN: 0xFFF0514F(Code_Near_Jump)
  FFF05157  6601              mov.l   #0, r1
  FFF05159  392CFF            bsr.w   sub_FFF05085  ; XREF OUT: 0xFFF05085:sub_FFF05085
  FFF0515C  394002            bsr.w   sub_FFF0539C  ; XREF OUT: 0xFFF0539C:sub_FFF0539C
  FFF0515F  0B                bra.s   loc_FFF05162  ; XREF OUT: 0xFFF05162:loc_FFF05162
loc_FFF05160:
  ; XREF IN: 0xFFF0514B(Code_Near_Jump)
  FFF05160  6606              mov.l   #0, r6
loc_FFF05162:
  ; XREF IN: 0xFFF050C5(Code_Near_Jump), 0xFFF05124(Code_Near_Jump), 0xFFF05130(Code_Near_Jump), 0xFFF05140(Code_Near_Jump), 0xFFF05155(Code_Near_Jump), 0xFFF0515F(Code_Near_Jump)
  FFF05162  6106              cmp     #0, r6
  FFF05164  12                beq.s   loc_FFF0516E  ; XREF OUT: 0xFFF0516E:loc_FFF0516E
  FFF05165  FB5261DA0000      mov.l   #byte_DA61, r5  ; XREF OUT: 0x0000DA61:byte_DA61
  FFF0516B  3C5200            mov.b   #0, 2[r5]
loc_FFF0516E:
  ; XREF IN: 0xFFF05164(Code_Near_Jump)
  FFF0516E  3F6602            rtsd    #8, r6-r6
